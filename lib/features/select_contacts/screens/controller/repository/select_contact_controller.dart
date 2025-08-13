import 'package:chatmate/features/select_contacts/screens/controller/repository/select_contact_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/contact.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getContactsProvider = FutureProvider((ref) {
  final SelectContactRepository = ref.watch(selectContactsRepositoryProvider);
  return SelectContactRepository.getContacts();
});

final selectContactControllerProvider = Provider((ref){
   final selectContactRepository = ref.watch(selectContactsRepositoryProvider);
   return SelectContactController(
    ref:ref,
    selectContactRepository: selectContactRepository,
   );
});
class SelectContactController {
  final ProviderRef ref;
  final SelectContactRepository selectContactRepository;

  SelectContactController(
      {required this.ref, required this.selectContactRepository});
  void selectContact(Contact selectedContact, BuildContext context) {
    selectContactRepository.selectContact(selectedContact, context);
  }
}
