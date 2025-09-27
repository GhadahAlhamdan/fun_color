class ProgressItem {
  final String image;
  final String title;
  final String subtitle;

  ProgressItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class ProgressController {
  final List<ProgressItem> items = [
    ProgressItem(
      image: 'assets/images/Activity Icons-2.png',
      title: 'Paintings',
      subtitle: '8 Levels',
    ),
    ProgressItem(
      image: 'assets/images/Activity Icons.png',
      title: 'Learning Colors',
      subtitle: '8 Levels',
    ),
  ];

  final List<String> rightSideImages = [
    'assets/images/progressbar.png',
    'assets/images/progress2.png',
  ];
}
