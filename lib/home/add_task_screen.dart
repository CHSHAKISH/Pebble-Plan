import 'package:flutter/material.dart';
import 'package:pebble_plan/app_theme/colors.dart';
import 'package:pebble_plan/widgets/custom_textfield.dart';
import 'package:pebble_plan/services/firestore_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();

  String _selectedCategory = 'Personal';
  String _selectedPriority = 'Medium';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a title.')),
      );
      return;
    }

    DateTime? deadline;
    if (_selectedDate != null) {
      deadline = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime?.hour ?? 0,
        _selectedTime?.minute ?? 0,
      );
    }

    _firestoreService.addTask(
      _titleController.text,
      _descriptionController.text,
      _selectedCategory,
      _selectedPriority,
      deadline,
    );

    Navigator.pop(context);
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Task'),
        backgroundColor: AppColors.lightPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              controller: _titleController,
              hintText: 'Task Title',
              icon: Icons.title,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _descriptionController,
              hintText: 'Description',
              icon: Icons.description_outlined,
              maxLines: 4,
            ),
            const SizedBox(height: 20),
            _buildCategorySelector(),
            const SizedBox(height: 20),
            _buildDeadlineSelector(),
            const SizedBox(height: 20),
            _buildPrioritySelector(),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _saveTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lightPrimary,
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              child: const Text('Save Task', style: TextStyle(fontSize: 18, color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildChoiceChip('Personal'),
            const SizedBox(width: 12),
            _buildChoiceChip('Professional'),
          ],
        ),
      ],
    );
  }

  Widget _buildChoiceChip(String label) {
    return ChoiceChip(
      label: Text(label),
      selected: _selectedCategory == label,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedCategory = label;
          });
        }
      },
      selectedColor: AppColors.lightPrimary,
    );
  }

  Widget _buildDeadlineSelector() {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: _selectDate,
            child: InputDecorator(
              decoration: const InputDecoration(labelText: 'Select Date', border: OutlineInputBorder()),
              child: Text(_selectedDate == null ? 'Not Set' : '${_selectedDate!.toLocal()}'.split(' ')[0]),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InkWell(
            onTap: _selectTime,
            child: InputDecorator(
              decoration: const InputDecoration(labelText: 'Select Time', border: OutlineInputBorder()),
              child: Text(_selectedTime == null ? 'Not Set' : _selectedTime!.format(context)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrioritySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Set Priority', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildPriorityButton('Low', AppColors.priorityLow),
            _buildPriorityButton('Medium', AppColors.priorityMedium),
            _buildPriorityButton('High', AppColors.priorityHigh),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorityButton(String priority, Color color) {
    bool isSelected = _selectedPriority == priority;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedPriority = priority;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.grey[300],
        shape: const CircleBorder(),
        side: BorderSide(
          color: isSelected ? Colors.black : Colors.transparent,
          width: 2,
        ),
        padding: const EdgeInsets.all(24),
      ),
      child: Text(priority, style: TextStyle(color: isSelected ? Colors.black : Colors.grey[700])),
    );
  }
}

