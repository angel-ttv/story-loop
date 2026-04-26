import 'dart:io';
import 'dart:developer' as dev; // Para usar log en lugar de print
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  // 1. Seleccionar imagen de la galería
  Future<File?> pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  // 2. Subir imagen a Firebase Storage
  Future<String?> uploadCover(File image, String postId) async {
    try {
      // Creamos la referencia en la carpeta 'covers'
      Reference ref = _storage.ref().child('covers').child('$postId.jpg');

      // Subimos el archivo
      UploadTask uploadTask = ref.putFile(image);
      TaskSnapshot snapshot = await uploadTask;

      // Obtenemos la URL de descarga
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      dev.log("Error al subir imagen: $e"); // Mejor que print para producción
      return null;
    }
  }
}
