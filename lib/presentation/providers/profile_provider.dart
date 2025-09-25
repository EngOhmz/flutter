import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/utils/file_utils.dart';
import '../../data/models/profile_model.dart';
import '../../data/repositories/profile_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileRepository _profileRepository = ProfileRepository();
  ProfileModel? _profile;
  bool _isLoading = false;
  String? _error;

  // Getters
  ProfileModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize the provider
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _profileRepository.init();
      _profile = await _profileRepository.getProfile();
    } catch (e) {
      _error = 'Failed to load profile: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load profile data
  Future<void> _loadProfile() async {
    try {
      _profile = _profileRepository.getProfile();
      notifyListeners();
    } catch (e) {
      _setError('Failed to load profile: $e');
    }
  }

  // Update basic profile info
  Future<void> updateProfile({
    required String name,
    required String email,
    String? phone,
    String? address,
    String? careerSummary,
  }) async {
    try {
      _setLoading(true);
      
      final updatedProfile = (_profile ?? ProfileModel(name: name, email: email)).copyWith(
        name: name,
        email: email,
        phone: phone,
        address: address,
        careerSummary: careerSummary,
        lastUpdated: DateTime.now(),
      );
      
      await _profileRepository.saveProfile(updatedProfile);
      _profile = updatedProfile;
      notifyListeners();
    } catch (e) {
      _setError('Failed to update profile: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Update profile image
  Future<void> updateProfileImage() async {
    try {
      final file = await FileUtils.pickAndSaveFile(['jpg', 'jpeg', 'png']);
      if (file != null) {
        _setLoading(true);
        
        // Delete old image if exists
        if (_profile?.profileImagePath != null) {
          await FileUtils.deleteFile(_profile!.profileImagePath);
        }
        
        // Update profile with new image path
        final updatedProfile = _profile?.copyWith(profileImagePath: file.path) ??
            ProfileModel(
              name: 'New User',
              email: '',
              profileImagePath: file.path,
            );
        
        await _profileRepository.saveProfile(updatedProfile);
        _profile = updatedProfile;
        notifyListeners();
      }
    } catch (e) {
      _setError('Failed to update profile image: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Add education
  Future<void> addEducation(Education education) async {
    try {
      _setLoading(true);
      await _profileRepository.addEducation(education);
      await _loadProfile();
    } catch (e) {
      _setError('Failed to add education: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Update education
  Future<void> updateEducation(Education education) async {
    try {
      _setLoading(true);
      await _profileRepository.updateEducation(education);
      await _loadProfile();
    } catch (e) {
      _setError('Failed to update education: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Delete education
  Future<void> deleteEducation(String educationId) async {
    try {
      _setLoading(true);
      await _profileRepository.deleteEducation(educationId);
      await _loadProfile();
    } catch (e) {
      _setError('Failed to delete education: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Helper methods
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    if (error != null) {
      debugPrint('ProfileProvider Error: $error');
    }
    notifyListeners();
  }

  // Clean up
  @override
  void dispose() {
    _profileRepository.close();
    super.dispose();
  }
}
