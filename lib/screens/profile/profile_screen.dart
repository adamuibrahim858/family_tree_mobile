import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/features/auth/services/auth_api_service.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/screens/auth/auth_screen.dart';
import 'package:family_tree_mobile/screens/profile/profile_form_screen.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';
import 'package:family_tree_mobile/widgets/profile/profile_avatar.dart';
import 'package:family_tree_mobile/widgets/profile/profile_section_card.dart';

class ProfileScreen extends StatefulWidget {
  final PersonRepository? repository;

  const ProfileScreen({
    super.key,
    this.repository,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final PersonRepository _repository;
  Person? _profile;
  bool _hasToken = false;
  bool _isLoading = true;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();
    _loadLocalProfile();
  }

  /// Loads the profile from local SQLite without blocking on network.
  Future<void> _loadLocalProfile() async {
    setState(() => _isLoading = true);
    try {
      final local = await _repository.getLocalProfile();
      final token = await _repository.getLocalProfileToken();
      if (mounted) {
        setState(() {
          _profile = local;
          _hasToken = token != null && token.trim().isNotEmpty;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _openAuth() async {
    final signedIn = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AuthScreen(personRepository: _repository),
      ),
    );
    if (signedIn == true && mounted) {
      _loadLocalProfile();
    }
  }

  Future<void> _signOut() async {
    final token = await _repository.getLocalProfileToken();
    if (token != null && token.isNotEmpty) {
      try {
        await AuthApiService().logout(token);
      } catch (_) {}
    }
    await _repository.clearAuthToken();
    if (mounted) {
      setState(() => _hasToken = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Signed out of family-app.'),
          backgroundColor: Color(0xFF2D6A4F),
        ),
      );
      if (!AppConfig.enableDemoData) {
        Navigator.of(context).pushNamedAndRemoveUntil('/auth', (_) => false);
      }
    }
  }

  /// Manual profile synchronization from the API.
  Future<void> _handleSync() async {
    if (_profile == null || _isSyncing) return;

    setState(() => _isSyncing = true);

    try {
      final updated = await _repository.syncLocalProfile();
      if (mounted) {
        setState(() {
          if (updated != null) _profile = updated;
          _isSyncing = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile synchronized with server.'),
            backgroundColor: Color(0xFF2D6A4F),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSyncing = false);

        // Friendly offline notice preserving cached data
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.cloud_off_outlined, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unable to connect to the server. Your saved profile is still available offline.',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.grey[850],
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'Retry',
              textColor: const Color(0xFF81C784),
              onPressed: _handleSync,
            ),
          ),
        );
      }
    }
  }

  Future<void> _openEditProfile() async {
    if (_profile == null) return;

    final updated = await Navigator.of(context).push<Person>(
      MaterialPageRoute(
        builder: (_) => ProfileFormScreen(
          initial: _profile,
          repository: _repository,
        ),
      ),
    );

    if (updated != null && mounted) {
      setState(() => _profile = updated);
    }
  }

  Future<void> _openCreateProfile() async {
    final created = await Navigator.of(context).push<Person>(
      MaterialPageRoute(
        builder: (_) => ProfileFormScreen(
          repository: _repository,
          isFirstTimeFlow: true,
        ),
      ),
    );

    if (created != null && mounted) {
      setState(() => _profile = created);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('profile_auth_button'),
            icon: Icon(
              _hasToken ? Icons.logout_rounded : Icons.login_rounded,
              color: const Color(0xFF2D6A4F),
            ),
            tooltip: _hasToken ? 'Sign Out' : 'Sign In to family-app',
            onPressed: _hasToken ? _signOut : _openAuth,
          ),
          if (_profile != null) ...[
            IconButton(
              key: const Key('profile_sync_button'),
              icon: _isSyncing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFF2D6A4F),
                      ),
                    )
                  : const Icon(
                      Icons.refresh_outlined,
                      color: Color(0xFF2D6A4F),
                    ),
              tooltip: 'Sync Profile',
              onPressed: _isSyncing ? null : _handleSync,
            ),
            IconButton(
              key: const Key('profile_edit_button'),
              icon: const Icon(
                Icons.edit_outlined,
                color: Color(0xFF2D6A4F),
              ),
              tooltip: 'Edit Profile',
              onPressed: _openEditProfile,
            ),
          ],
          const SizedBox(width: 8),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 2),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF2D6A4F),
        ),
      );
    }

    if (_profile == null) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _handleSync,
      color: const Color(0xFF2D6A4F),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          _buildProfileHeader(_profile!),
          const SizedBox(height: 20),

          // 1. Personal Info Card
          ProfileSectionCard(
            title: 'Personal Information',
            icon: Icons.person_outline_rounded,
            items: [
              ProfileInfoItem('Title', _profile!.title),
              ProfileInfoItem('First Name', _profile!.firstName),
              ProfileInfoItem('Middle Name', _profile!.middleName),
              ProfileInfoItem('Last Name', _profile!.lastName),
              ProfileInfoItem('Gender', _profile!.gender.toUpperCase()),
              ProfileInfoItem('Date of Birth', _profile!.dateOfBirth),
              ProfileInfoItem('Place of Birth', _profile!.placeOfBirth),
            ],
          ),

          // 2. Location Card
          ProfileSectionCard(
            title: 'Location & Origins',
            icon: Icons.map_outlined,
            items: [
              ProfileInfoItem('Nationality', _profile!.nationality),
              ProfileInfoItem('State of Origin', _profile!.state),
              ProfileInfoItem('LGA', _profile!.lga),
              ProfileInfoItem('Hometown / Village', _profile!.village),
              ProfileInfoItem('Home Address', _profile!.homeAddress),
              ProfileInfoItem('Current Address', _profile!.currentAddress),
            ],
          ),

          // 3. Contact Card
          ProfileSectionCard(
            title: 'Contact Details',
            icon: Icons.contact_phone_outlined,
            items: [
              ProfileInfoItem('Phone', _profile!.phone),
              ProfileInfoItem('Email', _profile!.email),
            ],
          ),

          // 4. Professional Card
          ProfileSectionCard(
            title: 'Professional',
            icon: Icons.work_outline_rounded,
            items: [
              ProfileInfoItem('Occupation', _profile!.occupation),
              ProfileInfoItem('Company', _profile!.company),
            ],
          ),

          // 5. Cultural & Health Card
          ProfileSectionCard(
            title: 'Heritage & Details',
            icon: Icons.diversity_3_outlined,
            items: [
              ProfileInfoItem('Religion', _profile!.religion),
              ProfileInfoItem('Tribe', _profile!.tribe),
              ProfileInfoItem('Marital Status', _capitalize(_profile!.maritalStatus)),
              ProfileInfoItem('Blood Group', _profile!.bloodGroup),
              ProfileInfoItem('Genotype', _profile!.genotype),
              ProfileInfoItem('Status', _capitalize(_profile!.status)),
            ],
          ),

          // 6. Biography Card
          if (_profile!.biography != null && _profile!.biography!.trim().isNotEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEEF2EF), width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.notes_rounded, size: 18, color: Color(0xFF2D6A4F)),
                      SizedBox(width: 8),
                      Text(
                        'Biography',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B4332),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _profile!.biography!,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

          // 7. Family Links Card
          if (_profile!.fatherId != null || _profile!.motherId != null)
            ProfileSectionCard(
              title: 'Family Links',
              icon: Icons.family_restroom_outlined,
              items: [
                ProfileInfoItem('Father ID', _profile!.fatherId?.toString()),
                ProfileInfoItem('Mother ID', _profile!.motherId?.toString()),
              ],
            ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(Person person) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFEEF2EF),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ProfileAvatar(
            imageUrl: person.passport,
            initials: person.initials,
            radius: 46,
          ),
          const SizedBox(height: 14),
          Text(
            person.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF141C17),
              letterSpacing: -0.3,
            ),
          ),
          if (person.occupation != null && person.occupation!.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              person.occupation!,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7570),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: [
              _buildChip(person.status, isStatus: true),
              _buildChip(person.gender),
              _buildChip(person.maritalStatus),
              if (person.state != null && person.state!.isNotEmpty)
                _buildChip('${person.state} State'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, {bool isStatus = false}) {
    final isAlive = label.toLowerCase() == 'alive';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isStatus
            ? (isAlive ? const Color(0xFFEDF7F2) : const Color(0xFFFEE2E2))
            : const Color(0xFFF3F5F4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isStatus
              ? (isAlive ? const Color(0xFFB7E4C7) : const Color(0xFFFECACA))
              : const Color(0xFFE5E7EB),
        ),
      ),
      child: Text(
        _capitalize(label),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isStatus
              ? (isAlive ? const Color(0xFF2D6A4F) : const Color(0xFFDC2626))
              : const Color(0xFF4B5563),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFEDF7F2),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFB7E4C7)),
              ),
              child: const Icon(
                Icons.person_add_alt_1_rounded,
                size: 38,
                color: Color(0xFF2D6A4F),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No Profile Configured',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF141C17),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Set up your personal family profile to connect with the Salman Family tree and explore your heritage.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7570),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _openCreateProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D6A4F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                ),
                icon: const Icon(Icons.add_rounded, size: 20),
                label: const Text(
                  'Set Up Profile',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}
