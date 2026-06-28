import '../../exports.dart';

pickImage(ImageSource source) async {
  final ImagePicker picker = ImagePicker();
  final FirebaseStorage storage = FirebaseStorage.instance;
  Get.back();
  try {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      File image = File(pickedFile.path);
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference reference = storage.ref().child('profile_pics/$fileName');
      UploadTask uploadTask = reference.putFile(image);
      TaskSnapshot snapshot = await uploadTask.whenComplete(
          () => Message().toast("Image uploaded successfully", success: true));
      return await snapshot.ref.getDownloadURL();
    }
  } catch (e) {
    Message().toast("Error on updating profile picture: $e", error: true);
  }
  return "";
}
