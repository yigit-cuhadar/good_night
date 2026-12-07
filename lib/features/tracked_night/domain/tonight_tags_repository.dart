import 'package:forge_core/forge_core.dart';

import '../../night/domain/night_tag.dart';

/// The tags picked in Night setup and the file name of the night log of
/// the session they were picked for.
typedef TonightTags = ({String log, Set<NightTag> tags});

/// The last night's [TonightTags], kept until the next night starts.
abstract interface class TonightTagsRepository {
  /// Null when none were kept.
  Future<Result<TonightTags?>> get();

  Future<Result<void>> save(TonightTags tags);
}
