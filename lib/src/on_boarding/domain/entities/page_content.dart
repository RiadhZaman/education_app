import 'package:education_app/core/res/media_resources.dart';
import 'package:equatable/equatable.dart';

class PageContent extends Equatable {

  const PageContent({required this.image, required this.title, required this.description});


  const PageContent.first() : this (
    image: MediaResources.bookSets,
    title: 'Brand New Curriculum',
    description: 'This is the first online education platform designed by '
        "world's top Professors.",
  );

  const PageContent.second() : this (
    image: MediaResources.openBookTeaGlasses,
    title: 'Brand a fun atmosphere',
    description: 'This is the first online education platform designed by '
        "world's top Professors.",
  );

  const PageContent.third() : this (
    image: MediaResources.openBookWhiteBg,
    title: 'Easy to join the Lesson',
    description: 'This is the first online education platform designed by '
        "world's top Professors.",
  );

  final String image;
  final String title;
  final String description;

  @override
  List<Object?> get props => [image, title, description];
}