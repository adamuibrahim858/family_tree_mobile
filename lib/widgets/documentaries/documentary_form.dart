import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';

class DocumentaryForm extends StatefulWidget {
  final Documentary? initial;
  final bool isSubmitting;
  final void Function(Map<String, dynamic> data, String? token) onSubmit;

  const DocumentaryForm({
    super.key,
    this.initial,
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
  late final TextEditingController _personIdController;
  late final TextEditingController _tokenController;

  String _status = 'published';

  @override
  void initState() {
    super.initState();
    final doc = widget.initial;
    _titleController = TextEditingController(text: doc?.title ?? '');
    _contentController = TextEditingController(text: doc?.content ?? '');
    _photosController = TextEditingController(text: doc?.photos.join(', ') ?? '');
    _videoUrlController = TextEditingController(text: doc?.videoUrl ?? '');
    _personIdController = TextEditingController(
      text: doc?.personId != null ? doc!.personId.toString() : '',
    );
    _tokenController = TextEditingController();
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
    _personIdController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final photos = _photosController.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final personId = int.tryParse(_personIdController.text.trim());
    final videoUrl = _videoUrlController.text.trim();
    final content = _contentController.text.trim();
    final token = _tokenController.text.trim();

    final data = <String, dynamic>{
      'title': _titleController.text.trim(),
      'status': _status,
      if (content.isNotEmpty) 'content': content,
      if (photos.isNotEmpty) 'photos': photos,
      if (videoUrl.isNotEmpty) 'video_url': videoUrl,
      'person_id': ?personId,
    };

    widget.onSubmit(data, token.isNotEmpty ? token : null);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Title Field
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

          // Status & Person ID Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status Dropdown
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
              // Person ID Field
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Person ID'),
                    TextFormField(
                      controller: _personIdController,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(
                        hintText: 'Optional',
                        prefixIcon: Icons.person_outline,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Content Field
          _buildSectionTitle('Content / Narrative'),
          TextFormField(
            controller: _contentController,
            maxLines: 5,
            decoration: _inputDecoration(
              hintText: 'Share stories, history, memories...',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 20),

          // Photos Field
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

          // Video URL Field
          _buildSectionTitle('Video URL (optional)'),
          TextFormField(
            controller: _videoUrlController,
            keyboardType: TextInputType.url,
            decoration: _inputDecoration(
              hintText: 'https://youtube.com/... or direct video link',
              prefixIcon: Icons.video_collection_outlined,
            ),
          ),
          const SizedBox(height: 20),

          // Token field
          _buildSectionTitle('API Token (Bearer)'),
          TextFormField(
            controller: _tokenController,
            obscureText: true,
            decoration: _inputDecoration(
              hintText: 'Sanctum token (required if API requires auth)',
              prefixIcon: Icons.key_outlined,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Write operations may require an API bearer token if authenticated.',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),

          // Submit Button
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
                      widget.initial == null ? 'Create Documentary' : 'Update Documentary',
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
          ? Icon(prefixIcon, size: 20, color: const Color(0xFF2D6A4F))
          : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
