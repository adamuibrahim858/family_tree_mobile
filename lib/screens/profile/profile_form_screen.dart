import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class ProfileFormScreen extends StatefulWidget {
  final Person? initial;
  final PersonRepository? repository;
  final bool isFirstTimeFlow;

  const ProfileFormScreen({
    super.key,
    this.initial,
    this.repository,
    this.isFirstTimeFlow = false,
  });

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final PersonRepository _repository;

  bool _isSubmitting = false;

  // Personal Info
  late final TextEditingController _titleController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _middleNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _dateOfBirthController;
  late final TextEditingController _placeOfBirthController;
  String _gender = 'male';

  // Location
  late final TextEditingController _nationalityController;
  late final TextEditingController _stateController;
  late final TextEditingController _lgaController;
  late final TextEditingController _villageController;
  late final TextEditingController _homeAddressController;
  late final TextEditingController _currentAddressController;

  // Contact
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  // Professional
  late final TextEditingController _occupationController;
  late final TextEditingController _companyController;

  // Other Information
  late final TextEditingController _religionController;
  late final TextEditingController _tribeController;
  late final TextEditingController _biographyController;
  late final TextEditingController _passportController;
  String _maritalStatus = 'single';
  String? _bloodGroup;
  String? _genotype;
  String _status = 'alive';

  // Family Info
  late final TextEditingController _fatherIdController;
  late final TextEditingController _motherIdController;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();

    final p = widget.initial;
    _titleController = TextEditingController(text: p?.title ?? '');
    _firstNameController = TextEditingController(text: p?.firstName ?? '');
    _middleNameController = TextEditingController(text: p?.middleName ?? '');
    _lastNameController = TextEditingController(text: p?.lastName ?? '');
    _dateOfBirthController = TextEditingController(text: p?.dateOfBirth ?? '');
    _placeOfBirthController = TextEditingController(
      text: p?.placeOfBirth ?? '',
    );
    if (p?.gender != null &&
        ['male', 'female', 'other'].contains(p!.gender.toLowerCase())) {
      _gender = p.gender.toLowerCase();
    }

    _nationalityController = TextEditingController(
      text: p?.nationality ?? 'Nigerian',
    );
    _stateController = TextEditingController(text: p?.state ?? '');
    _lgaController = TextEditingController(text: p?.lga ?? '');
    _villageController = TextEditingController(text: p?.village ?? '');
    _homeAddressController = TextEditingController(text: p?.homeAddress ?? '');
    _currentAddressController = TextEditingController(
      text: p?.currentAddress ?? '',
    );

    _phoneController = TextEditingController(text: p?.phone ?? '');
    _emailController = TextEditingController(text: p?.email ?? '');

    _occupationController = TextEditingController(text: p?.occupation ?? '');
    _companyController = TextEditingController(text: p?.company ?? '');

    _religionController = TextEditingController(text: p?.religion ?? '');
    _tribeController = TextEditingController(text: p?.tribe ?? '');
    _biographyController = TextEditingController(text: p?.biography ?? '');
    _passportController = TextEditingController(text: p?.passport ?? '');

    if (p?.maritalStatus != null &&
        [
          'single',
          'married',
          'divorced',
          'widowed',
          'separated',
        ].contains(p!.maritalStatus.toLowerCase())) {
      _maritalStatus = p.maritalStatus.toLowerCase();
    }
    _bloodGroup = p?.bloodGroup;
    _genotype = p?.genotype;
    if (p?.status != null &&
        ['alive', 'dead', 'unknown'].contains(p!.status.toLowerCase())) {
      _status = p.status.toLowerCase();
    }

    _fatherIdController = TextEditingController(
      text: p?.fatherId != null ? p!.fatherId.toString() : '',
    );
    _motherIdController = TextEditingController(
      text: p?.motherId != null ? p!.motherId.toString() : '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _dateOfBirthController.dispose();
    _placeOfBirthController.dispose();
    _nationalityController.dispose();
    _stateController.dispose();
    _lgaController.dispose();
    _villageController.dispose();
    _homeAddressController.dispose();
    _currentAddressController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _occupationController.dispose();
    _companyController.dispose();
    _religionController.dispose();
    _tribeController.dispose();
    _biographyController.dispose();
    _passportController.dispose();
    _fatherIdController.dispose();
    _motherIdController.dispose();
    super.dispose();
  }

  Future<void> _pickDateOfBirth() async {
    DateTime initialDate = DateTime.now().subtract(
      const Duration(days: 365 * 25),
    );
    if (_dateOfBirthController.text.isNotEmpty) {
      final parsed = DateTime.tryParse(_dateOfBirthController.text);
      if (parsed != null) initialDate = parsed;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2D6A4F),
              onPrimary: Colors.white,
              onSurface: Color(0xFF141C17),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formatted =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      setState(() {
        _dateOfBirthController.text = formatted;
      });
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final title = _titleController.text.trim();
    final firstName = _firstNameController.text.trim();
    final middleName = _middleNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final dob = _dateOfBirthController.text.trim();
    final placeOfBirth = _placeOfBirthController.text.trim();
    final nationality = _nationalityController.text.trim();
    final state = _stateController.text.trim();
    final lga = _lgaController.text.trim();
    final village = _villageController.text.trim();
    final homeAddress = _homeAddressController.text.trim();
    final currentAddress = _currentAddressController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final occupation = _occupationController.text.trim();
    final company = _companyController.text.trim();
    final religion = _religionController.text.trim();
    final tribe = _tribeController.text.trim();
    final biography = _biographyController.text.trim();
    final passport = _passportController.text.trim();
    final fatherId = int.tryParse(_fatherIdController.text.trim());
    final motherId = int.tryParse(_motherIdController.text.trim());

    final data = <String, dynamic>{
      if (title.isNotEmpty) 'title': title,
      'first_name': firstName,
      if (middleName.isNotEmpty) 'middle_name': middleName,
      'last_name': lastName,
      'gender': _gender,
      if (dob.isNotEmpty) 'date_of_birth': dob,
      if (placeOfBirth.isNotEmpty) 'place_of_birth': placeOfBirth,
      if (nationality.isNotEmpty) 'nationality': nationality,
      if (state.isNotEmpty) 'state': state,
      if (lga.isNotEmpty) 'lga': lga,
      if (village.isNotEmpty) 'village': village,
      if (homeAddress.isNotEmpty) 'home_address': homeAddress,
      if (currentAddress.isNotEmpty) 'current_address': currentAddress,
      if (phone.isNotEmpty) 'phone': phone,
      if (email.isNotEmpty) 'email': email,
      if (occupation.isNotEmpty) 'occupation': occupation,
      if (company.isNotEmpty) 'company': company,
      if (religion.isNotEmpty) 'religion': religion,
      if (tribe.isNotEmpty) 'tribe': tribe,
      'marital_status': _maritalStatus,
      if (_bloodGroup != null && _bloodGroup!.isNotEmpty)
        'blood_group': _bloodGroup,
      if (_genotype != null && _genotype!.isNotEmpty) 'genotype': _genotype,
      if (biography.isNotEmpty) 'biography': biography,
      if (passport.isNotEmpty) 'passport': passport,
      'father_id': ?fatherId,
      'mother_id': ?motherId,
      'status': _status,
    };

    try {
      if (widget.initial == null) {
        if (widget.isFirstTimeFlow) {
          final result = await _repository.saveInitialProfile(data);

          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result.message ??
                    (result.wasExistingDuplicate
                        ? 'Loaded your existing family profile.'
                        : 'Profile created successfully.'),
              ),
              backgroundColor: const Color(0xFF2D6A4F),
              duration: const Duration(seconds: 3),
            ),
          );

          Navigator.of(context).pop(result.person);
        } else {
          final created = await _repository.createPerson(data);

          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Family member created successfully.'),
              backgroundColor: Color(0xFF2D6A4F),
              duration: Duration(seconds: 2),
            ),
          );

          Navigator.of(context).pop(created);
        }
      } else {
        // Edit Profile Flow
        final updated = await _repository.updateProfile(
          widget.initial!.id,
          data,
        );

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully.'),
            backgroundColor: Color(0xFF2D6A4F),
          ),
        );

        Navigator.of(context).pop(updated);
      }
    } catch (e) {
      if (!mounted) return;

      String errorMsg = 'An error occurred while saving profile.';
      if (e is PersonApiException) {
        if (e.validationErrors.isNotEmpty) {
          final firstKey = e.validationErrors.keys.first;
          final messages = e.validationErrors[firstKey];
          errorMsg = messages != null && messages.isNotEmpty
              ? messages.first
              : e.message;
        } else {
          errorMsg = e.message;
        }
      } else {
        errorMsg = e.toString();
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMsg),
          backgroundColor: Colors.red[700],
          duration: const Duration(seconds: 4),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initial != null;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: Text(
          isEditing
              ? 'Edit Profile'
              : (widget.isFirstTimeFlow
                    ? 'Set Up Your Profile'
                    : 'New Profile'),
          style: const TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          color: const Color(0xFF1B4332),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 2),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            children: [
              if (widget.isFirstTimeFlow)
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF7F2),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFB7E4C7)),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: Color(0xFF2D6A4F),
                        size: 22,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Welcome! Enter your details to create or link your family heritage profile.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF1B4332),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // ─── 1. PERSONAL INFORMATION ───────────────────────────────────
              _buildSectionHeader(
                'Personal Information',
                Icons.person_outline_rounded,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildTextField(
                      controller: _titleController,
                      label: 'Title',
                      hint: 'Dr, Chief, etc.',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 4,
                    child: _buildTextField(
                      controller: _firstNameController,
                      label: 'First Name *',
                      hint: 'Adewale',
                      validator: (val) => val == null || val.trim().isEmpty
                          ? 'First name is required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _middleNameController,
                      label: 'Middle Name',
                      hint: 'Babatunde',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _lastNameController,
                      label: 'Last Name *',
                      hint: 'Adeyemi',
                      validator: (val) => val == null || val.trim().isEmpty
                          ? 'Last name is required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField<String>(
                      label: 'Gender *',
                      value: _gender,
                      items: const [
                        DropdownMenuItem(value: 'male', child: Text('Male')),
                        DropdownMenuItem(
                          value: 'female',
                          child: Text('Female'),
                        ),
                        DropdownMenuItem(value: 'other', child: Text('Other')),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _gender = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildDatePickerField(
                      controller: _dateOfBirthController,
                      label: 'Date of Birth',
                      hint: 'YYYY-MM-DD',
                      onTap: _pickDateOfBirth,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _placeOfBirthController,
                label: 'Place of Birth',
                hint: 'Ibadan, Oyo State',
                prefixIcon: Icons.location_city_outlined,
              ),

              const SizedBox(height: 24),

              // ─── 2. LOCATION ───────────────────────────────────────────────
              _buildSectionHeader('Location', Icons.map_outlined),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _nationalityController,
                      label: 'Nationality',
                      hint: 'Nigerian',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _stateController,
                      label: 'State',
                      hint: 'Oyo',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _lgaController,
                      label: 'LGA',
                      hint: 'Ibadan North',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _villageController,
                      label: 'Village / Hometown',
                      hint: 'Bodija',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _homeAddressController,
                label: 'Home Address',
                hint: 'Family ancestral residence',
                prefixIcon: Icons.home_outlined,
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _currentAddressController,
                label: 'Current Address',
                hint: 'Present residential address',
                prefixIcon: Icons.location_on_outlined,
              ),

              const SizedBox(height: 24),

              // ─── 3. CONTACT ────────────────────────────────────────────────
              _buildSectionHeader(
                'Contact Information',
                Icons.contact_phone_outlined,
              ),
              _buildTextField(
                controller: _phoneController,
                label: 'Phone Number',
                hint: '+2348012345678 or 08012345678',
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_outlined,
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _emailController,
                label: 'Email Address',
                hint: 'user@example.com',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
              ),

              const SizedBox(height: 24),

              // ─── 4. PROFESSIONAL INFORMATION ───────────────────────────────
              _buildSectionHeader(
                'Professional Information',
                Icons.work_outline_rounded,
              ),
              _buildTextField(
                controller: _occupationController,
                label: 'Occupation',
                hint: 'e.g. Legal Practitioner, Engineer',
                prefixIcon: Icons.badge_outlined,
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _companyController,
                label: 'Company / Organization',
                hint: 'e.g. Adeyemi & Co Chambers',
                prefixIcon: Icons.business_outlined,
              ),

              const SizedBox(height: 24),

              // ─── 5. OTHER INFORMATION ──────────────────────────────────────
              _buildSectionHeader('Other Information', Icons.category_outlined),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _religionController,
                      label: 'Religion',
                      hint: 'Christianity, Islam, etc.',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _tribeController,
                      label: 'Tribe',
                      hint: 'Yoruba, Hausa, Igbo, etc.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField<String>(
                      label: 'Marital Status *',
                      value: _maritalStatus,
                      items: const [
                        DropdownMenuItem(
                          value: 'single',
                          child: Text('Single'),
                        ),
                        DropdownMenuItem(
                          value: 'married',
                          child: Text('Married'),
                        ),
                        DropdownMenuItem(
                          value: 'divorced',
                          child: Text('Divorced'),
                        ),
                        DropdownMenuItem(
                          value: 'widowed',
                          child: Text('Widowed'),
                        ),
                        DropdownMenuItem(
                          value: 'separated',
                          child: Text('Separated'),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _maritalStatus = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildDropdownField<String>(
                      label: 'Status *',
                      value: _status,
                      items: const [
                        DropdownMenuItem(value: 'alive', child: Text('Alive')),
                        DropdownMenuItem(
                          value: 'dead',
                          child: Text('Deceased'),
                        ),
                        DropdownMenuItem(
                          value: 'unknown',
                          child: Text('Unknown'),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _status = val);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField<String?>(
                      label: 'Blood Group',
                      value: _bloodGroup,
                      items: const [
                        DropdownMenuItem(value: null, child: Text('Select...')),
                        DropdownMenuItem(value: 'A+', child: Text('A+')),
                        DropdownMenuItem(value: 'A-', child: Text('A-')),
                        DropdownMenuItem(value: 'B+', child: Text('B+')),
                        DropdownMenuItem(value: 'B-', child: Text('B-')),
                        DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                        DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                        DropdownMenuItem(value: 'O+', child: Text('O+')),
                        DropdownMenuItem(value: 'O-', child: Text('O-')),
                      ],
                      onChanged: (val) => setState(() => _bloodGroup = val),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildDropdownField<String?>(
                      label: 'Genotype',
                      value: _genotype,
                      items: const [
                        DropdownMenuItem(value: null, child: Text('Select...')),
                        DropdownMenuItem(value: 'AA', child: Text('AA')),
                        DropdownMenuItem(value: 'AS', child: Text('AS')),
                        DropdownMenuItem(value: 'SS', child: Text('SS')),
                        DropdownMenuItem(value: 'AC', child: Text('AC')),
                        DropdownMenuItem(value: 'SC', child: Text('SC')),
                      ],
                      onChanged: (val) => setState(() => _genotype = val),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _biographyController,
                label: 'Biography / Notes',
                hint: 'Brief background, personal story, or achievements...',
                maxLines: 4,
              ),

              const SizedBox(height: 24),

              // ─── 6. FAMILY INFORMATION ─────────────────────────────────────
              _buildSectionHeader(
                'Family Links',
                Icons.family_restroom_outlined,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _fatherIdController,
                      label: 'Father Person ID',
                      hint: 'Optional ID',
                      keyboardType: TextInputType.number,
                      prefixIcon: Icons.person_outline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _motherIdController,
                      label: 'Mother Person ID',
                      hint: 'Optional ID',
                      keyboardType: TextInputType.number,
                      prefixIcon: Icons.person_outline,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ─── 7. PHOTO / PASSPORT ───────────────────────────────────────
              _buildSectionHeader('Profile Photo', Icons.photo_camera_outlined),
              _buildTextField(
                controller: _passportController,
                label: 'Passport Photo URL',
                hint: 'https://example.com/photos/passport.jpg',
                keyboardType: TextInputType.url,
                prefixIcon: Icons.image_outlined,
              ),

              const SizedBox(height: 32),

              // ─── SUBMIT BUTTON ─────────────────────────────────────────────
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _handleSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D6A4F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          isEditing
                              ? 'Save Changes'
                              : (widget.isFirstTimeFlow
                                    ? 'Save & Continue'
                                    : 'Create Person'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF2D6A4F)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B4332),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    IconData? prefixIcon,
    TextInputType? keyboardType,
    int maxLines = 1,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B4332),
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          obscureText: obscureText,
          validator: validator,
          decoration: _inputDecoration(hintText: hint, prefixIcon: prefixIcon),
        ),
      ],
    );
  }

  Widget _buildDatePickerField({
    required TextEditingController controller,
    required String label,
    String? hint,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B4332),
            ),
          ),
        ),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: IgnorePointer(
            child: TextFormField(
              controller: controller,
              decoration: _inputDecoration(
                hintText: hint,
                prefixIcon: Icons.calendar_today_outlined,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B4332),
            ),
          ),
        ),
        DropdownButtonFormField<T>(
          initialValue: value,
          items: items,
          onChanged: onChanged,
          decoration: _inputDecoration(),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({String? hintText, IconData? prefixIcon}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, size: 20, color: const Color(0xFF2D6A4F))
          : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD8E2DC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD8E2DC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2D6A4F), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }
}
