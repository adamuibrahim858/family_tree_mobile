import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/family_relationship_resolver.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';
import 'package:family_tree_mobile/widgets/profile/profile_avatar.dart';

class RelationshipMergeScreen extends StatefulWidget {
  final PersonRepository? repository;
  final Person? initialPersonA;
  final Person? initialPersonB;

  const RelationshipMergeScreen({
    super.key,
    this.repository,
    this.initialPersonA,
    this.initialPersonB,
  });

  @override
  State<RelationshipMergeScreen> createState() =>
      _RelationshipMergeScreenState();
}

class _RelationshipMergeScreenState extends State<RelationshipMergeScreen> {
  static const _bgColor = Color(0xFFFAFCFA);
  static const _primaryGreen = Color(0xFF2D6A4F);
  static const _darkGreen = Color(0xFF1B4332);
  static const _softGreen = Color(0xFFEDF7F2);
  static const _borderColor = Color(0xFFEBF0EC);
  static const _marriageAccent = Color(0xFFB45309);
  static const _marriageSoft = Color(0xFFFEF3C7);

  late final PersonRepository _repository;
  final TextEditingController _controllerA = TextEditingController();
  final TextEditingController _controllerB = TextEditingController();

  List<Person> _persons = const [];
  Person? _localProfile;
  Person? _personA;
  Person? _personB;
  String? _errorA;
  String? _errorB;
  bool _isLoading = true;
  bool _isResolvingA = false;
  bool _isResolvingB = false;
  RelationshipResult? _remoteFallbackResult;
  String? _remoteQueryKey;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();
    if (widget.initialPersonA != null) {
      _personA = widget.initialPersonA;
      _controllerA.text = widget.initialPersonA!.fullName;
    }
    if (widget.initialPersonB != null) {
      _personB = widget.initialPersonB;
      _controllerB.text = widget.initialPersonB!.fullName;
    }
    _loadData();
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final persons = await _repository.getCachedPersons();
      final localProfile = await _repository.getLocalProfile();
      if (!mounted) return;
      setState(() {
        _persons = persons;
        _localProfile = localProfile;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  void _selectPerson(Person person, {required bool isPersonA}) {
    setState(() {
      if (isPersonA) {
        _personA = person;
        _controllerA.text = person.fullName;
        _errorA = null;
      } else {
        _personB = person;
        _controllerB.text = person.fullName;
        _errorB = null;
      }
      _remoteFallbackResult = null;
      _remoteQueryKey = null;
    });
    _tryRemoteRelationshipFallbackIfNeeded();
  }

  void _clearPerson({required bool isPersonA}) {
    setState(() {
      if (isPersonA) {
        _personA = null;
        _controllerA.clear();
        _errorA = null;
      } else {
        _personB = null;
        _controllerB.clear();
        _errorB = null;
      }
      _remoteFallbackResult = null;
      _remoteQueryKey = null;
    });
  }

  void _swapIdentities() {
    setState(() {
      final tmpPerson = _personA;
      _personA = _personB;
      _personB = tmpPerson;

      final tmpText = _controllerA.text;
      _controllerA.text = _controllerB.text;
      _controllerB.text = tmpText;

      final tmpError = _errorA;
      _errorA = _errorB;
      _errorB = tmpError;

      _remoteFallbackResult = null;
      _remoteQueryKey = null;
    });
    _tryRemoteRelationshipFallbackIfNeeded();
  }

  Future<void> _tryRemoteRelationshipFallbackIfNeeded() async {
    final a = _personA;
    final b = _personB;
    if (a == null || b == null) return;

    final local = FamilyRelationshipResolver.resolve(_persons, a, b);
    if (local.isConnected) return;

    final key = '${a.id}:${b.id}';
    if (_remoteQueryKey == key) return;
    _remoteQueryKey = key;

    try {
      final remote = await _repository.fetchRemoteRelationship(a.id, b.id);
      if (!mounted || _remoteQueryKey != key || remote == null) return;
      if (remote['connected'] != true) return;

      final byId = {for (final p in _persons) p.id: p, a.id: a, b.id: b};
      final rawPath = remote['path'] is List ? remote['path'] as List : const [];
      final steps = <RelationshipStep>[];
      for (final item in rawPath) {
        if (item is! Map) continue;
        final fromId = (item['from_id'] as num?)?.toInt();
        final toId = (item['to_id'] as num?)?.toInt();
        final fromPerson = fromId != null ? byId[fromId] : null;
        final toPerson = toId != null ? byId[toId] : null;
        if (fromPerson != null && toPerson != null) {
          steps.add(
            RelationshipStep(
              fromPerson: fromPerson,
              toPerson: toPerson,
              edgeLabel: (item['edge'] ?? 'Link').toString(),
              isMarriageEdge: item['is_marriage'] == true,
            ),
          );
        }
      }

      if (steps.isEmpty) return;

      final hasMarriage = steps.any((s) => s.isMarriageEdge);
      final label = hasMarriage
          ? (steps.length == 1
                ? (a.gender == 'male' ? 'Husband' : 'Wife')
                : 'Family by Marriage (${steps.length} steps)')
          : 'Connected (${steps.length} steps)';
      final reverseLabel = hasMarriage
          ? (steps.length == 1
                ? (b.gender == 'male' ? 'Husband' : 'Wife')
                : 'Family by Marriage (${steps.length} steps)')
          : 'Connected (${steps.length} steps)';

      setState(() {
        _remoteFallbackResult = RelationshipResult(
          personA: a,
          personB: b,
          isConnected: true,
          isBloodRelation: !hasMarriage,
          aToBLabel: label,
          bToALabel: reverseLabel,
          summary: (remote['summary'] ??
                  '${a.shortName} and ${b.shortName} are connected via the family server.')
              .toString(),
          path: steps,
        );
      });
    } catch (_) {
      // Offline / unauthenticated fallback keeps local resolution.
    }
  }

  bool _isExactIdentityMatch(Person candidate, String query) {
    final trimmed = query.trim();
    final cleanId = trimmed.startsWith('#')
        ? trimmed.substring(1).trim()
        : trimmed;
    final parsedId = int.tryParse(cleanId);
    if (parsedId != null && candidate.id == parsedId) return true;
    if (PersonRepository.isEmailMatch(candidate.email, trimmed) ||
        PersonRepository.isPhoneMatch(candidate.phone, trimmed)) {
      return true;
    }
    final lower = trimmed.toLowerCase();
    return candidate.fullName.toLowerCase() == lower ||
        candidate.shortName.toLowerCase() == lower;
  }

  Future<void> _resolveEnteredIdentity({required bool isPersonA}) async {
    final controller = isPersonA ? _controllerA : _controllerB;
    final query = controller.text.trim();

    if (query.isEmpty) {
      setState(() {
        if (isPersonA) {
          _errorA = 'Enter a name, phone, email, or #ID.';
        } else {
          _errorB = 'Enter a name, phone, email, or #ID.';
        }
      });
      return;
    }

    setState(() {
      if (isPersonA) {
        _isResolvingA = true;
        _errorA = null;
      } else {
        _isResolvingB = true;
        _errorB = null;
      }
    });

    var matches = FamilyRelationshipResolver.searchMatches(_persons, query);

    if (matches.isEmpty) {
      try {
        await _repository.syncPersons(search: query);
        final refreshed = await _repository.getCachedPersons();
        if (mounted) {
          setState(() => _persons = refreshed);
        }
        matches = FamilyRelationshipResolver.searchMatches(refreshed, query);
      } catch (_) {
        // Offline / prototype mode: stay on local cache gracefully.
      }
    }

    if (!mounted) return;
    setState(() {
      if (isPersonA) {
        _isResolvingA = false;
      } else {
        _isResolvingB = false;
      }
    });

    if (matches.isEmpty) {
      setState(() {
        final msg = 'No family member matched "$query".';
        if (isPersonA) {
          _errorA = msg;
        } else {
          _errorB = msg;
        }
      });
      return;
    }

    if (matches.length == 1 || _isExactIdentityMatch(matches.first, query)) {
      _selectPerson(matches.first, isPersonA: isPersonA);
      return;
    }

    await _showMemberPickerSheet(isPersonA: isPersonA, initialQuery: query);
  }

  List<Person> _inlineSuggestions(String rawText, Person? selected) {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) return const [];
    if (selected != null &&
        selected.fullName.toLowerCase() == trimmed.toLowerCase()) {
      return const [];
    }
    return FamilyRelationshipResolver.searchMatches(_persons, trimmed)
        .take(3)
        .toList();
  }

  Future<void> _showMemberPickerSheet({
    required bool isPersonA,
    String initialQuery = '',
  }) async {
    final selected = await showModalBottomSheet<Person>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _MemberPickerSheet(
        title: isPersonA ? 'Select Identity A' : 'Select Identity B',
        persons: _persons,
        selectedId: isPersonA ? _personA?.id : _personB?.id,
        initialQuery: initialQuery,
        subtitleBuilder: _memberSubtitle,
      ),
    );

    if (selected != null && mounted) {
      _selectPerson(selected, isPersonA: isPersonA);
    }
  }

  String _memberSubtitle(Person person) {
    final parts = <String>['#${person.id}', person.gender];
    if (person.phone != null && person.phone!.trim().isNotEmpty) {
      parts.add(person.phone!.trim());
    } else if (person.occupation != null &&
        person.occupation!.trim().isNotEmpty) {
      parts.add(person.occupation!.trim());
    }
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    RelationshipResult? result;
    if (_personA != null && _personB != null) {
      final localResult =
          FamilyRelationshipResolver.resolve(_persons, _personA!, _personB!);
      result = localResult.isConnected
          ? localResult
          : (_remoteFallbackResult ?? localResult);
    }

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text(
          'Merge & Relate',
          style: TextStyle(
            color: _darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (_personA != null || _personB != null)
            IconButton(
              tooltip: 'Reset selection',
              icon: const Icon(Icons.refresh_rounded, color: _primaryGreen),
              onPressed: () {
                setState(() {
                  _personA = null;
                  _personB = null;
                  _controllerA.clear();
                  _controllerB.clear();
                  _errorA = null;
                  _errorB = null;
                });
              },
            ),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 1),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: _primaryGreen),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeaderBanner(),
                  const SizedBox(height: 14),
                  _buildIdentityCard(
                    isPersonA: true,
                    badgeLabel: 'Identity A',
                    selected: _personA,
                    controller: _controllerA,
                    errorText: _errorA,
                    isResolving: _isResolvingA,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: OutlinedButton.icon(
                        key: const Key('swap_identities_button'),
                        onPressed: (_personA != null || _personB != null)
                            ? _swapIdentities
                            : null,
                        icon: const Icon(Icons.swap_vert_rounded, size: 18),
                        label: const Text('Swap A ↔ B'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _primaryGreen,
                          side: const BorderSide(color: _borderColor),
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ),
                  _buildIdentityCard(
                    isPersonA: false,
                    badgeLabel: 'Identity B',
                    selected: _personB,
                    controller: _controllerB,
                    errorText: _errorB,
                    isResolving: _isResolvingB,
                  ),
                  const SizedBox(height: 20),
                  if (result != null) ...[
                    _buildResultSummaryCard(result),
                    if (result.commonAncestors.isNotEmpty &&
                        !result.isSamePerson) ...[
                      const SizedBox(height: 14),
                      _buildCommonAncestorsCard(result.commonAncestors),
                    ],
                    if (result.path.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _buildLineagePathCard(result),
                    ],
                  ] else
                    _buildEmptyStateCard(),
                ],
              ),
            ),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _softGreen,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.compare_arrows_rounded,
              color: _primaryGreen,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Relationship & Lineage Finder',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: _darkGreen,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Enter a name, phone, email, or #ID — or pick two family members to see how they connect.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF52796F),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentityCard({
    required bool isPersonA,
    required String badgeLabel,
    required Person? selected,
    required TextEditingController controller,
    required String? errorText,
    required bool isResolving,
  }) {
    final suggestions = _inlineSuggestions(controller.text, selected);
    final inputKey = Key(isPersonA ? 'identity_a_input' : 'identity_b_input');
    final findKey = Key(
      isPersonA ? 'find_identity_a_button' : 'find_identity_b_button',
    );
    final pickKey = Key(
      isPersonA ? 'pick_identity_a_button' : 'pick_identity_b_button',
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: selected != null
              ? _primaryGreen.withValues(alpha: 0.4)
              : _borderColor,
          width: selected != null ? 1.4 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isPersonA ? _softGreen : const Color(0xFFE6F4F1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
              ),
              const Spacer(),
              if (isPersonA &&
                  _localProfile != null &&
                  _personA?.id != _localProfile!.id)
                TextButton.icon(
                  key: const Key('use_my_profile_a_button'),
                  onPressed: () =>
                      _selectPerson(_localProfile!, isPersonA: true),
                  icon: const Icon(Icons.person_pin_rounded, size: 16),
                  label: const Text('My Profile'),
                  style: TextButton.styleFrom(
                    foregroundColor: _primaryGreen,
                    visualDensity: VisualDensity.compact,
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              TextButton.icon(
                key: pickKey,
                onPressed: () => _showMemberPickerSheet(isPersonA: isPersonA),
                icon: const Icon(Icons.people_alt_outlined, size: 16),
                label: const Text('Pick'),
                style: TextButton.styleFrom(
                  foregroundColor: _darkGreen,
                  visualDensity: VisualDensity.compact,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: inputKey,
                  controller: controller,
                  textInputAction: TextInputAction.search,
                  onChanged: (_) {
                    setState(() {
                      if (isPersonA) {
                        _errorA = null;
                      } else {
                        _errorB = null;
                      }
                    });
                  },
                  onSubmitted: (_) =>
                      _resolveEnteredIdentity(isPersonA: isPersonA),
                  decoration: InputDecoration(
                    hintText: 'Name, phone, email, or #ID',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade500,
                    ),
                    filled: true,
                    fillColor: _bgColor,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: _borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: _borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: _primaryGreen),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                key: findKey,
                onPressed: isResolving
                    ? null
                    : () => _resolveEnteredIdentity(isPersonA: isPersonA),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isResolving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Find',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
              ),
            ],
          ),
          if (errorText != null) ...[
            const SizedBox(height: 8),
            Text(
              errorText,
              style: const TextStyle(
                color: Color(0xFFB91C1C),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (suggestions.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: suggestions
                  .map(
                    (candidate) => ActionChip(
                      avatar: CircleAvatar(
                        backgroundColor: _softGreen,
                        child: Text(
                          candidate.initials,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      label: Text(
                        '${candidate.fullName} (#${candidate.id})',
                        style: const TextStyle(fontSize: 12),
                      ),
                      backgroundColor: _bgColor,
                      side: const BorderSide(color: _borderColor),
                      onPressed: () =>
                          _selectPerson(candidate, isPersonA: isPersonA),
                    ),
                  )
                  .toList(),
            ),
          ],
          if (selected != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _bgColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _borderColor),
              ),
              child: Row(
                children: [
                  ProfileAvatar(
                    imageUrl: selected.passport,
                    initials: selected.initials,
                    radius: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selected.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: _darkGreen,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _memberSubtitle(selected),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Clear selection',
                    icon: const Icon(Icons.close_rounded, size: 18),
                    color: Colors.grey.shade600,
                    onPressed: () => _clearPerson(isPersonA: isPersonA),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResultSummaryCard(RelationshipResult result) {
    final Color badgeBg;
    final Color badgeFg;
    final String badgeText;

    if (result.isSamePerson) {
      badgeBg = _softGreen;
      badgeFg = _darkGreen;
      badgeText = 'Same Identity';
    } else if (!result.isConnected) {
      badgeBg = const Color(0xFFF3F4F6);
      badgeFg = const Color(0xFF4B5563);
      badgeText = 'Not Connected';
    } else if (result.isBloodRelation) {
      badgeBg = _softGreen;
      badgeFg = _primaryGreen;
      badgeText = 'Blood Relation';
    } else {
      badgeBg = _marriageSoft;
      badgeFg = _marriageAccent;
      badgeText = 'Related by Marriage';
    }

    return Container(
      key: const Key('relationship_result_card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: badgeFg,
                  ),
                ),
              ),
              const Spacer(),
              if (result.isConnected && !result.isSamePerson)
                Text(
                  '${result.path.length} ${result.path.length == 1 ? 'step' : 'steps'}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            result.summary,
            key: const Key('relationship_summary_text'),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
              height: 1.35,
            ),
          ),
          if (result.isConnected) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _buildDirectionBox(
                    key: const Key('a_to_b_relation_box'),
                    subject: result.personA.shortName,
                    label: result.aToBLabel,
                    target: result.personB.shortName,
                    isMarriage: !result.isBloodRelation && !result.isSamePerson,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDirectionBox(
                    key: const Key('b_to_a_relation_box'),
                    subject: result.personB.shortName,
                    label: result.bToALabel,
                    target: result.personA.shortName,
                    isMarriage: !result.isBloodRelation && !result.isSamePerson,
                  ),
                ),
              ],
            ),
            if (result.generationDifference != null) ...[
              const SizedBox(height: 12),
              _buildGenerationBadge(result),
            ],
          ] else ...[
            const SizedBox(height: 10),
            Text(
              'No parent, child, or shared-child marriage link currently joins these two members in the family tree.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDirectionBox({
    required Key key,
    required String subject,
    required String label,
    required String target,
    required bool isMarriage,
  }) {
    return Container(
      key: key,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMarriage ? _marriageSoft.withValues(alpha: 0.45) : _softGreen,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isMarriage
              ? _marriageAccent.withValues(alpha: 0.25)
              : _primaryGreen.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subject,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isMarriage ? _marriageAccent : _darkGreen,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'of $target',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenerationBadge(RelationshipResult result) {
    final diff = result.generationDifference!.abs();
    final String text;
    if (diff == 0) {
      text = 'Same generation';
    } else if (diff == 1) {
      text = '1 generation apart';
    } else {
      text = '$diff generations apart';
    }

    return Row(
      children: [
        const Icon(Icons.layers_outlined, size: 16, color: _primaryGreen),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF52796F),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommonAncestorsCard(List<Person> ancestors) {
    return Container(
      key: const Key('common_ancestors_card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.account_tree_outlined, size: 18, color: _primaryGreen),
              SizedBox(width: 8),
              Text(
                'Common Ancestors',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _darkGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ancestors
                .map(
                  (ancestor) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _softGreen,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ProfileAvatar(
                          imageUrl: ancestor.passport,
                          initials: ancestor.initials,
                          radius: 13,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          ancestor.fullName,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _darkGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLineagePathCard(RelationshipResult result) {
    return Container(
      key: const Key('lineage_path_card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.route_rounded, size: 18, color: _primaryGreen),
              SizedBox(width: 8),
              Text(
                'Lineage Connection Path',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _darkGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPathNode(result.personA, tag: 'Identity A'),
          for (var i = 0; i < result.path.length; i++) ...[
            _buildPathConnector(result.path[i]),
            _buildPathNode(
              result.path[i].toPerson,
              tag: i == result.path.length - 1 ? 'Identity B' : null,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPathNode(Person person, {String? tag}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: tag != null ? _softGreen.withValues(alpha: 0.65) : _bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: tag != null
              ? _primaryGreen.withValues(alpha: 0.35)
              : _borderColor,
        ),
      ),
      child: Row(
        children: [
          ProfileAvatar(
            imageUrl: person.passport,
            initials: person.initials,
            radius: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.fullName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: _darkGreen,
                  ),
                ),
                Text(
                  '#${person.id} · ${person.gender}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          if (tag != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: _primaryGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                tag,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPathConnector(RelationshipStep step) {
    final isMarriage = step.isMarriageEdge;
    final lineColor = isMarriage ? _marriageAccent : _primaryGreen;
    final pillBg = isMarriage ? _marriageSoft : _softGreen;

    return Padding(
      padding: const EdgeInsets.only(left: 24, top: 4, bottom: 4),
      child: Row(
        children: [
          Column(
            children: [
              Container(width: 2, height: 8, color: lineColor),
              Icon(Icons.arrow_downward_rounded, size: 16, color: lineColor),
            ],
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: pillBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              step.edgeLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: lineColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStateCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: _softGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.hub_outlined,
              color: _primaryGreen,
              size: 28,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Select or Enter Two Identities',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose Identity A and Identity B above to reveal their exact relationship, common ancestors, and step-by-step lineage chain.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberPickerSheet extends StatefulWidget {
  final String title;
  final List<Person> persons;
  final int? selectedId;
  final String initialQuery;
  final String Function(Person) subtitleBuilder;

  const _MemberPickerSheet({
    required this.title,
    required this.persons,
    required this.selectedId,
    required this.initialQuery,
    required this.subtitleBuilder,
  });

  @override
  State<_MemberPickerSheet> createState() => _MemberPickerSheetState();
}

class _MemberPickerSheetState extends State<_MemberPickerSheet> {
  static const _bgColor = Color(0xFFFAFCFA);
  static const _primaryGreen = Color(0xFF2D6A4F);
  static const _darkGreen = Color(0xFF1B4332);
  static const _borderColor = Color(0xFFEBF0EC);

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = FamilyRelationshipResolver.searchMatches(
      widget.persons,
      _searchController.text,
    );

    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _darkGreen,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('member_picker_search_input'),
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search by name, phone, email, or #ID',
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: _primaryGreen,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: _bgColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: _borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: _borderColor),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Text(
                          'No matching members found.',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      )
                    : ListView.separated(
                        controller: scrollController,
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final member = filtered[index];
                          final isCurrent = widget.selectedId == member.id;
                          return ListTile(
                            key: Key('picker_member_${member.id}'),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 4,
                            ),
                            leading: ProfileAvatar(
                              imageUrl: member.passport,
                              initials: member.initials,
                              radius: 22,
                            ),
                            title: Text(
                              member.fullName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: _darkGreen,
                              ),
                            ),
                            subtitle: Text(
                              widget.subtitleBuilder(member),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            trailing: isCurrent
                                ? const Icon(
                                    Icons.check_circle_rounded,
                                    color: _primaryGreen,
                                  )
                                : const Icon(
                                    Icons.chevron_right_rounded,
                                    color: Colors.grey,
                                  ),
                            onTap: () => Navigator.pop(context, member),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
