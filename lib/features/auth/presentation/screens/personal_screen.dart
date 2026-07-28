import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';
import '../../../../widgets/buildSelectField.dart';
import '../../../../widgets/custom_text_field.dart';
import 'package:image_picker/image_picker.dart';

class Step1Personal extends StatefulWidget {
  final Map<String, dynamic>? userData;

  const Step1Personal({
    super.key,
    this.userData,
  });

  @override
  State<Step1Personal> createState() => _Step1PersonalState();
}

class _Step1PersonalState extends State<Step1Personal> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  final addressController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();

  final phoneFocus = FocusNode();
  final addressFocus = FocusNode();
  final pincodeFocus = FocusNode();

  String? phoneError;
  String? dobError;
  String? genderError;
  String? addressError;
  String? stateError;
  String? cityError;
  String? pincodeError;

  String? selectedCity;

  String password = "";

  @override
  void initState() {
    super.initState();

    nameController.text =
        widget.userData?["name"] ?? "";

    emailController.text =
        widget.userData?["email"] ?? "";

    password =
        widget.userData?["password"] ?? "";
  }

  final List<String> cities = [
    "Ahmedabad",
    "Surat",
    "Vadodara",
    "Rajkot",
    "Bhavnagar",
  ];

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      dobController.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  String? selectedGender;

  final List<String> genders = ["Male", "Female", "Other"];

  void getCities(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return ListView(
          padding: const EdgeInsets.all(10),
          children: cities.map((city) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                tileColor: Colors.grey.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(city),
                onTap: () {
                  setState(() {
                    selectedCity = city;
                  });
                  Navigator.pop(context);
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }

  void getGenders(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          padding: EdgeInsets.all(10),
          children: genders.map((gender) {
            return Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: ListTile(
                tileColor: Colors.grey.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(gender),
                onTap: () {
                  print("Gender Clicked");
                  setState(() {
                    selectedGender = gender;
                  });
                  Navigator.pop(context);
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }

  String? selectedState;

  final List<String> states = [
    "Gujarat",
    "Maharashtra",
    "Rajasthan",
    "Goa",
    "Punjab",
    "Delhi",
  ];

  void getStates(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          padding: EdgeInsets.all(10),
          children: states.map((state) {
            return Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: ListTile(
                tileColor: Colors.grey.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(state),
                onTap: () {
                  print("State Clicked");
                  setState(() {
                    selectedState = state;
                  });
                  Navigator.pop(context);
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }

  XFile? selectedImage;

  Future<void> _pickImageFromCamera() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    super.didChangeDependencies();

    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dobController.dispose();
    addressController.dispose();
    stateController.dispose();
    cityController.dispose();
    pincodeController.dispose();

    phoneFocus.dispose();
    addressFocus.dispose();
    pincodeFocus.dispose();

    super.dispose();
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  Widget _buildOptionItem({
    required IconData icon,

    required String label,

    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,

      child: InkWell(
        borderRadius: BorderRadius.circular(18),

        onTap: onTap,

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),

          padding: EdgeInsets.symmetric(
            horizontal: AppSize.w(22),

            vertical: AppSize.h(14),
          ),

          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark
                ? const Color(0xFF172033)
                : const Color(0xFFF8FAFC),

            borderRadius: BorderRadius.circular(18),

            border: Border.all(
              color: theme.brightness == Brightness.dark
                  ? const Color(0xFF243041)
                  : Colors.grey.shade200,
            ),

            boxShadow: [
              BoxShadow(
                color: theme.brightness == Brightness.dark
                    ? Colors.black.withOpacity(.18)
                    : Colors.black.withOpacity(.03),

                blurRadius: 10,

                offset: const Offset(0, 4),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                height: AppSize.w(54),

                width: AppSize.w(54),

                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(.12),

                  shape: BoxShape.circle,
                ),

                child: Icon(
                  icon,

                  size: AppSize.sp(26),

                  color: theme.colorScheme.primary,
                ),
              ),

              SizedBox(height: AppSize.h(10)),

              Text(
                label,

                style: TextStyle(
                  fontSize: AppSize.sp(13),

                  fontWeight: FontWeight.w600,

                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF1F2937),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? imageError;

  /// =====================================
  /// IMAGE PICKER SHEET
  /// =====================================

  void getOption(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,

      backgroundColor: Colors.transparent,

      isScrollControlled: true,

      builder: (context) {
        return Container(
          margin: EdgeInsets.all(AppSize.w(16)),

          padding: EdgeInsets.fromLTRB(
            AppSize.w(18),

            AppSize.h(14),

            AppSize.w(18),

            AppSize.h(24),
          ),

          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark
                ? const Color(0xFF132033)
                : theme.cardColor,

            borderRadius: BorderRadius.circular(28),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.18),

                blurRadius: 24,

                offset: const Offset(0, -4),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              /// HANDLE
              Container(
                width: AppSize.w(44),

                height: AppSize.h(5),

                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark
                      ? const Color(0xFF334155)
                      : Colors.grey.shade300,

                  borderRadius: BorderRadius.circular(100),
                ),
              ),

              SizedBox(height: AppSize.h(20)),

              /// TITLE
              Text(
                "Upload Profile Photo",

                style: TextStyle(
                  fontSize: AppSize.sp(17),

                  fontWeight: FontWeight.w700,

                  color: theme.textTheme.bodyLarge?.color,
                ),
              ),

              SizedBox(height: AppSize.h(6)),

              Text(
                "Choose image source",

                style: TextStyle(
                  fontSize: AppSize.sp(12),

                  color: theme.textTheme.bodySmall?.color,
                ),
              ),

              SizedBox(height: AppSize.h(26)),

              /// OPTIONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  /// CAMERA
                  _buildOptionItem(
                    icon: Icons.camera_alt_rounded,

                    label: "Camera",

                    onTap: () {
                      Navigator.pop(context);

                      _pickImageFromCamera();
                    },
                  ),

                  /// DIVIDER
                  Container(
                    height: AppSize.h(70),

                    width: 1,

                    color: theme.brightness == Brightness.dark
                        ? const Color(0xFF243041)
                        : Colors.grey.shade200,
                  ),

                  /// GALLERY
                  _buildOptionItem(
                    icon: Icons.photo_library_rounded,

                    label: "Gallery",

                    onTap: () {
                      Navigator.pop(context);

                      pickFromGallery();
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  bool validateForm() {
    setState(() {
      phoneError = null;
      dobError = null;
      genderError = null;
      addressError = null;
      stateError = null;
      cityError = null;
      pincodeError = null;
      imageError = null;

      if (selectedImage == null) {
        imageError = "Profile photo required";
      }

      if (phoneController.text.trim().isEmpty) {
        phoneError = "Phone number is required";
      } else if (phoneController.text.trim().length != 10) {
        phoneError = "Enter valid phone number";
      }

      if (dobController.text.trim().isEmpty) {
        dobError = "Date of birth required";
      }

      if (selectedGender == null) {
        genderError = "Select gender";
      }

      if (addressController.text.trim().isEmpty) {
        addressError = "Address required";
      }

      if (selectedState == null) {
        stateError = "Select state";
      }

      if (selectedCity == null) {
        cityError = "Select city";
      }

      if (pincodeController.text.trim().isEmpty) {
        pincodeError = "Pincode required";
      } else if (pincodeController.text.trim().length != 6) {
        pincodeError = "Enter valid pincode";
      }
    });

    return phoneError == null &&
        dobError == null &&
        genderError == null &&
        addressError == null &&
        stateError == null &&
        cityError == null &&
        pincodeError == null;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  print("Profile Clicked");
                  getOption(context);
                },
                child: _buildProfileImage(),
              ),
              if (imageError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    imageError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(width: 5),
              Expanded(
                child: CustomTextField(
                  hintText: "Full Name",
                  prefixIcon: Icons.person_outline,
                  controller: nameController,
                  enabled: false,
                  isReadonly: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          CustomTextField(
            hintText: "Email",
            isReadonly: true,
            controller: emailController,
            enabled: false,
            prefixIcon: Icons.email_outlined,
          ),
          const SizedBox(height: 2),
          CustomTextField(
            hintText: "Phone *",
            controller: phoneController,
            prefixIcon: Icons.phone,
            errorText: phoneError,
            maxLength: 10,
            hideCounter: true,
            keyboardType: TextInputType.phone,
            focusNode: phoneFocus,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(addressFocus);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomTextField(
                  hintText: "dd/mm/yyyy",
                  labelText: "Date of Birth",
                  errorText: dobError,
                  isReadonly: true,
                  onTap: () => _selectDate(context),
                  controller: dobController,
                  suffixIcon: Icons.calendar_today,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Buildselectfield(
                  title: selectedGender ?? "Gender",
                  icon: Icons.person_outline,
                  onTap: () {
                    getGenders(context);
                  },
                ),
              ),
            ],
          ),
          CustomTextField(
            hintText: "House / Street Address",
            labelText: "Address *",
            controller: addressController,
            maxLine: 4,
            errorText: addressError,
            maxLength: 100,
            hideCounter: true,
            focusNode: addressFocus,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(pincodeFocus);
            },
          ),
          Buildselectfield(
            title: selectedState ?? "Select State",
            icon: Icons.map_outlined,
            onTap: () {
              getStates(context);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Buildselectfield(
                  title: selectedCity ?? "Select City",
                  icon: Icons.location_city_outlined,
                  onTap: () {
                    getCities(context);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Expanded(
                  child: CustomTextField(
                    hintText: "Pincode",
                    controller: pincodeController,
                    errorText: pincodeError,
                    maxLength: 6,
                    hideCounter: true,
                    keyboardType: TextInputType.number,
                    focusNode: pincodeFocus,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage() {
    return Stack(
      children: [
        Container(
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(45),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 6,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: ClipOval(
            child: selectedImage != null
                ? Image.file(
                    File(selectedImage!.path),
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  )
                : Image.asset("assets/profile/profile.jpg", fit: BoxFit.cover),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(
              Icons.camera_alt_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}
