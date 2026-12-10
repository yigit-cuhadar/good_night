import assert from "node:assert/strict";
import { describe, test } from "node:test";

import { DayRange, Funnel, Warehouse } from "forge_functions";

import { NightCounts, nightMetrics, sql } from "./metrics";

const key = ({ from, to }: DayRange) => `${from}..${to}`;

const counts = (
  phone: number,
  health: number,
  merged: number,
  manual: number,
): NightCounts => ({
  nightsKept: phone + health + merged + manual,
  phone,
  health,
  merged,
  manual,
});

const week = { from: "2026-11-14", to: "2026-11-20" };
const weekBefore = { from: "2026-11-07", to: "2026-11-13" };

/** Answers the counts query from rows keyed by range. */
function fakeWarehouse(rows: Record<string, unknown[]>) {
  const warehouse: Warehouse = {
    async rows<T>(range: DayRange) {
      return (rows[key(range)] ?? []) as T[];
    },
  };
  return warehouse;
}

const funnel: Funnel = { installed: 0, trialStarted: 0, paid: 0 };

describe("nightMetrics", () => {
  const metrics = nightMetrics(
    fakeWarehouse({ [key(week)]: [counts(20, 10, 6, 4)] }),
  );

  test("measures a range's nights by source", async () => {
    assert.deepEqual(await metrics.measure(week), counts(20, 10, 6, 4));
  });

  test("the tiles against the range before, and the nights section", async () => {
    const report = await metrics.report(
      week,
      { active: 16, funnel, app: counts(20, 10, 6, 4) },
      { active: 10, funnel, app: counts(5, 5, 0, 0) },
    );
    assert.deepEqual(report.tiles, {
      nightsPerActiveUser: { value: 2.5, previous: 1 },
      nightsWithHealth: { value: 0.4, previous: 0.5 },
    });
    assert.deepEqual(report.sections, {
      nights: {
        nightsKept: 40,
        nightsPerActiveUser: 2.5,
        sources: {
          phone: { nights: 20, share: 0.5 },
          health: { nights: 10, share: 0.25 },
          merged: { nights: 6, share: 0.15 },
          manual: { nights: 4, share: 0.1 },
        },
      },
    });
  });

  test("no users, no nights and no range before give nulls", async () => {
    const report = await metrics.report(
      weekBefore,
      { active: 0, funnel, app: counts(0, 0, 0, 0) },
      null,
    );
    assert.deepEqual(report.tiles, {
      nightsPerActiveUser: { value: null, previous: null },
      nightsWithHealth: { value: null, previous: null },
    });
    const nights = report.sections.nights as {
      nightsKept: number;
      sources: Record<string, { nights: number; share: number | null }>;
    };
    assert.equal(nights.nightsKept, 0);
    assert.deepEqual(nights.sources.phone, { nights: 0, share: null });
  });
});

describe("sql", () => {
  test("counts night_kept by source within the range", () => {
    const text = sql.nightCounts("`p.a.events_*`", "IN_RANGE");
    assert.ok(text.includes("FROM `p.a.events_*`"));
    assert.ok(text.includes("WHERE IN_RANGE AND event_name = 'night_kept'"));
    assert.ok(text.includes("key = 'source'"));
    // Each night once, of its last event's source.
    assert.ok(text.includes("GROUP BY user_pseudo_id, event_date"));
    assert.ok(text.includes("ORDER BY event_timestamp DESC LIMIT 1"));
    for (const source of ["phone", "health", "merged", "manual"]) {
      assert.ok(text.includes(`COUNTIF(source = '${source}') AS ${source}`));
    }
    assert.ok(!/,\s*FROM/.test(text), "no comma before FROM");
  });
});
