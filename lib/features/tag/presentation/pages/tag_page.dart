import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_form_bottom_sheet.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_tile.dart';

class TagPage extends StatefulWidget {
  const TagPage({super.key});

  @override
  State<TagPage> createState() => _TagPageState();
}

class _TagPageState extends State<TagPage> {
  @override
  void initState() {
    super.initState();
    context.read<TagCubit>().fetchTagsInOrder(); // Load tags on initialization
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text('Tags'),
          centerTitle: true,
          backgroundColor: Theme.of(context).primaryColor,
          actions: [
            TextButton(
              child: Text(
                'Add',
                style: TextStyle(color: Theme.of(context).secondaryHeaderColor),
              ),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => TagFormBottomSheet(),
              ),
            )
          ],
        ),
        body: BlocBuilder<TagCubit, TagState>(builder: (context, tagState) {
          if (tagState is TagsLoaded) {
            if (tagState.tags.isNotEmpty) {
              // Show list of tags if tags exists
              return _buildVerticalListOfTags(tagState, context);
            } else {
              // If there is no tags available, show a message
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "No tags available",
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Tap the button on the upper right corner to add tags",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            }
          } else if (tagState is TagError) {
            return Center(
                child: Text("Error loading tags: ${tagState.message}"));
          } else {
            return const SizedBox.shrink();
          }
        }),
      ),
    );
  }

  Padding _buildVerticalListOfTags(
      TagsLoaded tagsLoadedState, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: ReorderableListView.builder(
        itemCount: tagsLoadedState.tags.length,
        itemBuilder: (context, index) {
          final tag = tagsLoadedState.tags[index];
          return TagTile(
            key: Key(tag.tagId.toString()),
            reorderableKey: Key(tag.tagId.toString()),
            tag: tag,
            isFirst: index == 0,
            isLast: index == tagsLoadedState.tags.length - 1,
            onTap: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => TagFormBottomSheet(tag: tag),
            ),
          );
        },
        onReorder: (int oldIndex, int newIndex) {
          if (oldIndex < newIndex) {
            newIndex -= 1;
          }
          final tag = tagsLoadedState.tags.removeAt(oldIndex);
          tagsLoadedState.tags.insert(newIndex, tag);
          context.read<TagCubit>().updateTagsOrder(
              updatedOrder: tagsLoadedState.tags
                  .map((e) => e.tagId.toString())
                  .join(','));
        },
      ),
    );
  }
}
