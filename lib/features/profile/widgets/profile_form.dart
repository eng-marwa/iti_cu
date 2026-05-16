import 'package:flutter/material.dart';
import 'package:iti_cu/core/common_model/app_user.dart';
import 'package:iti_cu/core/common_widgets/app_button.dart';
import 'package:iti_cu/core/common_widgets/app_text_field.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/core/services/firebase_firestore_service.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final GlobalKey<FormState> _fKey = GlobalKey();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    getUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _fKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          AppTextField(title: 'Name', controller: _nameController),
          SizedBox(height: 8),
          AppTextField(title: 'phone', controller: _phoneController),
          SizedBox(height: 8),
          AppTextField(title: 'Address', controller: _addressController),
          SizedBox(height: 25),
          AppButton(
            label: 'Update Profile',
            onPressed: () {
              if (_fKey.currentState!.validate()) {
                FirebaseFirestoreService.saveUserData(
                  AppUser(
                    _nameController.text,
                    _phoneController.text,
                    _addressController.text,
                    FirebaseAuthService.getCurrentUser()!.email!,
                    FirebaseAuthService.getCurrentUser()!.uid,
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> getUser() async {
    AppUser appUser = await FirebaseFirestoreService.getUserData(
      FirebaseAuthService.getCurrentUser()!.uid,
    );
    _nameController.text = appUser.name;
    _addressController.text = appUser.address;
    _phoneController.text = appUser.phone;
  }
}
