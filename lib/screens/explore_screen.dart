import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/inputs/goal_inputs.dart';

/// Écran d'exploration pour découvrir de nouveaux matchs et articles
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Article> _articles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadArticles();
  }

  Future<void> _loadArticles() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _articles = [
        Article(
          id: '1',
          title: 'PSG remporte la Ligue 1',
          description: 'Paris Saint-Germain confirme sa domination',
          content: 'Lorem ipsum dolor sit amet...',
          imageUrl: 'https://via.placeholder.com/375x200',
          author: 'John Doe',
          publishedAt: DateTime.now(),
          tags: ['Football', 'Ligue 1', 'PSG'],
        ),
        Article(
          id: '2',
          title: 'Manchester City en quart de finale',
          description: 'City avance dans la Ligue des Champions',
          content: 'Lorem ipsum dolor sit amet...',
          imageUrl: 'https://via.placeholder.com/375x200',
          author: 'Jane Smith',
          publishedAt: DateTime.now(),
          tags: ['Football', 'Premier League', 'Champions League'],
        ),
      ];
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorer'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.all(Spacing.md),
                    child: GoalSearchField(
                      controller: _searchController,
                      hintText: 'Rechercher équipes, joueurs...',
                      onChanged: (value) {
                        setState(() {});
                      },
                      onClear: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
                  ),

                  // Trending Section
                  Padding(
                    padding: const EdgeInsets.all(Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'En tendance',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: Spacing.md),
                        SizedBox(
                          height: 200,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _TrendingCard(
                                title: 'Ligue 1',
                                subtitle: '20 équipes',
                                icon: Icons.sports_soccer,
                                color: GoalTheme.primaryColor,
                              ),
                              _TrendingCard(
                                title: 'Premier League',
                                subtitle: '20 équipes',
                                icon: Icons.sports_soccer,
                                color: GoalTheme.accentOrange,
                              ),
                              _TrendingCard(
                                title: 'La Liga',
                                subtitle: '20 équipes',
                                icon: Icons.sports_soccer,
                                color: GoalTheme.accentRed,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Articles Section
                  Padding(
                    padding: const EdgeInsets.all(Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Articles récents',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: Spacing.md),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _articles.length,
                          itemBuilder: (context, index) {
                            final article = _articles[index];
                            return _ArticleCard(article: article);
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),
                ],
              ),
            ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _TrendingCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: Spacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(Radii.lg),
          child: Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: GoalTheme.white,
                  size: 32,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: GoalTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: GoalTheme.white.withOpacity(0.7),
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final Article article;

  const _ArticleCard({required this.article});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (article.imageUrl != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(Radii.md),
                topRight: Radius.circular(Radii.md),
              ),
              child: Image.network(
                article.imageUrl!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 200,
                  color: GoalTheme.lightGrey,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: Spacing.sm),
                Text(
                  article.description,
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: Spacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      article.author,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: GoalTheme.textMedium,
                          ),
                    ),
                    Wrap(
                      spacing: Spacing.xs,
                      children: article.tags.take(2).map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Spacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: GoalTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(Radii.xs),
                          ),
                          child: Text(
                            tag,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: GoalTheme.primaryColor,
                                  fontSize: 10,
                                ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
