import 'package:flutter/material.dart';
import 'package:flutter_application_5/UI/screens/contact_details.dart';
import '../Utilites/app_style.dart';
import '../Utilities/app_style.dart';
// import 'contact_added.dart';

class AddNewContact extends StatefulWidget {
  static const routeName = "AddNewContact";
  const AddNewContact({super.key});

  @override
  State<AddNewContact> createState() => _AddNewContactState();
}

class _AddNewContactState extends State<AddNewContact> {
  String? selectedImage;

  final List<String> images = [
    'assets/images/light.jpg',
    'assets/images/download (6).jpg',
    'assets/images/download (5).jpg',
  ];

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void showImagePicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColor.dartBlue,
          title: const Text(
            "Choose Image",
            style: TextStyle(color: AppColor.gold),
          ),
          content: SizedBox(
            height: 250,
            width: double.maxFinite,
            child: GridView.builder(
              itemCount: images.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedImage = images[index];
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColor.gold),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(images[index], fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void saveContact() async {
    if (selectedImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select an image')));
      return;
    }
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all the fields')),
      );
      return;
    }

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ContactDetailsScreen(
          imagePath: selectedImage!,
          name: nameController.text,
          phone: phoneController.text,
          email: emailController.text,
        ),
      ),
    );

    if (result == true) {
      setState(() {
        selectedImage = null;
        nameController.clear();
        phoneController.clear();
        emailController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.dartBlue,
      appBar: AppBar(
        backgroundColor: AppColor.dartBlue,
        title: const Text("Add Contact"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: showImagePicker,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.gold, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: selectedImage == null
                    ? const Icon(Icons.add, color: AppColor.gold, size: 40)
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(selectedImage!, fit: BoxFit.cover),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              style: const TextStyle(color: AppColor.gold),
              decoration: InputDecoration(
                hintText: "Name",
                hintStyle: const TextStyle(
                  color: AppColor.lightBlue,
                  fontSize: 16,
                ),
                filled: true,
                fillColor: AppColor.dartBlue,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
              ),
              cursorColor: AppColor.gold,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: AppColor.gold),
              decoration: InputDecoration(
                hintText: "Phone",
                hintStyle: const TextStyle(
                  color: AppColor.lightBlue,
                  fontSize: 16,
                ),
                filled: true,
                fillColor: AppColor.dartBlue,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
              ),
              cursorColor: AppColor.gold,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: AppColor.gold),
              decoration: InputDecoration(
                hintText: "Email",
                hintStyle: const TextStyle(
                  color: AppColor.lightBlue,
                  fontSize: 16,
                ),
                filled: true,
                fillColor: AppColor.dartBlue,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColor.gold, width: 2),
                ),
              ),
              cursorColor: AppColor.gold,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.gold,
                foregroundColor: AppColor.dartBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.normal,
                ),
                shadowColor: Colors.transparent,
              ),
              onPressed: saveContact,
              child: const Center(child: Text("Save")),
            ),
          ],
        ),
      ),
    );
  }
}
