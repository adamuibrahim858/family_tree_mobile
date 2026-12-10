import 'dart:collection';

import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';

class RelationshipStep {
  final Person fromPerson;
  final Person toPerson;
  final String edgeLabel;
  final bool isMarriageEdge;

  const RelationshipStep({
    required this.fromPerson,
    required this.toPerson,
    required this.edgeLabel,
    this.isMarriageEdge = false,
  });
}

class RelationshipResult {
  final Person personA;
  final Person personB;
  final bool isConnected;
  final bool isSamePerson;
  final bool isBloodRelation;
  final String aToBLabel;
  final String bToALabel;
  final String summary;
  final int? generationDifference;
  final List<Person> commonAncestors;
  final List<RelationshipStep> path;

  const RelationshipResult({
    required this.personA,
    required this.personB,
    required this.isConnected,
    this.isSamePerson = false,
    this.isBloodRelation = false,
    required this.aToBLabel,
    required this.bToALabel,
    required this.summary,
    this.generationDifference,
    this.commonAncestors = const [],
    this.path = const [],
  });
}

class _GraphNeighbor {
  final int personId;
  final String edgeLabel;
  final bool isMarriageEdge;

  const _GraphNeighbor({
    required this.personId,
    required this.edgeLabel,
    this.isMarriageEdge = false,
  });
}

class _BfsStep {
  final int? parentId;
  final String? edgeLabel;
  final bool isMarriageEdge;

  const _BfsStep({
    this.parentId,
    this.edgeLabel,
    this.isMarriageEdge = false,
  });
}

/// Resolves identities and computes kinship & lineage paths between two [Person]s.
class FamilyRelationshipResolver {
  const FamilyRelationshipResolver._();

  /// Matches a user-entered [query] (ID, normalized phone, email, or name)
  /// against [persons]. Returns matching candidates ordered by confidence.
  static List<Person> searchMatches(List<Person> persons, String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return persons;

    final cleanIdQuery =
        trimmed.startsWith('#') ? trimmed.substring(1).trim() : trimmed;
    final parsedId = int.tryParse(cleanIdQuery);

    final exactMatches = <Person>[];
    final partialMatches = <Person>[];
    final lower = trimmed.toLowerCase();

    for (final p in persons) {
      if (parsedId != null && p.id == parsedId) {
        exactMatches.add(p);
        continue;
      }
      if (PersonRepository.isEmailMatch(p.email, trimmed) ||
          PersonRepository.isPhoneMatch(p.phone, trimmed)) {
        exactMatches.add(p);
        continue;
      }

      final full = p.fullName.toLowerCase();
      final short = p.shortName.toLowerCase();
      if (full == lower || short == lower) {
        exactMatches.add(p);
      } else if (full.contains(lower) ||
          short.contains(lower) ||
          (p.phone?.toLowerCase().contains(lower) ?? false) ||
          (p.email?.toLowerCase().contains(lower) ?? false)) {
        partialMatches.add(p);
      }
    }

    return [...exactMatches, ...partialMatches];
  }

  /// Resolves a single best match from [persons] for a typed [query], or null.
  static Person? resolveSingleIdentity(List<Person> persons, String query) {
    final matches = searchMatches(persons, query);
    return matches.isNotEmpty ? matches.first : null;
  }

  /// Computes how [personA] and [personB] are related in [persons].
  static RelationshipResult resolve(
    List<Person> persons,
    Person personA,
    Person personB,
  ) {
    final byId = {for (final p in persons) p.id: p};
    byId.putIfAbsent(personA.id, () => personA);
    byId.putIfAbsent(personB.id, () => personB);

    if (personA.id == personB.id) {
      return RelationshipResult(
        personA: personA,
        personB: personB,
        isConnected: true,
        isSamePerson: true,
        isBloodRelation: true,
        aToBLabel: 'Self',
        bToALabel: 'Self',
        summary: '${personA.fullName} and ${personB.fullName} are the same person.',
        generationDifference: 0,
        commonAncestors: [personA],
        path: const [],
      );
    }

    // 1. Check blood kinship via Lowest Common Ancestor (LCA)
    final ancestorsA = _ancestorDistances(personA.id, byId);
    final ancestorsB = _ancestorDistances(personB.id, byId);

    final sharedIds = ancestorsA.keys
        .where((id) => ancestorsB.containsKey(id))
        .toList();

    if (sharedIds.isNotEmpty) {
      int bestSum = 1 << 30;
      for (final id in sharedIds) {
        final sum = ancestorsA[id]! + ancestorsB[id]!;
        if (sum < bestSum) bestSum = sum;
      }

      final closestAncestors = sharedIds
          .where((id) => ancestorsA[id]! + ancestorsB[id]! == bestSum)
          .toList();

      final primaryAncestorId = closestAncestors.first;
      final distA = ancestorsA[primaryAncestorId]!;
      final distB = ancestorsB[primaryAncestorId]!;
      final sharedCount = closestAncestors.length;

      final aToB = _kinshipLabel(
        subject: personA,
        subjectDepth: distA,
        targetDepth: distB,
        sharedParentCount: sharedCount,
      );
      final bToA = _kinshipLabel(
        subject: personB,
        subjectDepth: distB,
        targetDepth: distA,
        sharedParentCount: sharedCount,
      );

      final pathToAncestor = _shortestUpwardPath(
        personA.id,
        primaryAncestorId,
        byId,
      );
      final ancestorToB = _shortestUpwardPath(
        personB.id,
        primaryAncestorId,
        byId,
      );

      final combinedSteps = <RelationshipStep>[
        ...pathToAncestor,
        ..._reverseUpwardSteps(ancestorToB, byId),
      ];

      final commonPersons = closestAncestors
          .map((id) => byId[id])
          .whereType<Person>()
          .where((p) => p.id != personA.id && p.id != personB.id)
          .toList();

      return RelationshipResult(
        personA: personA,
        personB: personB,
        isConnected: true,
        isBloodRelation: true,
        aToBLabel: aToB,
        bToALabel: bToA,
        summary: '${personA.shortName} is the $aToB of ${personB.shortName}.',
        generationDifference: (distA - distB).abs(),
        commonAncestors: commonPersons,
        path: combinedSteps,
      );
    }

    // 2. Fallback: shortest path across parent, child, and spouse/co-parent edges
    final graph = _buildUndirectedGraph(byId);
    final path = _bfsShortestPath(personA.id, personB.id, graph, byId);

    if (path != null && path.isNotEmpty) {
      final marriageLabels = _classifyMarriageLabels(personA, personB, path);
      return RelationshipResult(
        personA: personA,
        personB: personB,
        isConnected: true,
        isBloodRelation: false,
        aToBLabel: marriageLabels.$1,
        bToALabel: marriageLabels.$2,
        summary:
            '${personA.shortName} is connected to ${personB.shortName} as ${marriageLabels.$1}.',
        generationDifference: _estimateGenerationDiff(path),
        commonAncestors: const [],
        path: path,
      );
    }

    // 3. No connection in current tree
    return RelationshipResult(
      personA: personA,
      personB: personB,
      isConnected: false,
      aToBLabel: 'Not Linked',
      bToALabel: 'Not Linked',
      summary:
          'No recorded family link was found between ${personA.shortName} and ${personB.shortName}.',
    );
  }

  static Map<int, int> _ancestorDistances(
    int startId,
    Map<int, Person> byId,
  ) {
    final distances = <int, int>{startId: 0};
    final queue = Queue<int>()..add(startId);

    while (queue.isNotEmpty) {
      final currentId = queue.removeFirst();
      final currentDepth = distances[currentId]!;
      final person = byId[currentId];
      if (person == null) continue;

      for (final parentId in [person.fatherId, person.motherId]) {
        if (parentId != null &&
            byId.containsKey(parentId) &&
            !distances.containsKey(parentId)) {
          distances[parentId] = currentDepth + 1;
          queue.add(parentId);
        }
      }
    }

    return distances;
  }

  static List<RelationshipStep> _shortestUpwardPath(
    int startId,
    int ancestorId,
    Map<int, Person> byId,
  ) {
    if (startId == ancestorId) return const [];

    final prev = <int, _BfsStep>{startId: const _BfsStep()};
    final queue = Queue<int>()..add(startId);

    while (queue.isNotEmpty) {
      final currentId = queue.removeFirst();
      if (currentId == ancestorId) break;
      final current = byId[currentId];
      if (current == null) continue;

      if (current.fatherId != null &&
          byId.containsKey(current.fatherId) &&
          !prev.containsKey(current.fatherId)) {
        prev[current.fatherId!] = _BfsStep(
          parentId: currentId,
          edgeLabel: 'Father',
        );
        queue.add(current.fatherId!);
      }
      if (current.motherId != null &&
          byId.containsKey(current.motherId) &&
          !prev.containsKey(current.motherId)) {
        prev[current.motherId!] = _BfsStep(
          parentId: currentId,
          edgeLabel: 'Mother',
        );
        queue.add(current.motherId!);
      }
    }

    if (!prev.containsKey(ancestorId)) return const [];

    final steps = <RelationshipStep>[];
    int cursor = ancestorId;
    while (prev[cursor]?.parentId != null) {
      final stepInfo = prev[cursor]!;
      final fromPerson = byId[stepInfo.parentId!]!;
      final toPerson = byId[cursor]!;
      steps.add(
        RelationshipStep(
          fromPerson: fromPerson,
          toPerson: toPerson,
          edgeLabel: stepInfo.edgeLabel!,
        ),
      );
      cursor = stepInfo.parentId!;
    }

    return steps.reversed.toList();
  }

  static List<RelationshipStep> _reverseUpwardSteps(
    List<RelationshipStep> upwardStepsFromB,
    Map<int, Person> byId,
  ) {
    final reversed = <RelationshipStep>[];
    for (final step in upwardStepsFromB.reversed) {
      final child = step.fromPerson;
      final parent = step.toPerson;
      final label = child.gender == 'male'
          ? 'Son'
          : (child.gender == 'female' ? 'Daughter' : 'Child');
      reversed.add(
        RelationshipStep(
          fromPerson: parent,
          toPerson: child,
          edgeLabel: label,
        ),
      );
    }
    return reversed;
  }

  static Map<int, List<_GraphNeighbor>> _buildUndirectedGraph(
    Map<int, Person> byId,
  ) {
    final adj = <int, List<_GraphNeighbor>>{};
    void addEdge(int from, int to, String label, {bool isMarriage = false}) {
      adj.putIfAbsent(from, () => []).add(
            _GraphNeighbor(
              personId: to,
              edgeLabel: label,
              isMarriageEdge: isMarriage,
            ),
          );
    }

    final seenSpouses = <String>{};

    for (final p in byId.values) {
      if (p.fatherId != null && byId.containsKey(p.fatherId)) {
        addEdge(p.id, p.fatherId!, 'Father');
        addEdge(
          p.fatherId!,
          p.id,
          p.gender == 'male'
              ? 'Son'
              : (p.gender == 'female' ? 'Daughter' : 'Child'),
        );
      }
      if (p.motherId != null && byId.containsKey(p.motherId)) {
        addEdge(p.id, p.motherId!, 'Mother');
        addEdge(
          p.motherId!,
          p.id,
          p.gender == 'male'
              ? 'Son'
              : (p.gender == 'female' ? 'Daughter' : 'Child'),
        );
      }

      if (p.fatherId != null &&
          p.motherId != null &&
          p.fatherId != p.motherId &&
          byId.containsKey(p.fatherId) &&
          byId.containsKey(p.motherId)) {
        final pairKey = p.fatherId! < p.motherId!
            ? '${p.fatherId}_${p.motherId}'
            : '${p.motherId}_${p.fatherId}';
        if (seenSpouses.add(pairKey)) {
          addEdge(p.fatherId!, p.motherId!, 'Spouse', isMarriage: true);
          addEdge(p.motherId!, p.fatherId!, 'Spouse', isMarriage: true);
        }
      }
    }

    return adj;
  }

  static List<RelationshipStep>? _bfsShortestPath(
    int startId,
    int targetId,
    Map<int, List<_GraphNeighbor>> adj,
    Map<int, Person> byId,
  ) {
    final prev = <int, _BfsStep>{startId: const _BfsStep()};
    final queue = Queue<int>()..add(startId);

    while (queue.isNotEmpty) {
      final current = queue.removeFirst();
      if (current == targetId) break;

      for (final neighbor in adj[current] ?? const <_GraphNeighbor>[]) {
        if (!prev.containsKey(neighbor.personId)) {
          prev[neighbor.personId] = _BfsStep(
            parentId: current,
            edgeLabel: neighbor.edgeLabel,
            isMarriageEdge: neighbor.isMarriageEdge,
          );
          queue.add(neighbor.personId);
        }
      }
    }

    if (!prev.containsKey(targetId)) return null;

    final steps = <RelationshipStep>[];
    int cursor = targetId;
    while (prev[cursor]?.parentId != null) {
      final info = prev[cursor]!;
      steps.add(
        RelationshipStep(
          fromPerson: byId[info.parentId!]!,
          toPerson: byId[cursor]!,
          edgeLabel: info.edgeLabel!,
          isMarriageEdge: info.isMarriageEdge,
        ),
      );
      cursor = info.parentId!;
    }

    return steps.reversed.toList();
  }

  static (String, String) _classifyMarriageLabels(
    Person a,
    Person b,
    List<RelationshipStep> path,
  ) {
    final labels = path.map((s) => s.edgeLabel).toList();

    if (labels.length == 1 && labels.first == 'Spouse') {
      final aRole = a.gender == 'male'
          ? 'Husband'
          : (a.gender == 'female' ? 'Wife' : 'Spouse');
      final bRole = b.gender == 'male'
          ? 'Husband'
          : (b.gender == 'female' ? 'Wife' : 'Spouse');
      return (aRole, bRole);
    }

    if (labels.length == 2 &&
        labels[0] == 'Spouse' &&
        (labels[1] == 'Father' || labels[1] == 'Mother')) {
      final aRole = a.gender == 'male'
          ? 'Son-in-law'
          : (a.gender == 'female' ? 'Daughter-in-law' : 'Child-in-law');
      final bRole = b.gender == 'male'
          ? 'Father-in-law'
          : (b.gender == 'female' ? 'Mother-in-law' : 'Parent-in-law');
      return (aRole, bRole);
    }

    if (labels.length == 2 &&
        (labels[0] == 'Son' || labels[0] == 'Daughter' || labels[0] == 'Child') &&
        labels[1] == 'Spouse') {
      final aRole = a.gender == 'male'
          ? 'Father-in-law'
          : (a.gender == 'female' ? 'Mother-in-law' : 'Parent-in-law');
      final bRole = b.gender == 'male'
          ? 'Son-in-law'
          : (b.gender == 'female' ? 'Daughter-in-law' : 'Child-in-law');
      return (aRole, bRole);
    }

    if (labels.length == 3 &&
        labels[0] == 'Spouse' &&
        (labels[1] == 'Father' || labels[1] == 'Mother') &&
        (labels[2] == 'Son' || labels[2] == 'Daughter' || labels[2] == 'Child')) {
      final aRole = a.gender == 'male'
          ? 'Brother-in-law'
          : (a.gender == 'female' ? 'Sister-in-law' : 'Sibling-in-law');
      final bRole = b.gender == 'male'
          ? 'Brother-in-law'
          : (b.gender == 'female' ? 'Sister-in-law' : 'Sibling-in-law');
      return (aRole, bRole);
    }

    if (labels.length == 3 &&
        (labels[0] == 'Father' || labels[0] == 'Mother') &&
        (labels[1] == 'Son' || labels[1] == 'Daughter' || labels[1] == 'Child') &&
        labels[2] == 'Spouse') {
      final aRole = a.gender == 'male'
          ? 'Brother-in-law'
          : (a.gender == 'female' ? 'Sister-in-law' : 'Sibling-in-law');
      final bRole = b.gender == 'male'
          ? 'Brother-in-law'
          : (b.gender == 'female' ? 'Sister-in-law' : 'Sibling-in-law');
      return (aRole, bRole);
    }

    return (
      'Family by Marriage (${path.length} steps)',
      'Family by Marriage (${path.length} steps)',
    );
  }

  static int _estimateGenerationDiff(List<RelationshipStep> path) {
    int delta = 0;
    for (final step in path) {
      if (step.edgeLabel == 'Father' || step.edgeLabel == 'Mother') {
        delta++;
      } else if (step.edgeLabel == 'Son' ||
          step.edgeLabel == 'Daughter' ||
          step.edgeLabel == 'Child') {
        delta--;
      }
    }
    return delta.abs();
  }

  static String _kinshipLabel({
    required Person subject,
    required int subjectDepth,
    required int targetDepth,
    required int sharedParentCount,
  }) {
    String byGender(String male, String female, String neutral) {
      if (subject.gender == 'male') return male;
      if (subject.gender == 'female') return female;
      return neutral;
    }

    // Subject is direct ancestor of Target
    if (subjectDepth == 0 && targetDepth > 0) {
      if (targetDepth == 1) return byGender('Father', 'Mother', 'Parent');
      if (targetDepth == 2) {
        return byGender('Grandfather', 'Grandmother', 'Grandparent');
      }
      final greats = List.filled(targetDepth - 2, 'Great-').join();
      return '$greats${byGender('Grandfather', 'Grandmother', 'Grandparent')}';
    }

    // Subject is direct descendant of Target
    if (targetDepth == 0 && subjectDepth > 0) {
      if (subjectDepth == 1) return byGender('Son', 'Daughter', 'Child');
      if (subjectDepth == 2) {
        return byGender('Grandson', 'Granddaughter', 'Grandchild');
      }
      final greats = List.filled(subjectDepth - 2, 'Great-').join();
      return '$greats${byGender('Grandson', 'Granddaughter', 'Grandchild')}';
    }

    // Siblings
    if (subjectDepth == 1 && targetDepth == 1) {
      final prefix = sharedParentCount == 1 &&
              subject.fatherId != null &&
              subject.motherId != null
          ? 'Half-'
          : '';
      return '$prefix${byGender('Brother', 'Sister', 'Sibling')}';
    }

    // Aunt / Uncle
    if (subjectDepth == 1 && targetDepth >= 2) {
      final base = byGender('Uncle', 'Aunt', 'Aunt/Uncle');
      if (targetDepth == 2) return base;
      final greats = List.filled(targetDepth - 2, 'Great-').join();
      return '$greats$base';
    }

    // Niece / Nephew
    if (targetDepth == 1 && subjectDepth >= 2) {
      final base = byGender('Nephew', 'Niece', 'Nibling');
      if (subjectDepth == 2) return base;
      final greats = List.filled(subjectDepth - 2, 'Great-').join();
      return '$greats$base';
    }

    // Cousins
    final degree = (subjectDepth < targetDepth ? subjectDepth : targetDepth) - 1;
    final removed = (subjectDepth - targetDepth).abs();
    final ordinal = _ordinalWord(degree);
    if (removed == 0) return '$ordinal Cousin';
    final removedWord = removed == 1
        ? 'Once Removed'
        : (removed == 2 ? 'Twice Removed' : '$removed Times Removed');
    return '$ordinal Cousin $removedWord';
  }

  static String _ordinalWord(int n) {
    switch (n) {
      case 1:
        return 'First';
      case 2:
        return 'Second';
      case 3:
        return 'Third';
      case 4:
        return 'Fourth';
      default:
        return '${n}th';
    }
  }
}
