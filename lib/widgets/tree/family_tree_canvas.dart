import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/widgets/profile/profile_avatar.dart';

class _TreeUnit {
  final String keyId;
  final Person primary;
  final Person? partner;
  final List<_TreeUnit> children = [];
  double subtreeWidth = 0;
  double x = 0; // Left X of this unit's card group
  double y = 0; // Top Y of this unit's card group
  int generation = 1;

  _TreeUnit({
    required this.keyId,
    required this.primary,
    this.partner,
  });

  double get unitWidth =>
      partner != null
          ? FamilyTreeCanvas.cardWidth * 2 + FamilyTreeCanvas.partnerGap
          : FamilyTreeCanvas.cardWidth;

  double get centerX => x + unitWidth / 2;
}

class _TreeEdge {
  final Offset parentAnchor;
  final List<Offset> childAnchors;
  final double busY;

  const _TreeEdge({
    required this.parentAnchor,
    required this.childAnchors,
    required this.busY,
  });
}

class _SpouseLink {
  final Offset left;
  final Offset right;

  const _SpouseLink(this.left, this.right);
}

class FamilyTreeCanvas extends StatefulWidget {
  static const double cardWidth = 142;
  static const double cardHeight = 108;
  static const double partnerGap = 28;
  static const double siblingGap = 24;
  static const double levelGap = 62;
  static const double canvasPadding = 36;

  final List<Person> persons;
  final int? currentProfileId;
  final int? selectedPersonId;
  final ValueChanged<Person> onPersonTap;

  const FamilyTreeCanvas({
    super.key,
    required this.persons,
    this.currentProfileId,
    this.selectedPersonId,
    required this.onPersonTap,
  });

  @override
  State<FamilyTreeCanvas> createState() => _FamilyTreeCanvasState();

  /// Computes readable relationship labels relative to [anchorId].
  static Map<int, String> computeRelationships(
    List<Person> persons,
    int? anchorId,
  ) {
    if (anchorId == null) return {};
    final byId = {for (final p in persons) p.id: p};
    final anchor = byId[anchorId];
    if (anchor == null) return {};

    final result = <int, String>{anchorId: 'You'};
    final childrenByParent = <int, List<Person>>{};
    final spouses = <int, Set<int>>{};

    for (final p in persons) {
      if (p.fatherId != null) {
        childrenByParent.putIfAbsent(p.fatherId!, () => []).add(p);
      }
      if (p.motherId != null) {
        childrenByParent.putIfAbsent(p.motherId!, () => []).add(p);
      }
      if (p.fatherId != null && p.motherId != null) {
        spouses.putIfAbsent(p.fatherId!, () => {}).add(p.motherId!);
        spouses.putIfAbsent(p.motherId!, () => {}).add(p.fatherId!);
      }
    }

    String genderChoice(Person p, String male, String female, String neutral) {
      if (p.gender == 'male') return male;
      if (p.gender == 'female') return female;
      return neutral;
    }

    // Direct parents
    if (anchor.fatherId != null && byId.containsKey(anchor.fatherId)) {
      result[anchor.fatherId!] = 'Father';
    }
    if (anchor.motherId != null && byId.containsKey(anchor.motherId)) {
      result[anchor.motherId!] = 'Mother';
    }

    // Grandparents
    for (final parentId in [anchor.fatherId, anchor.motherId]) {
      final parent = parentId != null ? byId[parentId] : null;
      if (parent == null) continue;
      if (parent.fatherId != null) {
        result.putIfAbsent(parent.fatherId!, () => 'Grandfather');
      }
      if (parent.motherId != null) {
        result.putIfAbsent(parent.motherId!, () => 'Grandmother');
      }
    }

    // Spouses
    for (final sId in spouses[anchorId] ?? const <int>{}) {
      result.putIfAbsent(sId, () => 'Spouse');
    }

    // Children & Grandchildren
    for (final child in childrenByParent[anchorId] ?? const <Person>[]) {
      result.putIfAbsent(
        child.id,
        () => genderChoice(child, 'Son', 'Daughter', 'Child'),
      );
      for (final grand in childrenByParent[child.id] ?? const <Person>[]) {
        result.putIfAbsent(
          grand.id,
          () => genderChoice(grand, 'Grandson', 'Granddaughter', 'Grandchild'),
        );
      }
    }

    // Siblings, Nieces/Nephews, Great-Nieces/Nephews
    final siblingIds = <int>{};
    for (final p in persons) {
      if (p.id == anchorId) continue;
      final sameFather =
          anchor.fatherId != null && p.fatherId == anchor.fatherId;
      final sameMother =
          anchor.motherId != null && p.motherId == anchor.motherId;
      if (sameFather || sameMother) {
        siblingIds.add(p.id);
        result.putIfAbsent(
          p.id,
          () => genderChoice(p, 'Brother', 'Sister', 'Sibling'),
        );
      }
    }

    for (final sibId in siblingIds) {
      for (final nibling in childrenByParent[sibId] ?? const <Person>[]) {
        result.putIfAbsent(
          nibling.id,
          () => genderChoice(nibling, 'Nephew', 'Niece', 'Nibling'),
        );
        for (final grandNibling
            in childrenByParent[nibling.id] ?? const <Person>[]) {
          result.putIfAbsent(
            grandNibling.id,
            () => genderChoice(
              grandNibling,
              'Great-Nephew',
              'Great-Niece',
              'Relative',
            ),
          );
        }
      }
    }

    return result;
  }
}

class _FamilyTreeCanvasState extends State<FamilyTreeCanvas> {
  final TransformationController _transformController =
      TransformationController();
  bool _initializedTransform = false;

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  void _resetZoom(double viewportWidth, double canvasWidth) {
    final scale = math.min(1.0, (viewportWidth - 16) / canvasWidth).clamp(0.42, 1.0);
    final dx = math.max(0.0, (viewportWidth - canvasWidth * scale) / 2);
    final matrix = Matrix4.identity()
      ..translateByDouble(dx, 12.0, 0.0, 1.0)
      ..scaleByDouble(scale, scale, 1.0, 1.0);
    _transformController.value = matrix;
  }

  void _zoomBy(double factor) {
    final current = _transformController.value.clone();
    final currentScale = current.getMaxScaleOnAxis();
    final nextScale = (currentScale * factor).clamp(0.4, 2.0);
    final actualFactor = nextScale / currentScale;
    current.scaleByDouble(actualFactor, actualFactor, 1.0, 1.0);
    _transformController.value = current;
  }

  @override
  Widget build(BuildContext context) {
    final layout = _computeLayout(widget.persons);
    final relations = FamilyTreeCanvas.computeRelationships(
      widget.persons,
      widget.currentProfileId,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (!_initializedTransform && constraints.maxWidth > 0) {
          _initializedTransform = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _resetZoom(constraints.maxWidth, layout.width);
            }
          });
        }

        return Stack(
          children: [
            InteractiveViewer(
              transformationController: _transformController,
              constrained: false,
              boundaryMargin: const EdgeInsets.all(140),
              minScale: 0.35,
              maxScale: 2.0,
              child: SizedBox(
                width: layout.width,
                height: layout.height,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Connector lines (parent->child & spouse bars)
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _TreeConnectorPainter(
                          edges: layout.edges,
                          spouseLinks: layout.spouseLinks,
                        ),
                      ),
                    ),

                    // Generation labels on the top-left of each level
                    for (final entry in layout.generationTops.entries)
                      Positioned(
                        left: 12,
                        top: entry.value - 22,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDF7F2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFD2E8DA),
                            ),
                          ),
                          child: Text(
                            'Gen ${entry.key}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D6A4F),
                            ),
                          ),
                        ),
                      ),

                    // Person cards
                    for (final unit in layout.units) ...[
                      Positioned(
                        left: unit.x,
                        top: unit.y,
                        width: FamilyTreeCanvas.cardWidth,
                        height: FamilyTreeCanvas.cardHeight,
                        child: _TreePersonCard(
                          person: unit.primary,
                          relationLabel: relations[unit.primary.id],
                          isCurrentProfile:
                              unit.primary.id == widget.currentProfileId,
                          isSelected: unit.primary.id == widget.selectedPersonId,
                          onTap: () => widget.onPersonTap(unit.primary),
                        ),
                      ),
                      if (unit.partner != null)
                        Positioned(
                          left: unit.x +
                              FamilyTreeCanvas.cardWidth +
                              FamilyTreeCanvas.partnerGap,
                          top: unit.y,
                          width: FamilyTreeCanvas.cardWidth,
                          height: FamilyTreeCanvas.cardHeight,
                          child: _TreePersonCard(
                            person: unit.partner!,
                            relationLabel: relations[unit.partner!.id],
                            isCurrentProfile:
                                unit.partner!.id == widget.currentProfileId,
                            isSelected:
                                unit.partner!.id == widget.selectedPersonId,
                            onTap: () => widget.onPersonTap(unit.partner!),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),

            // Zoom / Reset controls
            Positioned(
              right: 12,
              bottom: 12,
              child: Material(
                elevation: 3,
                borderRadius: BorderRadius.circular(14),
                color: Colors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Zoom In',
                      icon: const Icon(Icons.add, size: 20),
                      color: const Color(0xFF1B4332),
                      onPressed: () => _zoomBy(1.2),
                    ),
                    const Divider(height: 1, thickness: 1),
                    IconButton(
                      tooltip: 'Fit Tree',
                      icon: const Icon(Icons.fit_screen_rounded, size: 19),
                      color: const Color(0xFF2D6A4F),
                      onPressed: () => _resetZoom(
                        constraints.maxWidth,
                        layout.width,
                      ),
                    ),
                    const Divider(height: 1, thickness: 1),
                    IconButton(
                      tooltip: 'Zoom Out',
                      icon: const Icon(Icons.remove, size: 20),
                      color: const Color(0xFF1B4332),
                      onPressed: () => _zoomBy(0.83),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  _TreeLayoutResult _computeLayout(List<Person> members) {
    if (members.isEmpty) {
      return const _TreeLayoutResult(
        units: [],
        edges: [],
        spouseLinks: [],
        generationTops: {},
        width: 300,
        height: 200,
      );
    }

    final byId = {for (final p in members) p.id: p};

    // Detect co-parent pairs from children
    final partnerMap = <int, int>{};
    for (final child in members) {
      final fId = child.fatherId;
      final mId = child.motherId;
      if (fId != null &&
          mId != null &&
          fId != mId &&
          byId.containsKey(fId) &&
          byId.containsKey(mId)) {
        partnerMap.putIfAbsent(fId, () => mId);
        partnerMap.putIfAbsent(mId, () => fId);
      }
    }

    bool hasParentInTree(Person p) {
      return (p.fatherId != null && byId.containsKey(p.fatherId)) ||
          (p.motherId != null && byId.containsKey(p.motherId));
    }

    // Decide which person is primary in each couple
    final absorbedPartnerIds = <int>{};
    final primaryToPartner = <int, int>{};

    for (final p in members) {
      if (absorbedPartnerIds.contains(p.id) ||
          primaryToPartner.containsKey(p.id)) {
        continue;
      }
      final partnerId = partnerMap[p.id];
      if (partnerId == null) continue;
      final partner = byId[partnerId]!;

      final pHasParents = hasParentInTree(p);
      final partnerHasParents = hasParentInTree(partner);

      if (pHasParents && !partnerHasParents) {
        primaryToPartner[p.id] = partner.id;
        absorbedPartnerIds.add(partner.id);
      } else if (!pHasParents && partnerHasParents) {
        primaryToPartner[partner.id] = p.id;
        absorbedPartnerIds.add(p.id);
      } else if (p.id < partner.id) {
        primaryToPartner[p.id] = partner.id;
        absorbedPartnerIds.add(partner.id);
      } else {
        primaryToPartner[partner.id] = p.id;
        absorbedPartnerIds.add(p.id);
      }
    }

    // Create units for non-absorbed persons
    final unitByPersonId = <int, _TreeUnit>{};
    final allUnits = <_TreeUnit>[];

    for (final p in members) {
      if (absorbedPartnerIds.contains(p.id)) continue;
      final partnerId = primaryToPartner[p.id];
      final unit = _TreeUnit(
        keyId: 'u_${p.id}',
        primary: p,
        partner: partnerId != null ? byId[partnerId] : null,
      );
      allUnits.add(unit);
      unitByPersonId[p.id] = unit;
      if (partnerId != null) {
        unitByPersonId[partnerId] = unit;
      }
    }

    // Wire parent -> child unit relationships
    final rootUnits = <_TreeUnit>[];
    for (final unit in allUnits) {
      final p = unit.primary;
      _TreeUnit? parentUnit;
      if (p.fatherId != null && unitByPersonId.containsKey(p.fatherId)) {
        parentUnit = unitByPersonId[p.fatherId];
      } else if (p.motherId != null &&
          unitByPersonId.containsKey(p.motherId)) {
        parentUnit = unitByPersonId[p.motherId];
      }

      if (parentUnit != null && parentUnit != unit) {
        parentUnit.children.add(unit);
      } else {
        rootUnits.add(unit);
      }
    }

    // Measure subtree widths bottom-up
    double measureWidth(_TreeUnit unit, int gen, Set<String> visited) {
      unit.generation = gen;
      if (visited.contains(unit.keyId)) {
        unit.subtreeWidth = unit.unitWidth;
        return unit.subtreeWidth;
      }
      visited.add(unit.keyId);

      if (unit.children.isEmpty) {
        unit.subtreeWidth = unit.unitWidth;
        return unit.subtreeWidth;
      }

      double childrenTotal = 0;
      for (int i = 0; i < unit.children.length; i++) {
        if (i > 0) childrenTotal += FamilyTreeCanvas.siblingGap;
        childrenTotal += measureWidth(unit.children[i], gen + 1, visited);
      }
      unit.subtreeWidth = math.max(unit.unitWidth, childrenTotal);
      return unit.subtreeWidth;
    }

    double totalRootWidth = 0;
    for (int i = 0; i < rootUnits.length; i++) {
      if (i > 0) totalRootWidth += FamilyTreeCanvas.siblingGap * 1.5;
      totalRootWidth += measureWidth(rootUnits[i], 1, {});
    }

    // Assign X, Y positions top-down
    final edges = <_TreeEdge>[];
    final spouseLinks = <_SpouseLink>[];
    final generationTops = <int, double>{};
    double maxBottom = 0;

    void positionUnit(_TreeUnit unit, double leftX, int gen) {
      final topY = FamilyTreeCanvas.canvasPadding +
          (gen - 1) * (FamilyTreeCanvas.cardHeight + FamilyTreeCanvas.levelGap);
      unit.x = leftX + (unit.subtreeWidth - unit.unitWidth) / 2;
      unit.y = topY;

      generationTops.putIfAbsent(gen, () => topY);
      maxBottom = math.max(maxBottom, topY + FamilyTreeCanvas.cardHeight);

      if (unit.partner != null) {
        final leftAnchor = Offset(
          unit.x + FamilyTreeCanvas.cardWidth,
          unit.y + FamilyTreeCanvas.cardHeight / 2,
        );
        final rightAnchor = Offset(
          unit.x + FamilyTreeCanvas.cardWidth + FamilyTreeCanvas.partnerGap,
          unit.y + FamilyTreeCanvas.cardHeight / 2,
        );
        spouseLinks.add(_SpouseLink(leftAnchor, rightAnchor));
      }

      if (unit.children.isEmpty) return;

      double childrenBlockWidth = 0;
      for (int i = 0; i < unit.children.length; i++) {
        if (i > 0) childrenBlockWidth += FamilyTreeCanvas.siblingGap;
        childrenBlockWidth += unit.children[i].subtreeWidth;
      }

      double cursorX = leftX + (unit.subtreeWidth - childrenBlockWidth) / 2;
      final childAnchors = <Offset>[];

      for (final child in unit.children) {
        positionUnit(child, cursorX, gen + 1);
        childAnchors.add(Offset(child.centerX, child.y));
        cursorX += child.subtreeWidth + FamilyTreeCanvas.siblingGap;
      }

      final parentY = unit.partner != null
          ? unit.y + FamilyTreeCanvas.cardHeight / 2
          : unit.y + FamilyTreeCanvas.cardHeight;

      final busY = unit.y +
          FamilyTreeCanvas.cardHeight +
          FamilyTreeCanvas.levelGap / 2;

      edges.add(
        _TreeEdge(
          parentAnchor: Offset(unit.centerX, parentY),
          childAnchors: childAnchors,
          busY: busY,
        ),
      );
    }

    double rootCursorX = FamilyTreeCanvas.canvasPadding;
    for (final root in rootUnits) {
      positionUnit(root, rootCursorX, 1);
      rootCursorX += root.subtreeWidth + FamilyTreeCanvas.siblingGap * 1.5;
    }

    return _TreeLayoutResult(
      units: allUnits,
      edges: edges,
      spouseLinks: spouseLinks,
      generationTops: generationTops,
      width: math.max(340, totalRootWidth + FamilyTreeCanvas.canvasPadding * 2),
      height: math.max(260, maxBottom + FamilyTreeCanvas.canvasPadding + 24),
    );
  }
}

class _TreeLayoutResult {
  final List<_TreeUnit> units;
  final List<_TreeEdge> edges;
  final List<_SpouseLink> spouseLinks;
  final Map<int, double> generationTops;
  final double width;
  final double height;

  const _TreeLayoutResult({
    required this.units,
    required this.edges,
    required this.spouseLinks,
    required this.generationTops,
    required this.width,
    required this.height,
  });
}

class _TreeConnectorPainter extends CustomPainter {
  final List<_TreeEdge> edges;
  final List<_SpouseLink> spouseLinks;

  const _TreeConnectorPainter({
    required this.edges,
    required this.spouseLinks,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final branchPaint = Paint()
      ..color = const Color(0xFF8DB99E)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final spousePaint = Paint()
      ..color = const Color(0xFFD4A373)
      ..strokeWidth = 2.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final heartFill = Paint()
      ..color = const Color(0xFFD4A373)
      ..style = PaintingStyle.fill;

    for (final link in spouseLinks) {
      canvas.drawLine(link.left, link.right, spousePaint);
      final mid = Offset(
        (link.left.dx + link.right.dx) / 2,
        link.left.dy,
      );
      canvas.drawCircle(mid, 4.2, heartFill);
    }

    for (final edge in edges) {
      if (edge.childAnchors.isEmpty) continue;

      final p = edge.parentAnchor;
      final busY = edge.busY;

      // Vertical line from parent down to horizontal bus
      canvas.drawLine(p, Offset(p.dx, busY), branchPaint);

      // Horizontal bus connecting leftmost & rightmost children
      final xs = edge.childAnchors.map((c) => c.dx).toList();
      final minX = math.min(p.dx, xs.reduce(math.min));
      final maxX = math.max(p.dx, xs.reduce(math.max));

      if (maxX > minX) {
        canvas.drawLine(
          Offset(minX, busY),
          Offset(maxX, busY),
          branchPaint,
        );
      }

      // Vertical drops from bus into each child card
      for (final child in edge.childAnchors) {
        canvas.drawLine(Offset(child.dx, busY), child, branchPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TreeConnectorPainter oldDelegate) {
    return oldDelegate.edges != edges || oldDelegate.spouseLinks != spouseLinks;
  }
}

class _TreePersonCard extends StatelessWidget {
  final Person person;
  final String? relationLabel;
  final bool isCurrentProfile;
  final bool isSelected;
  final VoidCallback onTap;

  const _TreePersonCard({
    required this.person,
    this.relationLabel,
    required this.isCurrentProfile,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDeceased = person.status.toLowerCase() == 'dead';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: isCurrentProfile ? const Color(0xFFEDF7F2) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected || isCurrentProfile
                  ? const Color(0xFF2D6A4F)
                  : const Color(0xFFDCE7DF),
              width: isSelected || isCurrentProfile ? 1.8 : 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ProfileAvatar(
                    imageUrl: person.passport,
                    initials: person.initials,
                    radius: 19,
                  ),
                  if (isDeceased)
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.grey[600],
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                person.shortName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4332),
                ),
              ),
              const SizedBox(height: 2),
              if (relationLabel != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: isCurrentProfile
                        ? const Color(0xFF2D6A4F)
                        : const Color(0xFFEDF7F2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    relationLabel!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                      color: isCurrentProfile
                          ? Colors.white
                          : const Color(0xFF2D6A4F),
                    ),
                  ),
                )
              else if (person.occupation != null)
                Text(
                  person.occupation!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
