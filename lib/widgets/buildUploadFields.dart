import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';


class Builduploadfields extends StatefulWidget {
  final String text;
  final bool isCamera;

  const Builduploadfields({super.key, required this.text, this.isCamera = false});

  @override
  State<Builduploadfields> createState() => _BuilduploadfieldsState();
}

class _BuilduploadfieldsState extends State<Builduploadfields> {
String? selectedFile;

  void pickFile() async {
    FilePickerResult? res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'png', 'jpeg'],
    );

    if (res != null) {
      print(res.files.single.path);
      setState(() {
        selectedFile = res.files.single.name;
      });
    }
  }

  Future<void> _pickImageFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      print(image.path);
      setState(() {
        if (image.name.length > 5 ) {
          selectedFile = "Selfie_Verification" + ".img";
        } else {
          selectedFile = image.name.substring(0,5) + "...img";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("Field Clicked");
        widget.isCamera ? _pickImageFromCamera() :
        pickFile();
      },
      child: Container(
        width: 340,
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsetsGeometry.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              offset: const Offset(2, 2),
              blurRadius: 6,
              blurStyle: BlurStyle.normal,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon( widget.isCamera ? Icons.camera_alt_outlined
                :Icons.file_upload_outlined, color: Colors.blue.shade600),
            SizedBox(width: 10),
            Text(selectedFile ?? widget.text, style: TextStyle(color: Colors.black.withOpacity(0.6))),
          ],
        ),
      ),
    );
  }
}
