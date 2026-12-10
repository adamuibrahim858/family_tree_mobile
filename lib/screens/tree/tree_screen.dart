import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';
import 'package:family_tree_mobile/widgets/profile/profile_avatar.dart';
import 'package:family_tree_mobile/widgets/tree/family_tree_canvas.dart';

class TreeScreen extends StatefulWidget {
  final PersonRepository? repository;

  const TreeScreen({super.key, this.repository});

  @override
  State<TreeScreen> createState() => _TreeScreenState();
}

class _TreeScreenState extends State<TreeScreen> {
  late final PersonRepository _repository;
  List<Person> _persons = [];
  int? _currentProfileId;
  int? _selectedPersonId;
  bool _isLoading = true;
  bool _showGraphView = true;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();
    _loadTree();
  }

  Future<void> _loadTree() async {
    setState(() => _isLoading = true);
    try {
      final members = await _repository.getCachedPersons();
      final profile = await _repository.getLocalProfile();
      if (mounted) {
        setState(() {
          _persons = members;
          _currentProfileId = profile?.id;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Map<int, List<Person>> _groupByGeneration(List<Person> members) {
    final byId = {for (final p in members) p.id: p};
    final cache = <int, int>{};

    int generationOf(Person p, Set<int> visited) {
      if (cache.containsKey(p.id)) return cache[p.id]!;
      if (visited.contains(p.id)) return 1;
      visited.add(p.id);

      int gen = 1;
      final father = p.fatherId != null ? byId[p.fatherId] : null;
      final mother = p.motherId != null ? byId[p.motherId] : null;

      if (father != null) {
        gen = generationOf(father, visited) + 1;
      } else if (mother != null) {
        gen = generationOf(mother, visited) + 1;
      }

      cache[p.id] = gen;
      return gen;
    }

    final grouped = <int, List<Person>>{};
    for (final p in members) {
      final gen = generationOf(p, {});
      grouped.putIfAbsent(gen, () => []).add(p);
    }
    return Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }

  String _generationLabel(int gen) {
    switch (gen) {
      case 1:
        return 'Generation 1 • Founders & Elders';
      case 2:
        return 'Generation 2 • Children & Spouses';
      case 3:
        return 'Generation 3 • Grandchildren';
      case 4:
        return 'Generation 4 • Great-Grandchildren';
      default:
        return 'Generation $gen';
    }
  }

  void _showMemberSheet(Person person) {
    setState(() => _selectedPersonId = person.id);
    final byId = {for (final p in _persons) p.id: p};
    final father = person.fatherId != null ? byId[person.fatherId] : null;
    final mother = person.motherId != null ? byId[person.motherId] : null;
    final children = _persons
        .where((p) => p.fatherId == person.id || p.motherId == person.id)
        .toList();
    final siblings = _persons.where((p) {
      if (p.id == person.id) return false;
      final sameFather = person.fatherId != null && p.fatherId == person.fatherId;
      final sameMother = person.motherId != null && p.motherId == person.motherId;
      return sameFather || sameMother;
    }).toList();

    final spouseIds = <int>{};
    for (final child in children) {
      if (child.fatherId != null && child.fatherId != person.id) {
        spouseIds.add(child.fatherId!);
      }
      if (child.motherId != null && child.motherId != person.id) {
        spouseIds.add(child.motherId!);
      }
    }
    final spouses = spouseIds.map((id) => byId[id]).whereType<Person>().toList();

    final relations = FamilyTreeCanvas.computeRelationships(
      _persons,
      _currentProfileId,
    );
    final relationToYou = relations[person.id];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  ProfileAvatar(
                    imageUrl: person.passport,
                    initials: person.initials,
                    radius: 30,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          person.fullName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B4332),
                          ),
                        ),
                        if (person.occupation != null)
                          Text(
                            person.occupation!,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                        if (relationToYou != null) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2D6A4F),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              relationToYou == 'You'
                                  ? 'Active Profile (You)'
                                  : 'Relation to you: $relationToYou',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (person.biography != null && person.biography!.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  person.biography!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                    height: 1.45,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (father != null || mother != null) ...[
                _relationSection(ctx, 'Parents', [
                  if (father != null)
                    _RelativeEntry('Father: ${father.shortName}', father),
                  if (mother != null)
                    _RelativeEntry('Mother: ${mother.shortName}', mother),
                ]),
              ],
              if (spouses.isNotEmpty)
                _relationSection(
                  ctx,
                  'Spouse / Co-parent',
                  spouses.map((s) => _RelativeEntry(s.shortName, s)).toList(),
                ),
              if (siblings.isNotEmpty)
                _relationSection(
                  ctx,
                  'Siblings',
                  siblings.map((s) => _RelativeEntry(s.shortName, s)).toList(),
                ),
              if (children.isNotEmpty)
                _relationSection(
                  ctx,
                  'Children',
                  children.map((c) => _RelativeEntry(c.shortName, c)).toList(),
                ),
              if (person.state != null)
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Color(0xFF2D6A4F),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${person.state}, ${person.nationality ?? 'Nigeria'}',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _relationSection(
    BuildContext sheetContext,
    String title,
    List<_RelativeEntry> entries,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D6A4F),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: entries
                .map(
                  (entry) => InkWell(
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      _showMemberSheet(entry.person);
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF7F2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFD8EBE0)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            entry.label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1B4332),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.north_east_rounded,
                            size: 13,
                            color: Color(0xFF2D6A4F),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final generations = _groupByGeneration(_persons);
    final byId = {for (final p in _persons) p.id: p};

    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Family Tree',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('tree_merge_button'),
            tooltip: 'Merge & Relate',
            icon: const Icon(
              Icons.compare_arrows_rounded,
              color: Color(0xFF2D6A4F),
            ),
            onPressed: () => Navigator.pushNamed(context, '/merge'),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                backgroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const Color(0xFF2D6A4F);
                  }
                  return Colors.white;
                }),
                foregroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return const Color(0xFF1B4332);
                }),
              ),
              segments: const [
                ButtonSegment<bool>(
                  value: true,
                  icon: Icon(Icons.account_tree_rounded, size: 16),
                  label: Text('Tree', style: TextStyle(fontSize: 12)),
                ),
                ButtonSegment<bool>(
                  value: false,
                  icon: Icon(Icons.view_list_rounded, size: 16),
                  label: Text('List', style: TextStyle(fontSize: 12)),
                ),
              ],
              selected: {_showGraphView},
              onSelectionChanged: (selection) {
                setState(() => _showGraphView = selection.first);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 1),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF2D6A4F)),
            )
          : Column(
              children: [
                // Legend / summary banner
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF7F2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD2E8DA)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.account_tree_rounded,
                        size: 18,
                        color: Color(0xFF2D6A4F),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${_persons.length} members • ${generations.length} generations • ${_showGraphView ? 'Pinch or drag to explore' : 'Grouped by generation'}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1B4332),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: _showGraphView
                      ? FamilyTreeCanvas(
                          persons: _persons,
                          currentProfileId: _currentProfileId,
                          selectedPersonId: _selectedPersonId,
                          onPersonTap: _showMemberSheet,
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                          children: generations.entries.map((entry) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  child: Text(
                                    _generationLabel(entry.key),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2D6A4F),
                                    ),
                                  ),
                                ),
                                ...entry.value.map((person) {
                                  final parentNames = <String>[
                                    if (person.fatherId != null &&
                                        byId[person.fatherId] != null)
                                      byId[person.fatherId]!.shortName,
                                    if (person.motherId != null &&
                                        byId[person.motherId] != null)
                                      byId[person.motherId]!.shortName,
                                  ];

                                  return Card(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    elevation: 0,
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      side: const BorderSide(
                                        color: Color(0xFFEBF0EC),
                                      ),
                                    ),
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      onTap: () => _showMemberSheet(person),
                                      leading: ProfileAvatar(
                                        imageUrl: person.passport,
                                        initials: person.initials,
                                        radius: 24,
                                      ),
                                      title: Text(
                                        person.fullName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1B4332),
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (person.occupation != null)
                                            Text(
                                              person.occupation!,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                          if (parentNames.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 3,
                                              ),
                                              child: Text(
                                                'Parents: ${parentNames.join(' & ')}',
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  color: Color(0xFF2D6A4F),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      trailing: const Icon(
                                        Icons.chevron_right_rounded,
                                        color: Color(0xFF2D6A4F),
                                      ),
                                    ),
                                  );
                                }),
                                const SizedBox(height: 8),
                              ],
                            );
                          }).toList(),
                        ),
                ),
              ],
            ),
    );
  }
}

class _RelativeEntry {
  final String label;
  final Person person;

  const _RelativeEntry(this.label, this.person);
}
