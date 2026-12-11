import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';

/// A kept tracked night's morning report as a review moment: [id] counts
/// the night once; a [highlight] may ask again later (forge_review's
/// `ReviewEvent`).
typedef NightReviewMoment = ({String id, bool highlight});

/// The review moment of a kept night's report: null for a night the phone
/// did not track (one added in the Journal or only a wearable's). Its
/// highlight is a score at least as high as every other of the last
/// [recentNights] nights up to it.
class GetNightReviewMoment implements UseCase<NightReviewMoment?, Night> {
  const GetNightReviewMoment(this._nights);
  final NightRepository _nights;

  static const recentNights = 30;

  @override
  Future<Result<NightReviewMoment?>> call(Night night) async {
    if (night.source != NightSource.phone &&
        night.source != NightSource.merged) {
      return const Ok(null);
    }
    final id = night.day.toIso8601String().substring(0, 10);
    if (!night.scored) return Ok((id: id, highlight: false));
    return guard(() async {
      // Newest first.
      final nights = await _nights.watchSince(DateTime.utc(1970)).first;
      final recent = nights
          .where((n) => !n.day.isAfter(night.day))
          .take(recentNights);
      final best = recent.every(
        (n) =>
            n.day == night.day ||
            !n.scored ||
            n.score.total <= night.score.total,
      );
      return (id: id, highlight: best);
    });
  }
}
