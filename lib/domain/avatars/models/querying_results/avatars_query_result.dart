import '../avatar.dart';

class AvatarsQueryResult {
  final List<Avatar> items;

  /// This is possible place to add some page identifier for paging feature

  const AvatarsQueryResult({required this.items});
}
