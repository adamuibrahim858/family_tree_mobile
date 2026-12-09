import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/repositories/documentary_repository.dart';
import 'package:family_tree_mobile/features/documentaries/services/documentary_api_service.dart';
import 'package:family_tree_mobile/widgets/documentaries/documentary_form.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class DocumentaryFormScreen extends StatefulWidget {
  final Documentary? initial;
  final DocumentaryRepository? repository;

  const DocumentaryFormScreen({
    super.key,
    this.initial,
    this.repository,
  });

  @override
  State<DocumentaryFormScreen> createState() => _DocumentaryFormScreenState();
}

class _DocumentaryFormScreenState extends State<DocumentaryFormScreen> {
  late final DocumentaryRepository _repository;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? DocumentaryRepository();
  }

  Future<void> _handleSubmit(Map<String, dynamic> data) async {
    setState(() => _isSubmitting = true);

    try {
      Documentary saved;
      if (widget.initial == null) {
        saved = await _repository.createDocumentary(data);
      } else {
        saved = await _repository.updateDocumentary(widget.initial!.id, data);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.initial == null
                ? 'Documentary created successfully'
                : 'Documentary updated successfully',
          ),
          backgroundColor: const Color(0xFF2D6A4F),
        ),
      );
      Navigator.of(context).pop(saved);
    } catch (e) {
      if (!mounted) return;
      String errorMsg = 'Failed to save documentary';
      if (e is DocumentaryApiException) {
        if (e.validationErrors.isNotEmpty) {
          final firstList = e.validationErrors.values.first;
          errorMsg = firstList.isNotEmpty ? firstList.first : e.message;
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
          isEditing ? 'Edit Documentary' : 'New Documentary',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1B4332),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: DocumentaryForm(
        initial: widget.initial,
        isSubmitting: _isSubmitting,
        onSubmit: _handleSubmit,
      ),
    );
  }
}
