import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/screens/profile/profile_form_screen.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';
import 'package:family_tree_mobile/widgets/profile/profile_avatar.dart';

class PersonsScreen extends StatefulWidget {
  final PersonRepository? repository;

  const PersonsScreen({
    super.key,
    this.repository,
  });

  @override
  State<PersonsScreen> createState() => _PersonsScreenState();
}

class _PersonsScreenState extends State<PersonsScreen> {
  late final PersonRepository _repository;
  List<Person> _persons = [];
  List<Person> _filteredPersons = [];
  bool _isLoading = true;
  bool _isSyncing = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();
    _loadPersonsFromDatabase();
    _searchController.addListener(_filterPersons);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPersonsFromDatabase() async {
    setState(() => _isLoading = true);
    try {
      final cached = await _repository.getCachedPersons();
      if (mounted) {
        setState(() {
          _persons = cached;
          _filteredPersons = cached;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _filterPersons() {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      setState(() => _filteredPersons = _persons);
    } else {
      setState(() {
        _filteredPersons = _persons.where((p) {
          final fullName = p.fullName.toLowerCase();
          final phone = p.phone?.toLowerCase() ?? '';
          final email = p.email?.toLowerCase() ?? '';
          final state = p.state?.toLowerCase() ?? '';
          return fullName.contains(query) ||
              phone.contains(query) ||
              email.contains(query) ||
              state.contains(query);
        }).toList();
      });
    }
  }

  Future<void> _handleSync() async {
    if (_isSyncing) return;

    setState(() => _isSyncing = true);

    try {
      await _repository.syncPersons();
      final updated = await _repository.getCachedPersons();
      if (mounted) {
        setState(() {
          _persons = updated;
          _isSyncing = false;
        });
        _filterPersons();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Family members synchronized successfully.'),
            backgroundColor: Color(0xFF2D6A4F),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSyncing = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.cloud_off_outlined, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unable to sync members. Showing offline cached records.',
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

  Future<void> _openCreatePerson() async {
    final created = await Navigator.of(context).push<Person>(
      MaterialPageRoute(
        builder: (_) => ProfileFormScreen(
          repository: _repository,
          isFirstTimeFlow: false,
        ),
      ),
    );

    if (created != null && mounted) {
      _loadPersonsFromDatabase();
    }
  }

  void _showPersonDetailsModal(Person person) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8E2DC),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ProfileAvatar(
                    imageUrl: person.passport,
                    initials: person.initials,
                    radius: 40,
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    person.fullName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF141C17),
                    ),
                  ),
                ),
                if (person.occupation != null && person.occupation!.isNotEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        person.occupation!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7570),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                const Divider(color: Color(0xFFEEF2EF)),
                _buildModalDetailRow('Gender', person.gender.toUpperCase()),
                if (person.dateOfBirth != null)
                  _buildModalDetailRow('Date of Birth', person.dateOfBirth!),
                if (person.state != null)
                  _buildModalDetailRow('State of Origin', person.state!),
                if (person.lga != null)
                  _buildModalDetailRow('LGA', person.lga!),
                if (person.phone != null)
                  _buildModalDetailRow('Phone', person.phone!),
                if (person.email != null)
                  _buildModalDetailRow('Email', person.email!),
                if (person.maritalStatus.isNotEmpty)
                  _buildModalDetailRow('Marital Status', person.maritalStatus),
                if (person.status.isNotEmpty)
                  _buildModalDetailRow('Status', person.status),
                if (person.biography != null && person.biography!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Biography',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B4332),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    person.biography!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF374151),
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildModalDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF6B7570),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF141C17),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Family Members',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('persons_merge_button'),
            icon: const Icon(
              Icons.compare_arrows_rounded,
              color: Color(0xFF2D6A4F),
            ),
            tooltip: 'Find Relationship',
            onPressed: () => Navigator.pushNamed(context, '/merge'),
          ),
          IconButton(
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
            tooltip: 'Sync Members',
            onPressed: _isSyncing ? null : _handleSync,
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreatePerson,
        backgroundColor: const Color(0xFF2D6A4F),
        foregroundColor: Colors.white,
        tooltip: 'Add Family Member',
        child: const Icon(Icons.person_add_outlined),
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: Column(
          children: [
            // Search field
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search by name, phone, email, state...',
                  hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                  prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF2D6A4F)),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () => _searchController.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFEEF2EF)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFEEF2EF)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFF2D6A4F), width: 1.5),
                  ),
                ),
              ),
            ),

            // List
            Expanded(
              child: _buildList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF2D6A4F)),
      );
    }

    if (_filteredPersons.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.people_outline_rounded,
                size: 56,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                _searchController.text.isNotEmpty
                    ? 'No matching members found'
                    : 'No family members saved yet',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF141C17),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _searchController.text.isNotEmpty
                    ? 'Try a different search query'
                    : 'Tap refresh above to sync with the server, or add a new family member.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7570),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _handleSync,
      color: const Color(0xFF2D6A4F),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        itemCount: _filteredPersons.length,
        itemBuilder: (context, index) {
          final person = _filteredPersons[index];
          return _buildPersonCard(person);
        },
      ),
    );
  }

  Widget _buildPersonCard(Person person) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEEF2EF),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: ProfileAvatar(
            imageUrl: person.passport,
            initials: person.initials,
            radius: 24,
          ),
          title: Text(
            person.fullName,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF141C17),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (person.occupation != null && person.occupation!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  person.occupation!,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF6B7570)),
                ),
              ],
              const SizedBox(height: 4),
              Row(
                children: [
                  if (person.state != null && person.state!.isNotEmpty) ...[
                    const Icon(Icons.location_on_outlined, size: 13, color: Color(0xFF2D6A4F)),
                    const SizedBox(width: 3),
                    Text(
                      person.state!,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF2D6A4F)),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    person.gender.toUpperCase(),
                    style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF), fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
          trailing: const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFF9CA3AF),
            size: 20,
          ),
          onTap: () => _showPersonDetailsModal(person),
        ),
      ),
    );
  }
}
