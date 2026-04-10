import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';

class TagFormBottomSheet extends StatefulWidget {
  final TagEntity? tag;

  const TagFormBottomSheet({super.key, this.tag});

  @override
  State<TagFormBottomSheet> createState() => _TagFormBottomSheetState();
}

class _TagFormBottomSheetState extends State<TagFormBottomSheet> {
  final _tagNameTextController = TextEditingController();
  Color? _selectedColor;
  bool _isSaveButtonEnabled = false;

  Color? _previousColor;
  String? _previousName;

  final List<Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.amber,
    Colors.orange,
    Colors.purple,
    Colors.cyan,
    Colors.pink,
    Colors.grey,
    Colors.brown,
    Colors.teal,
    Colors.indigo,
    Colors.lightGreen,
    Colors.lime,
    Colors.deepOrange,
  ];

  @override
  void initState() {
    super.initState();

    _selectedColor = widget.tag?.color;
    _tagNameTextController.text = widget.tag?.name ?? '';
    _previousColor = _selectedColor;
    _previousName = _tagNameTextController.text;

    _tagNameTextController.addListener(_updateSaveButtonState);
  }

  @override
  void dispose() {
    _tagNameTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TagCubit, TagState>(
      listener: (context, state) {
        if (state is TagErrorDuplicate) {
          _showDuplicateTagDialog(context, state.duplicateTagName);
        } else if (state is TagAdded || state is TagUpdated) {
          Navigator.pop(context);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10.0),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top section of sheet
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Cancel button
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),

                    // Save button
                    TextButton(
                      onPressed: _isSaveButtonEnabled
                          ? () {
                              // Trim whitespace
                              final trimmedTagName =
                                  _tagNameTextController.text.trim();
                              _tagNameTextController.text = trimmedTagName;

                              if (widget.tag == null) {
                                context.read<TagCubit>().addTag(
                                      name: trimmedTagName,
                                      color: _selectedColor!,
                                    );
                              } else {
                                context.read<TagCubit>().updateTag(
                                      tagId: widget.tag!.tagId,
                                      name: trimmedTagName,
                                      color: _selectedColor,
                                    );
                              }
                            }
                          : null, // Disable button if not enabled
                      style: TextButton.styleFrom(
                        foregroundColor:
                            _isSaveButtonEnabled ? Colors.blue : Colors.grey,
                      ),
                      child: const Text('Save'),
                    )
                  ],
                ),

                // Text Field
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 40,
                    child: TextField(
                      controller: _tagNameTextController,
                      autofocus: widget.tag == null ? true : false,
                      decoration: const InputDecoration(
                        hintText: 'Tag Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 15.0),
                      ),
                    ),
                  ),
                ),

                // Select Color
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.count(
                    crossAxisCount: 5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1,
                    crossAxisSpacing: 1,
                    mainAxisSpacing: 1,
                    children: _colors
                        .map((color) => _buildColorCircle(color))
                        .toList(),
                  ),
                ),

                // Delete button
                if (widget.tag != null)
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        _showDeleteTagDialog(context);
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 24,
                      ),
                      label: const Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteTagDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Are you sure you want to delete this tag?"),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey), // Add border
                  ),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    context
                        .read<TagCubit>()
                        .deleteTag(tagId: widget.tag!.tagId);
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Delete"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDuplicateTagDialog(BuildContext context, String tagName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(
          child: Text(
            tagName,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'This tag already exists',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  void _updateSaveButtonState() {
    setState(() {
      _isSaveButtonEnabled = widget.tag == null
          // Adding new tag
          ? (_tagNameTextController.text.isNotEmpty && _selectedColor != null)
          // Editing exisitng tag
          : (_tagNameTextController.text != _previousName ||
              _selectedColor != _previousColor);
    });
  }

  Widget _buildColorCircle(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColor = color;
          _updateSaveButtonState();
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          if (_selectedColor != null && _selectedColor!.value == color.value)
            const Icon(
              Icons.check,
              size: 40,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}
