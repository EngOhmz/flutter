import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:math' show log, pow;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';

import 'logger.dart';

/// A utility class for handling file operations.
class FileUtils {
  // Private constructor to prevent instantiation
  FileUtils._();

  /// Get the application documents directory path
  static Future<String> get _appDocDirPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  /// Get the temporary directory path
  static Future<String> get _tempDirPath async {
    final directory = await getTemporaryDirectory();
    return directory.path;
  }

  /// Save a file to the application documents directory
  static Future<File> saveFile(File file, String fileName) async {
    try {
      final appDir = await _appDocDirPath;
      final savedFile = await file.copy('$appDir/$fileName');
      Logger.fileOperation('File saved', savedFile.path);
      return savedFile;
    } catch (e, stackTrace) {
      Logger.fileOperation(
        'Error saving file: ${e.toString()}',
        file.path,
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Save bytes to a file in the application documents directory
  static Future<File> saveBytes(Uint8List bytes, String fileName) async {
    try {
      final appDir = await _appDocDirPath;
      final file = File('$appDir/$fileName');
      await file.writeAsBytes(bytes);
      Logger.fileOperation('Bytes saved to file', path: file.path);
      return file;
    } catch (e, stackTrace) {
      Logger.fileOperation(
        'Error saving bytes to file',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Save a network image to local storage
  static Future<File> saveNetworkImage(String url) async {
    try {
      // TODO: Replace with actual network call
      // final response = await NetworkUtils.get(url);
      throw UnimplementedError('NetworkUtils.get is not implemented');
      final bytes = response.bodyBytes;
      final fileName = '${const Uuid().v4()}${_getFileExtensionFromUrl(url)}';
      return await saveBytes(bytes, fileName);
    } catch (e, stackTrace) {
      Logger.e('Error saving network image', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Pick and save a file from the device
  static Future<File?> pickAndSaveFile({
    List<String>? allowedExtensions,
    FileType fileType = FileType.any,
    bool allowMultiple = false,
    String? fileName,
  }) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: fileType,
        allowedExtensions: allowedExtensions,
        allowMultiple: allowMultiple,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = File(result.files.first.path!);
        final savedFileName = fileName ??
            '${DateTime.now().millisecondsSinceEpoch}${path.extension(file.path)}';
        return await saveFile(file, savedFileName);
      }
    } catch (e, stackTrace) {
      Logger.e('Error picking file', error: e, stackTrace: stackTrace);
      rethrow;
    }
    return null;
  }

  /// Delete a file from the device
  static Future<void> deleteFile(String? filePath) async {
    if (filePath == null) return;

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        Logger.fileOperation('File deleted', path: filePath);
      }
    } catch (e, stackTrace) {
      Logger.fileOperation(
        'Error deleting file',
        path: filePath,
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get file size in bytes
  static Future<int> getFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e, stackTrace) {
      Logger.e('Error getting file size', error: e, stackTrace: stackTrace);
      return 0;
    }
  }

  /// Get file extension from URL
  static String _getFileExtensionFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return path.extension(uri.path);
    } catch (e) {
      return '';
    }
  }

  /// Check if a file exists
  static Future<bool> fileExists(String filePath) async {
    try {
      final file = File(filePath);
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  /// Get MIME type from file extension
  static String? getMimeType(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    switch (ext) {
      case '.jpg':
      case '.jpeg':
        return 'image/jpeg';
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.pdf':
        return 'application/pdf';
      case '.doc':
        return 'application/msword';
      case '.docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case '.xls':
        return 'application/vnd.ms-excel';
      case '.xlsx':
        return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      case '.ppt':
        return 'application/vnd.ms-powerpoint';
      case '.pptx':
        return 'application/vnd.openxmlformats-officedocument.presentationml.presentation';
      case '.zip':
        return 'application/zip';
      case '.txt':
        return 'text/plain';
      case '.html':
      case '.htm':
        return 'text/html';
      default:
        return 'application/octet-stream';
    }
  }

  /// Get file icon based on MIME type
  static IconData getFileIcon(String? mimeType) {
    if (mimeType == null) return Icons.insert_drive_file;

    if (mimeType.startsWith('image/')) {
      return Icons.image;
    } else if (mimeType.startsWith('video/')) {
      return Icons.videocam;
    } else if (mimeType.startsWith('audio/')) {
      return Icons.audiotrack;
    } else if (mimeType.contains('pdf')) {
      return Icons.picture_as_pdf;
    } else if (mimeType.contains('word')) {
      return Icons.description;
    } else if (mimeType.contains('excel') || mimeType.contains('spreadsheet')) {
      return Icons.table_chart;
    } else if (mimeType.contains('powerpoint') || mimeType.contains('presentation')) {
      return Icons.slideshow;
    } else if (mimeType.contains('zip') || mimeType.contains('compressed')) {
      return Icons.archive;
    } else if (mimeType.startsWith('text/')) {
      return Icons.text_fields;
    } else {
      return Icons.insert_drive_file;
    }
  }

  /// Convert image file to Uint8List
  static Future<Uint8List> imageFileToBytes(File file) async {
    try {
      return await file.readAsBytes();
    } catch (e, stackTrace) {
      Logger.e('Error converting image to bytes', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Convert image file to Image widget
  static Future<Image> imageFileToWidget(File file, {double? width, double? height, BoxFit? fit}) async {
    try {
      final bytes = await file.readAsBytes();
      return Image.memory(
        bytes,
        width: width,
        height: height,
        fit: fit,
      );
    } catch (e, stackTrace) {
      Logger.e('Error converting image to widget', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Convert image file to ImageProvider
  static ImageProvider imageFileToProvider(File file) {
    try {
      return FileImage(file);
    } catch (e, stackTrace) {
      Logger.e('Error converting image to provider', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Get all files in a directory
  static Future<List<FileSystemEntity>> listFiles(String dirPath, {bool recursive = false}) async {
    try {
      final directory = Directory(dirPath);
      if (await directory.exists()) {
        return directory.list(recursive: recursive).toList();
      }
      return [];
    } catch (e, stackTrace) {
      Logger.e('Error listing files', error: e, stackTrace: stackTrace);
      return [];
    }
  }

  /// Create a directory if it doesn't exist
  static Future<Directory> createDirectory(String dirPath) async {
    try {
      final directory = Directory(dirPath);
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }
      return directory;
    } catch (e, stackTrace) {
      Logger.e('Error creating directory', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Save a widget as an image file
  static Future<File> saveWidgetAsImage(
    GlobalKey globalKey, {
    String? fileName,
    double pixelRatio = 1.0,
  }) async {
    try {
      final boundary = globalKey.currentContext?.findRenderObject() as dynamic;
      if (boundary == null) {
        throw Exception('Could not find render boundary');
      }

      final image = await boundary.toImage(pixelRatio: pixelRatio);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final bytes = byteData?.buffer.asUint8List();

      if (bytes == null) {
        throw Exception('Could not convert widget to image');
      }

      final appDir = await _appDocDirPath;
      final file = File('$appDir/${fileName ?? 'screenshot_${DateTime.now().millisecondsSinceEpoch}.png'}');
      await file.writeAsBytes(bytes);
      
      Logger.fileOperation('Widget saved as image', path: file.path);
      return file;
    } catch (e, stackTrace) {
      Logger.e('Error saving widget as image', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Get file name from path
  static String getFileName(String filePath) {
    return path.basename(filePath);
  }

  /// Get file extension from path
  static String getFileExtension(String filePath) {
    return path.extension(filePath).toLowerCase();
  }

  /// Get file name without extension from path
  static String getFileNameWithoutExtension(String filePath) {
    return path.basenameWithoutExtension(filePath);
  }

  /// Get directory path from file path
  static String getDirectoryPath(String filePath) {
    return path.dirname(filePath);
  }

  /// Get file size in a human-readable format
  static String formatFileSize(int bytes, {int decimals = 2}) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
    final i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  /// Check if a file is an image
  static bool isImage(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp'].contains(ext);
  }

  /// Check if a file is a video
  static bool isVideo(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.mp4', '.mov', '.avi', '.wmv', '.flv', '.mkv'].contains(ext);
  }

  /// Check if a file is a PDF
  static bool isPdf(String filePath) {
    return path.extension(filePath).toLowerCase() == '.pdf';
  }

  /// Check if a file is a document
  static bool isDocument(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.doc', '.docx', '.txt', '.rtf', '.odt'].contains(ext);
  }

  /// Check if a file is a spreadsheet
  static bool isSpreadsheet(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.xls', '.xlsx', '.csv', '.ods'].contains(ext);
  }

  /// Check if a file is a presentation
  static bool isPresentation(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.ppt', '.pptx', '.odp'].contains(ext);
  }

  /// Check if a file is an archive
  static bool isArchive(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.zip', '.rar', '.7z', '.tar', '.gz'].contains(ext);
  }
}
