import '../utils/json_utils.dart';

/// An aggregated reaction on a message.
class AccordReaction {
  /// `{ "id": String?, "name": String }`.
  Map<String, dynamic> emoji;
  int count;
  bool includesMe;

  AccordReaction({
    Map<String, dynamic>? emoji,
    this.count = 0,
    this.includesMe = false,
  }) : emoji = emoji ?? {};

  factory AccordReaction.fromJson(Map<String, dynamic> d) {
    final emoji = <String, dynamic>{};
    final rawEmoji = d['emoji'];
    if (rawEmoji is Map) {
      final m = rawEmoji.cast<String, dynamic>();
      emoji['id'] = asStringOrNull(m['id']);
      emoji['name'] = asString(m['name']);
    } else if (rawEmoji is String) {
      emoji['id'] = null;
      emoji['name'] = rawEmoji;
    }
    return AccordReaction(
      emoji: emoji,
      count: asInt(d['count']),
      includesMe: asBool(d['me'] ?? d['includes_me']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'emoji': emoji,
      'count': count,
      'includes_me': includesMe,
    };
  }
}
