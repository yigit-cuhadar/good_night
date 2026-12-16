import { ReportMetrics, Warehouse, share } from "forge_functions";

/** The sources a kept night can have (`NightSource` in the app). */
export const SOURCES = ["phone", "health", "merged", "manual"] as const;

export type Source = (typeof SOURCES)[number];

/**
 * How many nights were kept in a range, each once, and how many of each
 * source.
 */
export interface NightCounts {
  nightsKept: number;
  phone: number;
  health: number;
  merged: number;
  manual: number;
}

/** The SQL of the app's report queries; `@` names are query parameters. */
export const sql = {
  // `night_kept` carries the `source` its day's night was stored with
  // (the app's `Analytics.nightKept`) and fires again when that source changes, so
  // a night is a user's day with the event, of its last event's source.
  nightCounts: (events: string, inRange: string) => `
      SELECT
        COUNT(*) AS nightsKept,${SOURCES.map(
          (source) => `
        COUNTIF(source = '${source}') AS ${source}`,
        ).join(",")}
      FROM (
        SELECT ARRAY_AGG(source IGNORE NULLS
          ORDER BY event_timestamp DESC LIMIT 1)[SAFE_OFFSET(0)] AS source
        FROM (
          SELECT user_pseudo_id, event_date, event_timestamp,
            (SELECT value.string_value FROM UNNEST(event_params)
              WHERE key = 'source') AS source
          FROM ${events}
          WHERE ${inRange} AND event_name = 'night_kept'
        )
        GROUP BY user_pseudo_id, event_date
      )`,
};

/** The share of [counts]' nights that hold Health data. */
const withHealth = (counts: NightCounts) =>
  share(counts.health + counts.merged, counts.nightsKept);

/**
 * The Dashboard's night numbers: the nights kept per active user and the
 * share with Health data, each against the range before, and the Nights
 * section with each source's count and share.
 */
export const nightMetrics = (
  warehouse: Warehouse,
): ReportMetrics<NightCounts> => ({
  async measure(range) {
    const [row] = await warehouse.rows<NightCounts>(range, sql.nightCounts);
    return row;
  },
  async report(_range, now, before) {
    return {
      tiles: {
        nightsPerActiveUser: {
          value: share(now.app.nightsKept, now.active),
          previous:
            before === null ? null : share(before.app.nightsKept, before.active),
        },
        nightsWithHealth: {
          value: withHealth(now.app),
          previous: before === null ? null : withHealth(before.app),
        },
      },
      sections: {
        nights: {
          nightsKept: now.app.nightsKept,
          nightsPerActiveUser: share(now.app.nightsKept, now.active),
          sources: Object.fromEntries(
            SOURCES.map((source) => [
              source,
              {
                nights: now.app[source],
                share: share(now.app[source], now.app.nightsKept),
              },
            ]),
          ),
        },
      },
    };
  },
});
