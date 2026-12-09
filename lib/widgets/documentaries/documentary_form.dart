import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';

class DocumentaryForm extends StatefulWidget {
  final Documentary? initial;
  final int? defaultPersonId;
  final bool isSubmitting;
  final void Function(Map<String, dynamic> data) onSubmit;

  const DocumentaryForm({
    super.key,
    this.initial,
    this.defaultPersonId,
    this.isSubmitting = false,
    required this.onSubmit,
  });

  @override
  State<DocumentaryForm> createState() => _DocumentaryFormState();
}

class _DocumentaryFormState extends State<DocumentaryForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late final TextEditingController _photosController;
  late final TextEditingController _videoUrlController;
  late final TextEditingController _documentController;
  late final TextEditingController _publishedDateController;
  late final TextEditingController _personIdController;

  String _status = 'published';

  @override
  void initState() {
    super.initState();
    final doc = widget.initial;
    _titleController = TextEditingController(text: doc?.title ?? '');
    _contentController = TextEditingController(text: doc?.content ?? '');
    _photosController = TextEditingController(text: doc?.photos.join(', ') ?? '');
    _videoUrlController = TextEditingController(text: doc?.videoUrl ?? '');
    _documentController = TextEditingController(text: doc?.document ?? '');
    _publishedDateController =
        TextEditingController(text: doc?.publishedDate ?? '');
    final initialPersonId = doc?.personId ?? widget.defaultPersonId ?? 1;
    _personIdController =
        TextEditingController(text: initialPersonId.toString());

    if (doc?.status != null && doc!.status!.isNotEmpty) {
      _status = doc.status!.toLowerCase();
      if (!['published', 'draft', 'archived'].contains(_status)) {
        _status = 'published';
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _photosController.dispose();
    _videoUrlController.dispose();
    _documentController.dispose();
    _publishedDateController.dispose();
    _personIdController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final photos = _photosController.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final personId = int.tryParse(_personIdController.text.trim()) ?? 1;
    final videoUrl = _videoUrlController.text.trim();
    final document = _documentController.text.trim();
    final publishedDate = _publishedDateController.text.trim();
    final content = _contentController.text.trim();

    final data = <String, dynamic>{
      'person_id': personId,
      'title': _titleController.text.trim(),
      'content': content,
      'status': _status,
      if (photos.isNotEmpty) 'photos': photos,
      if (videoUrl.isNotEmpty) 'video_url': videoUrl,
      if (document.isNotEmpty) 'document': document,
      if (publishedDate.isNotEmpty) 'published_date': publishedDate,
    };

    widget.onSubmit(data);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Title *'),
          TextFormField(
            controller: _titleController,
            decoration: _inputDecoration(
              hintText: 'Enter documentary title',
              prefixIcon: Icons.title_rounded,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Title is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Status'),
                    DropdownButtonFormField<String>(
                      initialValue: _status,
                      decoration: _inputDecoration(
                        prefixIcon: Icons.flag_outlined,
                      ),
                      items: const [
                        DropdownMenuItem(value: 'published', child: Text('Published')),
                        DropdownMenuItem(value: 'draft', child: Text('Draft')),
                        DropdownMenuItem(value: 'archived', child: Text('Archived')),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _status = val);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Person ID *'),
                    TextFormField(
                      controller: _personIdController,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(
                        hintText: 'e.g. 1',
                        prefixIcon: Icons.person_outline,
                      ),
                      validator: (value) {
                        final parsed = int.tryParse((value ?? '').trim());
                        if (parsed == null || parsed <= 0) {
                          return 'Valid ID required';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('Content / Narrative *'),
          TextFormField(
            controller: _contentController,
            maxLines: 5,
            decoration: _inputDecoration(
              hintText: 'Share stories, history, memories...',
              alignLabelWithHint: true,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Content is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('Photo URLs (comma-separated)'),
          TextFormField(
            controller: _photosController,
            maxLines: 2,
            decoration: _inputDecoration(
              hintText: 'https://example.com/img1.jpg, https://example.com/img2.jpg',
              prefixIcon: Icons.photo_camera_back_outlined,
            ),
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('Video URL (optional)'),
          TextFormField(
            controller: _videoUrlController,
            keyboardType: TextInputType.url,
            decoration: _inputDecoration(
              hintText: 'https://www.youtube.com/watch?v=...',
              prefixIcon: Icons.video_collection_outlined,
            ),
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('Document URL (optional)'),
          TextFormField(
            controller: _documentController,
            keyboardType: TextInputType.url,
            decoration: _inputDecoration(
              hintText: 'https://example.com/archive.pdf',
              prefixIcon: Icons.picture_as_pdf_outlined,
            ),
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('Published Date (YYYY-MM-DD, optional)'),
          TextFormField(
            controller: _publishedDateController,
            decoration: _inputDecoration(
              hintText: '2026-11-30',
              prefixIcon: Icons.calendar_today_outlined,
            ),
          ),
          const SizedBox(height: 32),

          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: widget.isSubmitting ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D6A4F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: widget.isSubmitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      widget.initial == null
                          ? 'Create Documentary'
                          : 'Update Documentary',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1B4332),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    String? hintText,
    IconData? prefixIcon,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, color: const Color(0xFF2D6A4F), size: 20)
          : null,
      alignLabelWithHint: alignLabelWithHint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDE5DF)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDE5DF)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2D6A4F), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.red[400]!, width: 1.2),
      ),
    );
  }
}
