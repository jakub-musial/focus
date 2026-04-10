part of 'tag_cubit.dart';

@immutable
sealed class TagState {}

final class TagInitial extends TagState {}

final class TagAdded extends TagState {}

final class TagUpdated extends TagState {}

final class TagLoadedById extends TagState {
  final TagEntity tag;

  TagLoadedById(this.tag);
}

final class TagsLoaded extends TagState {
  final List<TagEntity> tags;

  TagsLoaded(this.tags);
}

final class TagErrorDuplicate extends TagState {
  final String duplicateTagName;

  TagErrorDuplicate(this.duplicateTagName);
}

final class TagError extends TagState {
  final String message;

  TagError(this.message);
}
