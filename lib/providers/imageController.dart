import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ImageController extends GetxController {
  // متغير لمسار الصورة المحفوظة، مُراقب بواسطة GetX
  RxString imagePath = ''.obs;

  // دالة لتحميل الصورة من الاستديو وحفظها في ذاكرة التطبيق
  Future<void> pickAndSaveImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        // 1. الحصول على مسار مجلد "documents" الخاص بالتطبيق
        final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
        
        // 2. إنشاء مجلد فرعي مخصص للصور لضمان التنظيم
        final Directory imagesDir = Directory('${appDocumentsDir.path}/images');
        if (!await imagesDir.exists()) {
          await imagesDir.create(recursive: true);
        }
        
        // 3. توليد اسم فريد للملف باستخدام الوقت الحالي لتجنب التكرار
        final String fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
        final String newFilePath = '${imagesDir.path}/$fileName';
        
        // 4. حفظ الصورة عن طريق نسخها إلى المسار الجديد
        final File newImage = File(pickedFile.path);
        await newImage.copy(newFilePath);
        
        // 5. تحديث مسار الصورة في المتغير المُراقب
        imagePath.value = newFilePath;
        print('تم حفظ الصورة بنجاح في: $newFilePath');
        
      } else {
        print('لم يتم اختيار صورة.');
      }
    } catch (e) {
      // 6. التعامل مع أي أخطاء محتملة أثناء العملية
      print('حدث خطأ أثناء تحميل أو حفظ الصورة: $e');
    }
  }

  // دالة اختيارية لإعادة تحميل الصورة من المسار المحفوظ
  Future<void> loadImageFromDisk() async {
    final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    final Directory imagesDir = Directory('${appDocumentsDir.path}/images');

    if (await imagesDir.exists()) {
      final List<FileSystemEntity> files = imagesDir.listSync();
      if (files.isNotEmpty) {
        // نختار آخر صورة تم حفظها
        imagePath.value = files.last.path;
        print('تم تحميل الصورة من الذاكرة: ${imagePath.value}');
      }
    }
  }
}