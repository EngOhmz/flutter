import 'dart:io';

import 'package:hive/hive.dart';
import '../../core/utils/logger.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  static const String _boxName = 'profile_box';
  late Box<ProfileModel> _profileBox;

  // Initialize Hive box
  Future<void> init() async {
    try {
      if (!Hive.isAdapterRegistered(0)) {
        // Register adapters with type IDs
        if (!Hive.isAdapterRegistered(0)) {
          Hive.registerAdapter(ProfileModelAdapter());
        }
        if (!Hive.isAdapterRegistered(1)) {
          Hive.registerAdapter(EducationAdapter());
        }
      }
      _profileBox = await Hive.openBox<ProfileModel>(_boxName);
    } catch (e, stackTrace) {
      Logger.e('Error initializing Hive', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  // Get the user's profile
  ProfileModel? getProfile() {
    if (_profileBox.isEmpty) return null;
    return _profileBox.getAt(0);
  }

  // Save or update the user's profile
  Future<void> saveProfile(ProfileModel profile) async {
    if (_profileBox.isEmpty) {
      await _profileBox.add(profile);
    } else {
      await _profileBox.putAt(0, profile);
    }
  }

  // Update profile image path
  Future<void> updateProfileImage(String imagePath) async {
    final profile = getProfile();
    if (profile != null) {
      // Delete old image if it exists and is different from the new one
      if (profile.profileImagePath != null && 
          profile.profileImagePath != imagePath) {
        try {
          final file = File(profile.profileImagePath!);
          if (await file.exists()) {
            await file.delete();
          }
        } catch (e) {
          print('Error deleting old profile image: $e');
        }
      }
      
      await saveProfile(profile.copyWith(
        profileImagePath: imagePath,
        lastUpdated: DateTime.now(),
      ));
    }
  }

  // Add education entry
  Future<void> addEducation(Education education) async {
    final profile = getProfile();
    if (profile != null) {
      final updatedEducation = List<Education>.from(profile.education)..add(education);
      await saveProfile(profile.copyWith(
        education: updatedEducation,
        lastUpdated: DateTime.now(),
      ));
    }
  }

  // Update education entry
  Future<void> updateEducation(Education updatedEducation) async {
    final profile = getProfile();
    if (profile != null) {
      final updatedList = profile.education.map((edu) {
        return edu.id == updatedEducation.id ? updatedEducation : edu;
      }).toList();
      
      await saveProfile(profile.copyWith(
        education: updatedList,
        lastUpdated: DateTime.now(),
      ));
    }
  }

  // Delete education entry
  Future<void> deleteEducation(String educationId) async {
    final profile = getProfile();
    if (profile != null) {
      final updatedList = profile.education
          .where((edu) => edu.id != educationId)
          .toList();
          
      await saveProfile(profile.copyWith(
        education: updatedList,
        lastUpdated: DateTime.now(),
      ));
    }
  }

  // Close the Hive box when done
  Future<void> close() async {
    await _profileBox.close();
  }
}
