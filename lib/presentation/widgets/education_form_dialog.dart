import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/profile_model.dart';

class EducationFormDialog extends StatefulWidget {
  final Education? education;
  final Function(Education) onSave;

  const EducationFormDialog({
    super.key,
    this.education,
    required this.onSave,
  });

  @override
  State<EducationFormDialog> createState() => _EducationFormDialogState();
}

class _EducationFormDialogState extends State<EducationFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _institutionController;
  late TextEditingController _degreeController;
  late TextEditingController _fieldOfStudyController;
  late TextEditingController _descriptionController;
  late DateTime _startDate;
  DateTime? _endDate;
  bool _isCurrent = false;

  @override
  void initState() {
    super.initState();
    final education = widget.education;
    _institutionController = TextEditingController(text: education?.institution ?? '');
    _degreeController = TextEditingController(text: education?.degree ?? '');
    _fieldOfStudyController = TextEditingController(text: education?.fieldOfStudy ?? '');
    _descriptionController = TextEditingController(text: education?.description ?? '');
    _startDate = education?.startDate ?? DateTime.now();
    _endDate = education?.endDate;
    _isCurrent = education?.isCurrent ?? false;
  }

  @override
  void dispose() {
    _institutionController.dispose();
    _degreeController.dispose();
    _fieldOfStudyController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate ? _startDate : (_endDate ?? DateTime.now()),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(_startDate)) {
            _endDate = null;
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final education = Education(
        id: widget.education?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        institution: _institutionController.text.trim(),
        degree: _degreeController.text.trim(),
        fieldOfStudy: _fieldOfStudyController.text.trim(),
        startDate: _startDate,
        endDate: _isCurrent ? null : _endDate,
        isCurrent: _isCurrent,
        description: _descriptionController.text.trim().isNotEmpty 
            ? _descriptionController.text.trim() 
            : null,
      );
      
      widget.onSave(education);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AlertDialog(
      title: Text(
        widget.education == null ? 'Add Education' : 'Edit Education',
        style: theme.textTheme.titleLarge,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Institution
              TextFormField(
                controller: _institutionController,
                decoration: const InputDecoration(
                  labelText: 'Institution',
                  hintText: 'e.g., Harvard University',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the institution name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Degree
              TextFormField(
                controller: _degreeController,
                decoration: const InputDecoration(
                  labelText: 'Degree',
                  hintText: 'e.g., Bachelor of Science',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the degree';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Field of Study
              TextFormField(
                controller: _fieldOfStudyController,
                decoration: const InputDecoration(
                  labelText: 'Field of Study',
                  hintText: 'e.g., Computer Science',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the field of study';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Start Date
              ListTile(
                title: const Text('Start Date'),
                subtitle: Text(
                  DateFormat('MMM yyyy').format(_startDate),
                  style: theme.textTheme.bodyMedium,
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context, true),
              ),
              
              // End Date or Current
              SwitchListTile(
                title: const Text('Currently studying here'),
                value: _isCurrent,
                onChanged: (value) {
                  setState(() {
                    _isCurrent = value;
                    if (!_isCurrent) {
                      _endDate = DateTime.now();
                    }
                  });
                },
              ),
              
              if (!_isCurrent) ...[
                ListTile(
                  title: const Text('End Date'),
                  subtitle: Text(
                    _endDate == null
                        ? 'Select end date'
                        : DateFormat('MMM yyyy').format(_endDate!),
                    style: theme.textTheme.bodyMedium,
                  ),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () => _selectDate(context, false),
                ),
                if (_endDate != null && _endDate!.isBefore(_startDate))
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 8),
                    child: Text(
                      'End date must be after start date',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
              ],
              
              const SizedBox(height: 16),
              
              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  hintText: 'Add any additional details',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
                textInputAction: TextInputAction.done,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        ElevatedButton(
          onPressed: _submitForm,
          child: const Text('SAVE'),
        ),
      ],
    );
  }
}
