// data/repositories/star_constilation.dart
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/services/remote/constilation_service.dart';

class StarConstilation {
final ConstilationService _service = ConstilationService();

Future<List<ConstellationModel>> getAllConstilations() async {
    return await _service.fetchConstilations();
  }
}
