import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/crop_entity.dart';
import '../../../domain/entities/user_entity.dart';
import '../../blocs/auth_bloc/auth_bloc.dart';
import '../../blocs/auth_bloc/auth_state.dart';
import '../../blocs/crop_bloc/crop_bloc.dart';
import '../../blocs/crop_bloc/crop_event.dart';
import '../../blocs/crop_bloc/crop_state.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/input_field.dart';
import '../../widgets/common/loading_indicator.dart';

class AddCropPage extends StatefulWidget {
  final CropEntity? crop; // For editing

  const AddCropPage({super.key, this.crop});

  @override
  State<AddCropPage> createState() => _AddCropPageState();
}

class _AddCropPageState extends State<AddCropPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _plantingDateController = TextEditingController();
  final _expectedHarvestController = TextEditingController();
  
  String _selectedCropType = AppConstants.cropTypes.first;
  String? _selectedImage;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.crop != null;
    if (_isEditing) {
      _initializeEditData();
    }
  }

  void _initializeEditData() {
    final crop = widget.crop!;
    _nameController.text = crop.name;
    _selectedCropType = crop.type;
    _plantingDateController.text = crop.plantingDate.formatAsDate();
    if (crop.expectedHarvestDate != null) {
      _expectedHarvestController.text = crop.expectedHarvestDate!.formatAsDate();
    }
    _selectedImage = crop.imageUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _plantingDateController.dispose();
    _expectedHarvestController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final image = await Helpers.pickImage(source);
    if (image != null) {
      setState(() {
        _selectedImage = image.path;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        final crop = CropEntity(
          id: _isEditing ? widget.crop!.id : DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameController.text.trim(),
          type: _selectedCropType,
          plantingDate: DateTime.parse(_plantingDateController.text),
          expectedHarvestDate: _expectedHarvestController.text.isNotEmpty
              ? DateTime.parse(_expectedHarvestController.text)
              : null,
          imageUrl: _selectedImage,
          healthScore: _isEditing ? widget.crop!.healthScore : 1.0,
          growthStage: _isEditing ? widget.crop!.growthStage : 'Seedling',
          location: authState.user.farmInfo.location,
          createdAt: _isEditing ? widget.crop!.createdAt : DateTime.now(),
          updatedAt: DateTime.now(),
        );

        if (_isEditing) {
          context.read<CropBloc>().add(CropUpdateRequested(crop));
        } else {
          context.read<CropBloc>().add(CropAddRequested(crop));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Crop' : AppStrings.addCrop),
      ),
      body: BlocListener<CropBloc, CropState>(
        listener: (context, state) {
          if (state is CropLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(_isEditing ? 'Crop updated successfully!' : 'Crop added successfully!'),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.of(context).pop();
          } else if (state is CropError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: BlocBuilder<CropBloc, CropState>(
          builder: (context, state) {
            if (state is CropLoading) {
              return const Center(child: LoadingIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image Selection
                    _buildImageSection(),
                    const SizedBox(height: 20),
                    
                    // Crop Name
                    InputField(
                      controller: _nameController,
                      label: AppStrings.cropName,
                      prefixIcon: Icons.local_florist,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Crop name is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // Crop Type
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCropType,
                      decoration: InputDecoration(
                        labelText: 'Crop Type',
                        prefixIcon: const Icon(Icons.category),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: AppColors.surface,
                      ),
                      items: AppConstants.cropTypes.map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCropType = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // Planting Date
                    InputField(
                      controller: _plantingDateController,
                      label: AppStrings.plantingDate,
                      prefixIcon: Icons.calendar_today,
                      readOnly: true,
                      onTap: () => _selectDate(_plantingDateController),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Planting date is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // Expected Harvest Date
                    InputField(
                      controller: _expectedHarvestController,
                      label: AppStrings.expectedHarvest,
                      prefixIcon: Icons.event,
                      readOnly: true,
                      onTap: () => _selectDate(_expectedHarvestController),
                    ),
                    const SizedBox(height: 30),
                    
                    // Submit Button
                    AppButton(
                      text: _isEditing ? 'Update Crop' : AppStrings.save,
                      onPressed: _submitForm,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Crop Image',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            if (_selectedImage != null)
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: FileImage(File(_selectedImage!)),
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_outlined,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No image selected',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text(AppStrings.camera),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text(AppStrings.gallery),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2025),
    );
    if (picked != null) {
      controller.text = picked.formatAsDate();
    }
  }
}