import '../../../../base/base_controller.dart';
import '../../data/i_contact_cmed_base_repository.dart';

class ContactCMEDController extends IBaseController {
  final IContactCMEDBaseRepository repository;

  ContactCMEDController({required this.repository});

  @override
  void onInit() {
    super.onInit();
  }
}
