import 'package:get/get.dart';

import '../../../application/avatars/querying/avatars_query_selection.dart';
import '../../../domain/avatars/repositories/avatars_repository.dart';

class AvatarsController extends GetxController {
  final AvatarsQuerySelection _querySelection;
  final AvatarsRepository _repository;

  AvatarsController(this._querySelection, this._repository);
}
