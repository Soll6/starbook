import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'brand_mark.dart';
import 'shell.dart';
import 'theme.dart';

Widget buildScreen(
  AppPage page,
  ValueChanged<AppPage> navigate,
  bool wide, {
  Key? key,
}) {
  final body = switch (page) {
    AppPage.home => _Home(navigate: navigate, wide: wide),
    AppPage.categories => _Categories(navigate: navigate, wide: wide),
    AppPage.results => _Results(navigate: navigate, wide: wide),
    AppPage.artist => _Artist(navigate: navigate, wide: wide),
    AppPage.quote => _Quote(navigate: navigate, wide: wide),
    AppPage.bookings => _Bookings(navigate: navigate, wide: wide),
    AppPage.confirmation => _Confirmation(navigate: navigate, wide: wide),
    AppPage.studio => _Studio(navigate: navigate, wide: wide),
    AppPage.uploadVideo => _UploadVideo(navigate: navigate, wide: wide),
    AppPage.profile => _Profile(navigate: navigate, wide: wide),
    AppPage.signIn => _SignIn(navigate: navigate),
    AppPage.plans => _Plans(navigate: navigate, wide: wide),
    AppPage.lives => _Lives(navigate: navigate, wide: wide),
    AppPage.planner => _Planner(navigate: navigate, wide: wide),
  };
  return KeyedSubtree(
    key: key,
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(wide ? 30 : 18, 18, wide ? 30 : 18, 40),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: wide ? 1220 : 760),
          child: SizedBox(width: double.infinity, child: body),
        ),
      ),
    ),
  );
}

class _VideoFeedCardData {
  const _VideoFeedCardData({
    required this.id,
    required this.category,
    required this.title,
    required this.artistName,
    required this.rating,
    required this.location,
    required this.price,
    required this.views,
    required this.duration,
    required this.thumbnailAsset,
    required this.avatarAsset,
    required this.availabilityBadge,
    this.featuredBadge,
  });

  final String id;
  final String category;
  final String title;
  final String artistName;
  final String rating;
  final String location;
  final String price;
  final String views;
  final String duration;
  final String thumbnailAsset;
  final String avatarAsset;
  final String availabilityBadge;
  final String? featuredBadge;
}

class _Home extends StatefulWidget {
  const _Home({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> {
  int _selectedFeedTab = 0;
  String _selectedCategory = 'all';

  final List<_VideoFeedCardData> _allCards = const [
    _VideoFeedCardData(
      id: 'lina',
      category: 'musique',
      title: 'Set Jazz Velours — Cocktails & Mariages',
      artistName: 'Lina & Le Trio Velvet',
      rating: '4,9 ★',
      location: 'Lyon 2e (1,8 km)',
      price: '280 €',
      views: '128 k vues',
      duration: '0:42',
      thumbnailAsset: 'thumb_jazz_16x9.jpg',
      avatarAsset: 'avatar_lina.jpg',
      availabilityBadge: 'Dispo ce sam.',
      featuredBadge: 'À la Une • 128 k vues',
    ),
    _VideoFeedCardData(
      id: 'kamel',
      category: 'magie',
      title: 'Magie Close-up de Table en Table',
      artistName: 'Kamel Magic',
      rating: '4,8 ★',
      location: 'Lyon 6e (1,2 km)',
      price: '220 €',
      views: '94 k vues',
      duration: '0:35',
      thumbnailAsset: 'artist_magic_closeup.jpg',
      avatarAsset: 'artist_magic_closeup.jpg',
      availabilityBadge: 'Dispo ce ven.',
    ),
    _VideoFeedCardData(
      id: 'theo',
      category: 'humour',
      title: 'Stand-up Sur Mesure pour Soirées Privées',
      artistName: 'Théo Delacroix',
      rating: '4,9 ★',
      location: 'Croix-Rousse (2,1 km)',
      price: '190 €',
      views: '62 k vues',
      duration: '1:15',
      thumbnailAsset: 'thumb_standup_16x9.jpg',
      avatarAsset: 'thumb_standup_16x9.jpg',
      availabilityBadge: 'Dispo sam.',
    ),
    _VideoFeedCardData(
      id: 'nora',
      category: 'danse',
      title: 'Show Chorégraphique Électro-Urbain',
      artistName: 'Nora & Collectif K',
      rating: '5,0 ★',
      location: 'Villeurbanne (2,4 km)',
      price: '350 €',
      views: '48 k vues',
      duration: '0:54',
      thumbnailAsset: 'artist_dance_urban.jpg',
      avatarAsset: 'artist_dance_urban.jpg',
      availabilityBadge: 'Dispo sam.',
    ),
  ];

  List<_VideoFeedCardData> get _filteredCards {
    if (_selectedCategory == 'all') return _allCards;
    if (_selectedCategory == 'lives') {
      return _allCards.where((c) => c.featuredBadge != null).toList();
    }
    return _allCards.where((c) => c.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // --- 1. DISCOVERY FEED TABS ("Pour toi", "Près de vous", "Tendances") ---
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: StarbookColors.surface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: StarbookColors.line),
          ),
          child: Row(
            children: [
              _buildFeedTab(0, 'Pour toi'),
              _buildFeedTab(1, 'Près de vous'),
              _buildFeedTab(2, 'Tendances'),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // --- 2. CATEGORY FILTER CHIPS (Positioned right below feed tabs!) ---
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildCategoryChip('all', 'Tout'),
              const SizedBox(width: 6),
              _buildCategoryChip('musique', 'Musique'),
              const SizedBox(width: 6),
              _buildCategoryChip('magie', 'Magie'),
              const SizedBox(width: 6),
              _buildCategoryChip('humour', 'Stand-up'),
              const SizedBox(width: 6),
              _buildCategoryChip('danse', 'Danse'),
              const SizedBox(width: 6),
              _buildCategoryChip('lives', 'Lives', isLive: true),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // --- 3. MAIN VIDEO FEED CARDS ---
        for (final cardData in _filteredCards) ...[
          _VideoCard(
            data: cardData,
            onTap: () => widget.navigate(
              cardData.category == 'lives' ? AppPage.lives : AppPage.artist,
            ),
          ),
          const SizedBox(height: 16),
        ],

        const SizedBox(height: 10),
        _Section(
          title: 'À vivre en direct',
          action: 'Rejoindre les lives',
          onTap: () => widget.navigate(AppPage.lives),
        ),
        const SizedBox(height: 11),
        _LiveStrip(onTap: () => widget.navigate(AppPage.lives)),
        const SizedBox(height: 24),
        _QuickLinks(wide: widget.wide, navigate: widget.navigate),
      ],
    );
  }

  Widget _buildFeedTab(int index, String label) {
    final active = _selectedFeedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedFeedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? StarbookColors.rose : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: active ? StarbookColors.onPrimary : StarbookColors.muted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String id, String label, {bool isLive = false}) {
    final selected = _selectedCategory == id;
    return GestureDetector(
      onTap: () {
        if (id == 'lives') {
          widget.navigate(AppPage.lives);
        } else {
          setState(() => _selectedCategory = id);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? StarbookColors.surfaceContainerHighest
              : StarbookColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isLive
                ? StarbookColors.pink.withValues(alpha: 0.6)
                : (selected ? StarbookColors.pink : StarbookColors.line),
            width: selected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLive) ...[
              const Icon(Icons.sensors_rounded, size: 14, color: StarbookColors.pink),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? StarbookColors.foreground : StarbookColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  const _VideoCard({
    required this.data,
    required this.onTap,
  });

  final _VideoFeedCardData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: StarbookColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: data.featuredBadge != null
                ? StarbookColors.pink.withValues(alpha: 0.5)
                : StarbookColors.line,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // THUMBNAIL AREA
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      color: StarbookColors.noirScene,
                      child: Image.asset(
                        'assets/images/${data.thumbnailAsset}',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: StarbookColors.surfaceContainerHighest,
                          child: const Icon(Icons.music_note_rounded, size: 40, color: StarbookColors.muted),
                        ),
                      ),
                    ),
                  ),

                  // TOP BADGES
                  Positioned(
                    top: 10,
                    left: 10,
                    right: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF006C4B),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF68FCBF),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                data.availabilityBadge,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFFE0FFEC),
                                ),
                              ),
                            ],
                          ),
                        ),

                        if (data.featuredBadge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: StarbookColors.noirScene.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: StarbookColors.pink),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.trending_up_rounded, size: 14, color: StarbookColors.pink),
                                const SizedBox(width: 4),
                                Text(
                                  data.featuredBadge!,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: StarbookColors.pink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  // DURATION BADGE
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        data.duration,
                        style: GoogleFonts.robotoMono(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: StarbookColors.foreground,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // CARD BODY
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Image.asset(
                          'assets/images/${data.avatarAsset}',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: StarbookColors.surfaceContainerHighest,
                            child: const Icon(Icons.person_rounded, size: 22, color: StarbookColors.muted),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  data.title,
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: StarbookColors.foreground,
                                    height: 1.25,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                data.price,
                                style: GoogleFonts.robotoMono(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: StarbookColors.mint,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${data.artistName} • ${data.rating} • ${data.location}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: StarbookColors.muted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.visibility_outlined, size: 14, color: StarbookColors.pink),
                              const SizedBox(width: 4),
                              Text(
                                data.views,
                                style: GoogleFonts.robotoMono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: StarbookColors.foreground,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) {
    const items = [
      _CategoryData(
        'Musique & Jazz',
        '48 talents · dès 180 €',
        'thumb_jazz_16x9.jpg',
        StarbookColors.rose,
      ),
      _CategoryData(
        'Magie & mentalisme',
        '26 talents · dès 200 €',
        'artist_magic_closeup.jpg',
        StarbookColors.lavender,
      ),
      _CategoryData(
        'Humour & stand-up',
        '19 talents · dès 190 €',
        'thumb_standup_16x9.jpg',
        StarbookColors.mint,
      ),
      _CategoryData(
        'Danse & chorégraphie',
        '31 talents · dès 250 €',
        'artist_dance_urban.jpg',
        Color(0xFFFFB66D),
      ),
      _CategoryData(
        'Arts de rue & feu',
        '17 talents · dès 240 €',
        'artist_fire_street.jpg',
        StarbookColors.rose,
      ),
      _CategoryData(
        'DJ & lounge',
        '34 talents · dès 220 €',
        'lina_cocktail_9x16.jpg',
        StarbookColors.lavender,
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('TROUVEZ VOTRE AMBIANCE'),
        const SizedBox(height: 7),
        Text('Catégories', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Des artistes singuliers pour des moments qui restent.',
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: StarbookColors.muted),
        ),
        const SizedBox(height: 16),
        const _Chips([
          'Toutes',
          'Mariage',
          'Cocktail',
          'Soirée privée',
          'Séminaire',
        ]),
        const SizedBox(height: 20),
        _Grid(
          wide: wide,
          minWidth: 220,
          children: items
              .map(
                (item) => _CategoryCard(item, () => navigate(AppPage.results)),
              )
              .toList(),
        ),
        const SizedBox(height: 22),
        _Section(
          title: 'Recommandé près de vous',
          action: 'Tout voir',
          onTap: () => navigate(AppPage.results),
        ),
        const SizedBox(height: 10),
        _ArtistRow(
          const _ArtistData(
            'Lina & Le Trio Velvet',
            'Musique & Jazz · 4,9 ★',
            '4,9',
            '280 €',
            'thumb_jazz_16x9.jpg',
          ),
          () => navigate(AppPage.artist),
        ),
      ],
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) {
    const artists = [
      _ArtistData(
        'Lina & Le Trio Velvet',
        'Jazz & soul acoustique · Lyon',
        '4,9',
        '280 €',
        'thumb_jazz_16x9.jpg',
      ),
      _ArtistData(
        'Clara & Duo Bossa',
        'Bossa nova · Caluire',
        '4,9',
        '260 €',
        'lina_duo_acoustic_9x16.jpg',
      ),
      _ArtistData(
        'Marcus & Soul Quartet',
        'Groove & standards · Lyon',
        '4,8',
        '320 €',
        'artist_jazz_stage.jpg',
      ),
      _ArtistData(
        'DJ Soren & Saxo Live',
        'Set lounge · Villeurbanne',
        '5,0',
        '350 €',
        'lina_cocktail_9x16.jpg',
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('48 ARTISTES À LYON'),
        const SizedBox(height: 7),
        Text(
          'Musique & Jazz',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 14),
        const _Chips([
          'Tous',
          'Dispo week-end',
          'Moins de 300 €',
          'Sono incluses',
        ]),
        const SizedBox(height: 17),
        Row(
          children: [
            Expanded(
              child: Text(
                'Les plus pertinents',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.tune_rounded,
              color: StarbookColors.muted,
              size: 18,
            ),
            const SizedBox(width: 6),
            Text(
              'Filtres',
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: StarbookColors.muted),
            ),
          ],
        ),
        const SizedBox(height: 11),
        if (wide)
          _Grid(
            wide: true,
            minWidth: 320,
            children: artists
                .map(
                  (artist) =>
                      _ArtistCard(artist, () => navigate(AppPage.artist)),
                )
                .toList(),
          )
        else
          ...artists.map(
            (artist) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _ArtistRow(artist, () => navigate(AppPage.artist)),
            ),
          ),
      ],
    );
  }
}

class _Artist extends StatelessWidget {
  const _Artist({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Retour aux talents', () => navigate(AppPage.results)),
      const SizedBox(height: 10),
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            _photo('artist_jazz_stage.jpg', height: wide ? 370 : 245),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.86),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 14,
              top: 14,
              child: _Tag('DISPONIBLE', StarbookColors.mint),
            ),
            Positioned(
              left: 17,
              right: 17,
              bottom: 17,
              child: Text(
                'Set Jazz Velours — Cocktails & Mariages',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      Row(
        children: [
          const _Avatar('avatar_lina.jpg', size: 48),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lina & Le Trio Velvet',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  'Jazz · Lyon · 4,9 ★ · 124 avis',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: StarbookColors.muted),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Ajouter aux favoris',
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border_rounded),
          ),
        ],
      ),
      const SizedBox(height: 19),
      _Section(
        title: 'Quelques instants de scène',
        action: 'Tout voir',
        onTap: () {},
      ),
      const SizedBox(height: 10),
      const SizedBox(height: 126, child: _VideoRail()),
      const SizedBox(height: 20),
      _Columns(
        wide: wide,
        first: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Une élégance chaleureuse, un répertoire qui rassemble.',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Le Trio Velvet revisite les grands standards jazz, soul et bossa nova. Une formation acoustique attentive au lieu, au rythme de la soirée et à vos invités.',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: StarbookColors.muted),
            ),
          ],
        ),
        second: _Price(
          '280 €',
          'à partir de',
          'Réserver avec devis IA',
          () => navigate(AppPage.quote),
        ),
      ),
    ],
  );
}

class _Quote extends StatelessWidget {
  const _Quote({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Détail de l’artiste', () => navigate(AppPage.artist)),
      const SizedBox(height: 10),
      const _Eyebrow('VOTRE ÉVÉNEMENT'),
      const SizedBox(height: 6),
      Text(
        'Assistant Devis IA',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 5),
      Text(
        'Quelques détails suffisent pour créer une proposition adaptée.',
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: StarbookColors.muted),
      ),
      const SizedBox(height: 15),
      const _Chips([
        'Mariage · 80 pers.',
        'Anniversaire · 40 pers.',
        'Afterwork · 60 pers.',
      ]),
      const SizedBox(height: 14),
      const _ChatMessage(
        'Bonjour Camille ! Pour quel type d’événement souhaitez-vous réserver le Trio Velvet ?',
        avatar: 'avatar_lina.jpg',
      ),
      const SizedBox(height: 8),
      const _ChatMessage(
        'Un mariage intimiste, le 27 juin, avec une ambiance cocktail puis dansante.',
        mine: true,
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Précisez votre événement…',
                prefixIcon: Icon(Icons.auto_awesome_rounded),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            tooltip: 'Envoyer',
            onPressed: () {},
            icon: const Icon(Icons.send_rounded),
          ),
        ],
      ),
      const SizedBox(height: 20),
      _Section(title: 'Votre proposition', action: 'Modifier', onTap: () {}),
      const SizedBox(height: 10),
      _Columns(
        wide: wide,
        first: const Column(
          children: [
            _DetailLine(
              Icons.calendar_month_rounded,
              'Date & heure',
              'Samedi 27 juin · 18h30',
            ),
            _DetailLine(Icons.groups_rounded, 'Convives', '80 personnes'),
            _DetailLine(
              Icons.location_on_outlined,
              'Lieu de la prestation',
              'Lyon · adresse à confirmer',
            ),
          ],
        ),
        second: Column(
          children: [
            const _ToggleLine(
              'Éclairage d’ambiance',
              'Ajouter au devis',
              price: '+40 €',
              initial: true,
            ),
            const SizedBox(height: 6),
            const _ToggleLine(
              'Prolongation 30 min',
              'Selon disponibilité',
              price: '+60 €',
            ),
            const SizedBox(height: 12),
            _Price(
              '304 €',
              'total estimé',
              'Confirmer & payer',
              () => navigate(AppPage.confirmation),
            ),
          ],
        ),
      ),
    ],
  );
}

class _Bookings extends StatelessWidget {
  const _Bookings({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) {
    const items = [
      _ArtistData(
        'Lina & Le Trio Velvet',
        'Confirmée · 27 juin · Mariage',
        '4,9',
        '280 €',
        'avatar_lina.jpg',
      ),
      _ArtistData(
        'Kamel Magic',
        'Devis en attente · 12 juillet',
        '4,8',
        '240 €',
        'artist_magic_closeup.jpg',
      ),
      _ArtistData(
        'Théo Delacroix',
        'Confirmée · 3 août · Soirée privée',
        '4,9',
        '190 €',
        'thumb_standup_16x9.jpg',
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('VOTRE AGENDA'),
        const SizedBox(height: 6),
        Text(
          'Mes réservations',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 13),
        const _Chips(['Toutes · 3', 'Confirmées', 'Devis IA']),
        const SizedBox(height: 14),
        _ActionBand(
          Icons.event_note_rounded,
          'Un événement avec plusieurs artistes ?',
          'Planifiez la soirée et prévoyez un artiste de secours.',
          'Ouvrir le planificateur',
          () => navigate(AppPage.planner),
        ),
        const SizedBox(height: 14),
        if (wide)
          _Grid(
            wide: true,
            minWidth: 330,
            children: items
                .map(
                  (data) =>
                      _BookingCard(data, () => navigate(AppPage.confirmation)),
                )
                .toList(),
          )
        else
          ...items.map(
            (data) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _BookingCard(data, () => navigate(AppPage.confirmation)),
            ),
          ),
      ],
    );
  }
}

class _Studio extends StatelessWidget {
  const _Studio({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const _Avatar('avatar_lina.jpg', size: 48),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Eyebrow('ESPACE ARTISTE'),
                Text(
                  'Bonjour Lina',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),
          if (wide)
            _Outline(
              'Publier une vidéo',
              Icons.video_call_rounded,
              () => navigate(AppPage.uploadVideo),
            )
          else
            IconButton.filledTonal(
              tooltip: 'Publier une vidéo',
              onPressed: () => navigate(AppPage.uploadVideo),
              icon: const Icon(Icons.video_call_rounded),
            ),
        ],
      ),
      const SizedBox(height: 17),
      _Grid(
        wide: wide,
        minWidth: 190,
        children: const [
          _Metric('À venir', '3', 'prestations'),
          _Metric('À confirmer', '2', 'demandes'),
          _Metric('En attente', '480 €', 'versés après prestation'),
        ],
      ),
      const SizedBox(height: 21),
      _Section(
        title: 'Demandes à confirmer',
        action: 'Tout voir',
        onTap: () {},
      ),
      const SizedBox(height: 10),
      _Request(
        onAccept: () => _toast(context, 'Demande acceptée'),
        onDecline: () => _toast(context, 'Demande déclinée'),
      ),
      const SizedBox(height: 20),
      _Section(
        title: 'Vos prochaines dates',
        action: 'Agenda complet',
        onTap: () => navigate(AppPage.bookings),
      ),
      const SizedBox(height: 10),
      const _CalendarStrip(),
      const SizedBox(height: 20),
      _Section(
        title: 'Vos formules vidéo',
        action: 'Gérer',
        onTap: () => navigate(AppPage.uploadVideo),
      ),
      const SizedBox(height: 10),
      const _VideoFeature(),
    ],
  );
}

class _UploadVideo extends StatelessWidget {
  const _UploadVideo({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Studio artiste', () => navigate(AppPage.studio)),
      const SizedBox(height: 10),
      const _Eyebrow('FAITES DÉCOUVRIR VOTRE UNIVERS'),
      const SizedBox(height: 6),
      Text('Nouvelle vidéo', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 5),
      Text(
        'Votre extrait apparaîtra sur votre profil et dans la découverte.',
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: StarbookColors.muted),
      ),
      const SizedBox(height: 15),
      _Columns(
        wide: wide,
        first: Column(
          children: [
            _VideoPreview('lina_cocktail_9x16.jpg'),
            const SizedBox(height: 9),
            SizedBox(
              width: double.infinity,
              child: _Outline(
                'Changer la vidéo',
                Icons.upload_rounded,
                () => _toast(context, 'Sélecteur de fichiers à connecter'),
              ),
            ),
          ],
        ),
        second: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Titre du clip',
                hintText: 'Ex. Set jazz au coucher du soleil',
              ),
            ),
            const SizedBox(height: 11),
            const _SelectField('Catégorie', 'Musique & Jazz'),
            const SizedBox(height: 11),
            const _SelectField('Formule liée', 'Set Jazz Velours · 280 €'),
            const SizedBox(height: 17),
            _Section(
              title: 'Vos formules',
              action: 'Ajouter',
              onTap: () => _toast(context, 'Nouvelle formule'),
            ),
            const _PlanRow(
              'Cocktail lounge',
              '1h30 · Trio acoustique',
              '280 €',
            ),
            const _PlanRow(
              'Soirée complète',
              '3h · Trio + sonorisation',
              '520 €',
            ),
            const SizedBox(height: 11),
            _Primary(
              'Publier & enregistrer',
              Icons.publish_rounded,
              () => _toast(context, 'Vidéo prête à publier'),
            ),
          ],
        ),
      ),
    ],
  );
}

class _Confirmation extends StatelessWidget {
  const _Confirmation({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Mes réservations', () => navigate(AppPage.bookings)),
      const SizedBox(height: 11),
      _Columns(
        wide: wide,
        first: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: StarbookColors.mint.withValues(alpha: 0.1),
                border: Border.all(
                  color: StarbookColors.mint.withValues(alpha: 0.4),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    color: StarbookColors.mint,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Réservation confirmée',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: StarbookColors.mint),
                        ),
                        Text(
                          'Votre soirée prend forme.',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: StarbookColors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 13),
            _BookingCard(
              const _ArtistData(
                'Lina & Le Trio Velvet',
                'Samedi 27 juin · 18h30',
                '4,9',
                '304 €',
                'avatar_lina.jpg',
              ),
              () {},
            ),
            const SizedBox(height: 15),
            _Section(
              title: 'Votre conversation',
              action: 'Détails',
              onTap: () {},
            ),
            const SizedBox(height: 9),
            const _Message(
              'Bonjour Lina ! Une prise 16A est juste derrière le bar intérieur. Parfait pour 18h45.',
              incoming: true,
            ),
            const SizedBox(height: 8),
            const _Message(
              'Super, merci Camille. Nous arriverons vers 18h pour installer le matériel.',
              incoming: false,
            ),
            const SizedBox(height: 10),
            const _ChatComposer(),
          ],
        ),
        second: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Un détail à partager ?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 9),
            _Outline(
              'Envoyer le code d’accès',
              Icons.key_rounded,
              () => _toast(context, 'Code d’accès partagé'),
            ),
            const SizedBox(height: 8),
            _Outline(
              'Suggérer un morceau',
              Icons.music_note_rounded,
              () => _toast(context, 'Suggestion envoyée à Lina'),
            ),
            const SizedBox(height: 15),
            _Primary(
              'Voir mes réservations',
              Icons.event_available_rounded,
              () => navigate(AppPage.bookings),
            ),
          ],
        ),
      ),
    ],
  );
}

class _Profile extends StatelessWidget {
  const _Profile({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Retour', () => navigate(AppPage.home)),
      const SizedBox(height: 11),
      Row(
        children: [
          const _Avatar('avatar_lina.jpg', size: 56),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Eyebrow('ESPACE ORGANISATEUR'),
                Text(
                  'Camille Martin',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Modifier le profil',
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      const SizedBox(height: 19),
      _Columns(
        wide: wide,
        first: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Profil public & zone',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 11),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Nom affiché aux artistes',
                hintText: 'Camille Martin',
              ),
            ),
            const SizedBox(height: 9),
            const TextField(
              decoration: InputDecoration(labelText: 'Ville', hintText: 'Lyon'),
            ),
            const SizedBox(height: 9),
            const _SelectField('Rayon de recherche', '30 km'),
            const SizedBox(height: 13),
            _Primary(
              'Enregistrer les paramètres',
              Icons.check_rounded,
              () => _toast(context, 'Paramètres enregistrés'),
            ),
          ],
        ),
        second: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Préférences', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            const _ToggleLine(
              'Notifications',
              'Messages et mises à jour de réservation',
              initial: true,
            ),
            const _ToggleLine(
              'Nouveaux talents',
              'Recommandations autour de Lyon',
              initial: true,
            ),
            const SizedBox(height: 11),
            _ActionBand(
              Icons.workspace_premium_rounded,
              'Abonnements & Boost',
              'Gratuit · Premium dès 6,99 €',
              'Découvrir',
              () => navigate(AppPage.plans),
            ),
            const SizedBox(height: 8),
            _ActionBand(
              Icons.graphic_eq_rounded,
              'Basculer vers Studio Artiste',
              '85 % des revenus reversés',
              'Ouvrir',
              () => navigate(AppPage.studio),
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: () => navigate(AppPage.signIn),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Se déconnecter'),
            ),
          ],
        ),
      ),
    ],
  );
}

class _SignIn extends StatefulWidget {
  const _SignIn({required this.navigate});
  final ValueChanged<AppPage> navigate;
  @override
  State<_SignIn> createState() => _SignInState();
}

class _SignInState extends State<_SignIn> {
  bool _signup = false;
  bool _artist = false;
  bool _obscurePassword = true;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Camille Martin');
    _emailController = TextEditingController(text: 'camille.martin@lyon-events.fr');
    _passwordController = TextEditingController(text: 'VelvetStar2026');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 410),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- BRAND IDENTITY HEADER ---
              Column(
                children: [
                  const StarbookHeroMark(size: 80, iconSize: 46),
                  const SizedBox(height: 12),
                  Text(
                    'StarBook',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: StarbookColors.foreground,
                      letterSpacing: -0.25,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Talents locaux à réserver en direct',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: StarbookColors.muted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // --- CENTERED AUTH CARD ---
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: StarbookColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: StarbookColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Connexion / Inscription Switch
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: StarbookColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: StarbookColors.line),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _signup = false),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 120),
                                padding: const EdgeInsets.symmetric(vertical: 9),
                                decoration: BoxDecoration(
                                  color: !_signup ? StarbookColors.rose : Colors.transparent,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'Connexion',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: !_signup ? StarbookColors.onPrimary : StarbookColors.muted,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _signup = true),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 120),
                                padding: const EdgeInsets.symmetric(vertical: 9),
                                decoration: BoxDecoration(
                                  color: _signup ? StarbookColors.rose : Colors.transparent,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'Inscription',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: _signup ? StarbookColors.onPrimary : StarbookColors.muted,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Role Picker (Signup Only)
                    if (_signup) ...[
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _artist = false),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 120),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: StarbookColors.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: !_artist ? StarbookColors.pink : StarbookColors.line,
                                    width: !_artist ? 1.5 : 1.0,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Organisateur',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: StarbookColors.foreground,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Réserver un talent',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: StarbookColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _artist = true),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 120),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: StarbookColors.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _artist ? StarbookColors.pink : StarbookColors.line,
                                    width: _artist ? 1.5 : 1.0,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Artiste',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: StarbookColors.foreground,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '85 % reversés',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: StarbookColors.mint,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Credentials Form
                    if (_signup) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nom complet',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: StarbookColors.muted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _nameController,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: StarbookColors.foreground,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              hintText: 'Camille Martin',
                              fillColor: StarbookColors.surfaceContainerHighest,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: StarbookColors.line),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: StarbookColors.line),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: StarbookColors.rose, width: 1.4),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Adresse e-mail',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: StarbookColors.muted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: StarbookColors.foreground,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            hintText: 'camille.martin@lyon-events.fr',
                            fillColor: StarbookColors.surfaceContainerHighest,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.line),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.line),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.rose, width: 1.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Mot de passe',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: StarbookColors.muted,
                              ),
                            ),
                            if (!_signup)
                              GestureDetector(
                                onTap: () => _toast(context, 'Lien de réinitialisation envoyé'),
                                child: Text(
                                  'Oublié ?',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: StarbookColors.pink,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: StarbookColors.foreground,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            fillColor: StarbookColors.surfaceContainerHighest,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                color: StarbookColors.muted,
                                size: 20,
                              ),
                              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.line),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.line),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: StarbookColors.rose, width: 1.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Submit Button
                    SizedBox(
                      height: 48,
                      child: FilledButton(
                        onPressed: () => _toast(
                          context,
                          _signup ? 'Compte créé avec succès' : 'Connexion réussie',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: StarbookColors.rose,
                          foregroundColor: StarbookColors.onPrimary,
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: Text(
                          _signup ? 'Créer mon compte' : 'Se connecter',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Divider
                    Row(
                      children: [
                        const Expanded(child: Divider(color: StarbookColors.line)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'ou',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: StarbookColors.muted,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider(color: StarbookColors.line)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Social buttons
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: OutlinedButton.icon(
                              onPressed: () => widget.navigate(AppPage.home),
                              icon: const Icon(Icons.account_circle_outlined, size: 18),
                              label: Text(
                                'Google',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: StarbookColors.foreground,
                                backgroundColor: StarbookColors.surfaceContainerHighest,
                                side: const BorderSide(color: StarbookColors.line),
                                shape: const StadiumBorder(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: OutlinedButton.icon(
                              onPressed: () => widget.navigate(AppPage.home),
                              icon: const Icon(Icons.phone_iphone_rounded, size: 18),
                              label: Text(
                                'Apple',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: StarbookColors.foreground,
                                backgroundColor: StarbookColors.surfaceContainerHighest,
                                side: const BorderSide(color: StarbookColors.line),
                                shape: const StadiumBorder(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- FOOTER ---
              Center(
                child: TextButton(
                  onPressed: () => widget.navigate(AppPage.home),
                  child: Text(
                    'Explorer sans compte',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: StarbookColors.muted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Plans extends StatefulWidget {
  const _Plans({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  State<_Plans> createState() => _PlansState();
}

class _PlansState extends State<_Plans> {
  bool _artist = false;
  bool _annual = true;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Profil', () => widget.navigate(AppPage.profile)),
      const SizedBox(height: 10),
      const _Eyebrow('STARBOOK PLUS'),
      const SizedBox(height: 6),
      Text(
        'Passez au niveau supérieur',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 14),
      _Segments(
        ['Organisateur', 'Artiste · 85 %'],
        _artist ? 1 : 0,
        (value) => setState(() => _artist = value == 1),
      ),
      const SizedBox(height: 9),
      _Segments(
        ['Mensuel', 'Annuel · -20 %'],
        _annual ? 1 : 0,
        (value) => setState(() => _annual = value == 1),
      ),
      const SizedBox(height: 15),
      _Grid(
        wide: widget.wide,
        minWidth: 235,
        children: [
          _PlanCard(
            'Gratuit',
            '0 €',
            'Pour découvrir les talents locaux.',
            'Formule actuelle',
            false,
            () {},
          ),
          _PlanCard(
            'Premium',
            _annual ? '5,59 €' : '6,99 €',
            'Favoris illimités et accès prioritaire.',
            'Choisir Premium',
            true,
            () => _toast(context, 'Premium sélectionné'),
          ),
          _PlanCard(
            'Pro Événements',
            _annual ? '15,99 €' : '19,99 €',
            'Pour les organisateurs réguliers.',
            'Passer à Pro',
            false,
            () => _toast(context, 'Pro Événements sélectionné'),
          ),
        ],
      ),
      const SizedBox(height: 14),
      _ActionBand(
        Icons.bolt_rounded,
        'Boost Local',
        'Mettez votre profil en avant près de chez vous.',
        'Activer · 19 €',
        () => _toast(context, 'Boost Local activé'),
      ),
      const SizedBox(height: 13),
      _ActionBand(
        Icons.handshake_outlined,
        'Programme Partenaire',
        'Monétisez les vues, pourboires et contenus réservés.',
        'Gérer depuis le Studio',
        () => widget.navigate(AppPage.studio),
      ),
    ],
  );
}

class _Lives extends StatefulWidget {
  const _Lives({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  State<_Lives> createState() => _LivesState();
}

class _LivesState extends State<_Lives> {
  int _votesLina = 128;
  int _votesKylian = 96;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Accueil', () => widget.navigate(AppPage.home)),
      const SizedBox(height: 10),
      const _Eyebrow('EN DIRECT'),
      const SizedBox(height: 6),
      Text(
        'Lives & Battles',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 13),
      _Columns(
        wide: widget.wide,
        first: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  _photo('artist_jazz_stage.jpg', height: 340),
                  const Positioned(
                    left: 12,
                    top: 12,
                    child: _Tag('● LIVE · 1,2 k', StarbookColors.pink),
                  ),
                  const Positioned(
                    left: 15,
                    right: 15,
                    bottom: 16,
                    child: Text(
                      'Lina & Quartet\nSession jazz en direct',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _Vote(
                    'Voter Lina · $_votesLina',
                    Icons.favorite_rounded,
                    () => setState(() => _votesLina++),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Vote(
                    'Voter Kylian · $_votesKylian',
                    Icons.bolt_rounded,
                    () => setState(() => _votesKylian++),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const _Chips(['+2 €', '+5 €', '+10 €', 'Louer Lina']),
          ],
        ),
        second: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chat en direct',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 9),
            const _Message(
              'Camille : Le solo de sax sur ce morceau est incroyable !',
              incoming: true,
            ),
            const SizedBox(height: 8),
            const _Message(
              'Hugo_69 : Kylian vient d’enchaîner un freeze parfait.',
              incoming: true,
            ),
            const SizedBox(height: 11),
            const _ChatComposer(),
            const SizedBox(height: 20),
            _Section(
              title: 'Prochains Battles',
              action: 'Rappel',
              onTap: () {},
            ),
            const SizedBox(height: 9),
            const _Battle(
              'artist_dance_urban.jpg',
              'Kylian Beats vs Pulse Crew',
              'Ce soir · 21h',
            ),
            const SizedBox(height: 8),
            const _Battle(
              'artist_magic_closeup.jpg',
              'Duel Magie',
              'Demain · 19h30',
            ),
          ],
        ),
      ),
    ],
  );
}

class _Planner extends StatefulWidget {
  const _Planner({required this.navigate, required this.wide});
  final ValueChanged<AppPage> navigate;
  final bool wide;
  @override
  State<_Planner> createState() => _PlannerState();
}

class _PlannerState extends State<_Planner> {
  bool _backup = true;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Back('Mes réservations', () => widget.navigate(AppPage.bookings)),
      const SizedBox(height: 10),
      const _Eyebrow('ORGANISATION DE SOIRÉE'),
      const SizedBox(height: 6),
      Text(
        'Mariage Camille & Thomas',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 5),
      Text(
        'Samedi 27 juin · 80 invités · Lyon',
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: StarbookColors.muted),
      ),
      const SizedBox(height: 19),
      _Section(
        title: 'Timeline de la soirée',
        action: 'Modifier',
        onTap: () {},
      ),
      const SizedBox(height: 9),
      const _Timeline(
        '18:30',
        'Accueil & cocktail',
        'Trio Velvet',
        'artist_jazz_stage.jpg',
        StarbookColors.rose,
      ),
      const _Timeline(
        '20:15',
        'Close-up entre les tables',
        'Sacha · 96 % de compatibilité',
        'artist_magic_closeup.jpg',
        StarbookColors.lavender,
      ),
      const _Timeline(
        '22:00',
        'Danse & final',
        'Pulse Crew · 94 %',
        'artist_dance_urban.jpg',
        StarbookColors.mint,
      ),
      if (_backup) ...[
        const SizedBox(height: 10),
        _ActionBand(
          Icons.auto_awesome_rounded,
          'Backup IA · Fuego Show',
          'Un remplacement compatible est disponible.',
          'Remplacer',
          () => setState(() => _backup = false),
        ),
      ],
      const SizedBox(height: 13),
      _Outline(
        'Simuler un imprévu',
        Icons.shuffle_rounded,
        () => setState(() => _backup = !_backup),
      ),
      const SizedBox(height: 17),
      _Columns(
        wide: widget.wide,
        first: _ActionBand(
          Icons.add_circle_outline_rounded,
          'Ajouter un artiste',
          'Complétez votre programmation.',
          'Explorer',
          () => widget.navigate(AppPage.results),
        ),
        second: _Price(
          '1 070 €',
          'multi-devis estimé',
          'Valider le multi-devis',
          () => widget.navigate(AppPage.quote),
        ),
      ),
    ],
  );
}

class _ArtistData {
  const _ArtistData(
    this.name,
    this.subtitle,
    this.rating,
    this.price,
    this.asset,
  );
  final String name, subtitle, rating, price, asset;
}

class _CategoryData {
  const _CategoryData(this.title, this.subtitle, this.asset, this.color);
  final String title, subtitle, asset;
  final Color color;
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Text(
    label,
    style: Theme.of(context).textTheme.labelSmall?.copyWith(
      color: StarbookColors.mint,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
    ),
  );
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.action,
    required this.onTap,
  });
  final String title, action;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      ),
      TextButton(onPressed: onTap, child: Text(action)),
    ],
  );
}

class _Primary extends StatelessWidget {
  const _Primary(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 46,
    child: FilledButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      style: FilledButton.styleFrom(
        backgroundColor: StarbookColors.pink,
        foregroundColor: const Color(0xFF350018),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
      ),
    ),
  );
}

class _Outline extends StatelessWidget {
  const _Outline(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 17),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      style: OutlinedButton.styleFrom(
        foregroundColor: StarbookColors.foreground,
        side: const BorderSide(color: StarbookColors.line),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
  );
}

class _Chips extends StatefulWidget {
  const _Chips(this.labels);
  final List<String> labels;
  @override
  State<_Chips> createState() => _ChipsState();
}

class _ChipsState extends State<_Chips> {
  int _selected = 0;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: widget.labels.length,
      separatorBuilder: (context, index) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final selected = index == _selected;
        return ChoiceChip(
          label: Text(widget.labels[index]),
          selected: selected,
          onSelected: (_) => setState(() => _selected = index),
          showCheckmark: false,
          labelStyle: TextStyle(
            color: selected ? StarbookColors.foreground : StarbookColors.muted,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          backgroundColor: StarbookColors.surfaceLow,
          selectedColor: StarbookColors.surfaceHigh,
          side: BorderSide(
            color: selected
                ? StarbookColors.rose.withValues(alpha: 0.7)
                : StarbookColors.line,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        );
      },
    ),
  );
}

class _Tag extends StatelessWidget {
  const _Tag(this.label, this.color);
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      border: Border.all(color: color.withValues(alpha: 0.55)),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900),
    ),
  );
}

class _Avatar extends StatelessWidget {
  const _Avatar(this.asset, {this.size = 40});
  final String asset;
  final double size;
  @override
  Widget build(BuildContext context) => ClipOval(
    child: Image.asset(
      'assets/images/$asset',
      width: size,
      height: size,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stack) => Container(
        width: size,
        height: size,
        color: StarbookColors.surfaceHigh,
        child: const Icon(Icons.person_rounded, color: StarbookColors.muted),
      ),
    ),
  );
}

Widget _photo(String asset, {double? height}) => SizedBox(
  width: double.infinity,
  height: height,
  child: Image.asset(
    'assets/images/$asset',
    fit: BoxFit.cover,
    filterQuality: FilterQuality.high,
    errorBuilder: (context, error, stack) => Container(
      color: StarbookColors.surfaceHigh,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: StarbookColors.muted,
      ),
    ),
  ),
);



class _ArtistCard extends StatelessWidget {
  const _ArtistCard(this.data, this.onTap);
  final _ArtistData data;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(10),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(aspectRatio: 1.6, child: _photo(data.asset)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 3),
                Text(
                  data.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: StarbookColors.muted),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 15,
                      color: StarbookColors.rose,
                    ),
                    Text(
                      data.rating,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const Spacer(),
                    Text(
                      'dès ${data.price}',
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _ArtistRow extends StatelessWidget {
  const _ArtistRow(this.data, this.onTap);
  final _ArtistData data;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(10),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(width: 98, height: 92, child: _photo(data.asset)),
          const SizedBox(width: 11),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: StarbookColors.muted),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: StarbookColors.rose,
                      ),
                      Text(
                        data.rating,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      const Spacer(),
                      Text(
                        'dès ${data.price}',
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 11),
            child: Icon(
              Icons.chevron_right_rounded,
              color: StarbookColors.muted,
            ),
          ),
        ],
      ),
    ),
  );
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard(this.data, this.onTap);
  final _CategoryData data;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(10),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(aspectRatio: 1.65, child: _photo(data.asset)),
              Positioned(
                left: 12,
                top: 12,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: data.color,
                  size: 20,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 3),
                Text(
                  data.subtitle,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: StarbookColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _Grid extends StatelessWidget {
  const _Grid({
    required this.wide,
    required this.minWidth,
    required this.children,
  });
  final bool wide;
  final double minWidth;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    if (!wide) {
      return Column(
        children: children
            .map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: child,
              ),
            )
            .toList(),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        crossAxisCount: (constraints.maxWidth / minWidth)
            .floor()
            .clamp(2, 4)
            .toInt(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 0.9,
        children: children,
      ),
    );
  }
}

class _Columns extends StatelessWidget {
  const _Columns({
    required this.wide,
    required this.first,
    required this.second,
  });
  final bool wide;
  final Widget first, second;
  @override
  Widget build(BuildContext context) => wide
      ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: first),
            const SizedBox(width: 20),
            Expanded(flex: 5, child: second),
          ],
        )
      : Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [first, const SizedBox(height: 17), second],
        );
}

class _QuickLink {
  const _QuickLink(this.icon, this.title, this.subtitle, this.page);
  final IconData icon;
  final String title, subtitle;
  final AppPage page;
}

class _QuickLinks extends StatelessWidget {
  const _QuickLinks({required this.wide, required this.navigate});
  final bool wide;
  final ValueChanged<AppPage> navigate;
  @override
  Widget build(BuildContext context) {
    final links = [
      _QuickLink(
        Icons.calendar_month_rounded,
        'Planifier',
        'Votre soirée dans le bon ordre',
        AppPage.planner,
      ),
      _QuickLink(
        Icons.graphic_eq_rounded,
        'Studio artiste',
        'Gérer vos prestations',
        AppPage.studio,
      ),
      _QuickLink(
        Icons.workspace_premium_rounded,
        'Abonnements',
        'Les formules StarBook',
        AppPage.plans,
      ),
    ];
    if (!wide) {
      return Column(
        children: links
            .map(
              (link) => Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: _QuickTile(link, () => navigate(link.page)),
              ),
            )
            .toList(),
      );
    }
    return Row(
      children: [
        for (var i = 0; i < links.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: _QuickTile(links[i], () => navigate(links[i].page))),
        ],
      ],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile(this.link, this.onTap);
  final _QuickLink link;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surfaceLow,
    borderRadius: BorderRadius.circular(9),
    child: ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      leading: Icon(link.icon, color: StarbookColors.mint),
      title: Text(
        link.title,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
      subtitle: Text(
        link.subtitle,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: StarbookColors.muted),
      ),
      trailing: const Icon(Icons.arrow_forward_rounded, size: 17),
      onTap: onTap,
    ),
  );
}

class _LiveStrip extends StatelessWidget {
  const _LiveStrip({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(10),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            width: 112,
            height: 86,
            child: _photo('artist_jazz_stage.jpg'),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Tag('● LIVE · 1,2 k', StarbookColors.pink),
                SizedBox(height: 6),
                Text(
                  'Lina & Quartet',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 3),
                Text(
                  'Session jazz en direct',
                  style: TextStyle(color: StarbookColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(Icons.arrow_forward_rounded, size: 18),
          ),
        ],
      ),
    ),
  );
}

class _VideoRail extends StatelessWidget {
  const _VideoRail();
  @override
  Widget build(BuildContext context) => ListView(
    scrollDirection: Axis.horizontal,
    children: const [
      _VideoThumb('lina_cocktail_9x16.jpg', 'Velours', '0:42'),
      SizedBox(width: 10),
      _VideoThumb('lina_duo_acoustic_9x16.jpg', 'Acoustique', '1:12'),
      SizedBox(width: 10),
      _VideoThumb('thumb_jazz_16x9.jpg', 'Studio', '2:18'),
    ],
  );
}

class _VideoThumb extends StatelessWidget {
  const _VideoThumb(this.asset, this.title, this.time);
  final String asset, title, time;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 154,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _photo(asset),
          const Center(
            child: Icon(
              Icons.play_circle_fill_rounded,
              color: Colors.white,
              size: 31,
            ),
          ),
          Positioned(
            left: 8,
            bottom: 7,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                shadows: [Shadow(blurRadius: 5, color: Colors.black)],
              ),
            ),
          ),
          Positioned(right: 7, top: 7, child: _Tag(time, Colors.white)),
        ],
      ),
    ),
  );
}

class _Price extends StatelessWidget {
  const _Price(this.price, this.caption, this.action, this.onTap);
  final String price, caption, action;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: StarbookColors.surface,
      border: Border.all(color: StarbookColors.line),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          caption.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: StarbookColors.muted,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          price,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 11),
        SizedBox(
          width: double.infinity,
          child: _Primary(action, Icons.auto_awesome_rounded, onTap),
        ),
      ],
    ),
  );
}

class _Back extends StatelessWidget {
  const _Back(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: TextButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.arrow_back_rounded, size: 17),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: StarbookColors.muted,
        padding: EdgeInsets.zero,
      ),
    ),
  );
}

class _ActionBand extends StatelessWidget {
  const _ActionBand(
    this.icon,
    this.title,
    this.subtitle,
    this.action,
    this.onTap,
  );
  final IconData icon;
  final String title, subtitle, action;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(9),
    child: InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            Icon(icon, color: StarbookColors.mint, size: 21),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: StarbookColors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_rounded,
              color: StarbookColors.rose,
              size: 18,
            ),
          ],
        ),
      ),
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value, this.caption);
  final String label, value, caption;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: StarbookColors.surface,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: StarbookColors.muted),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 2),
        Text(
          caption,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: StarbookColors.muted),
        ),
      ],
    ),
  );
}

class _Request extends StatelessWidget {
  const _Request({required this.onAccept, required this.onDecline});
  final VoidCallback onAccept, onDecline;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: StarbookColors.surface,
      border: Border.all(color: StarbookColors.line),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      children: [
        Row(
          children: [
            const _Avatar('avatar_lina.jpg', size: 42),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cocktail de mariage',
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '27 juin · 80 personnes · 480 €',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: StarbookColors.muted),
                  ),
                ],
              ),
            ),
            const _Tag('À CONFIRMER', StarbookColors.lavender),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _Outline('Décliner', Icons.close_rounded, onDecline),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _Primary('Accepter', Icons.check_rounded, onAccept),
            ),
          ],
        ),
      ],
    ),
  );
}

class _CalendarStrip extends StatelessWidget {
  const _CalendarStrip();
  @override
  Widget build(BuildContext context) => Row(
    children: const [
      Expanded(child: _CalendarDay('SAM', '27', 'Velours')),
      SizedBox(width: 8),
      Expanded(child: _CalendarDay('DIM', '28', 'Libre')),
      SizedBox(width: 8),
      Expanded(child: _CalendarDay('VEN', '02', 'Cocktail')),
    ],
  );
}

class _CalendarDay extends StatelessWidget {
  const _CalendarDay(this.day, this.date, this.title);
  final String day, date, title;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(
      color: StarbookColors.surface,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          day,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: StarbookColors.muted,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(date, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 3),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: title == 'Libre'
                ? StarbookColors.muted
                : StarbookColors.mint,
          ),
        ),
      ],
    ),
  );
}

class _VideoFeature extends StatelessWidget {
  const _VideoFeature();
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 94,
          height: 74,
          child: _photo('lina_cocktail_9x16.jpg'),
        ),
      ),
      const SizedBox(width: 11),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cocktail lounge',
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              'Nouvel extrait · 0:42',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: StarbookColors.muted),
            ),
          ],
        ),
      ),
      const Icon(Icons.chevron_right_rounded, color: StarbookColors.muted),
    ],
  );
}

class _SelectField extends StatelessWidget {
  const _SelectField(this.label, this.value);
  final String label, value;
  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: InputDecoration(labelText: label),
    child: Row(
      children: [
        Expanded(child: Text(value)),
        const Icon(Icons.expand_more_rounded, color: StarbookColors.muted),
      ],
    ),
  );
}

class _DetailLine extends StatelessWidget {
  const _DetailLine(this.icon, this.title, this.value);

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: StarbookColors.mint),
    title: Text(title, style: Theme.of(context).textTheme.titleSmall),
    subtitle: Text(
      value,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: StarbookColors.muted),
    ),
  );
}

class _PlanRow extends StatelessWidget {
  const _PlanRow(this.title, this.detail, this.price);
  final String title, detail, price;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      children: [
        const Icon(
          Icons.music_note_rounded,
          color: StarbookColors.mint,
          size: 19,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              Text(
                detail,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: StarbookColors.muted),
              ),
            ],
          ),
        ),
        Text(
          price,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
      ],
    ),
  );
}

class _BookingCard extends StatelessWidget {
  const _BookingCard(this.data, this.onTap);
  final _ArtistData data;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: StarbookColors.surface,
    borderRadius: BorderRadius.circular(10),
    child: InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            _Avatar(data.asset, size: 46),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: StarbookColors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  data.price,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 3),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: StarbookColors.muted,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _Message extends StatelessWidget {
  const _Message(this.text, {required this.incoming});
  final String text;
  final bool incoming;
  @override
  Widget build(BuildContext context) => Align(
    alignment: incoming ? Alignment.centerLeft : Alignment.centerRight,
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.72,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: incoming
              ? StarbookColors.surfaceHigh
              : StarbookColors.pink.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
        ),
      ),
    ),
  );
}

class _ChatMessage extends StatelessWidget {
  const _ChatMessage(this.text, {this.avatar, this.mine = false});
  final String text;
  final String? avatar;
  final bool mine;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: mine ? MainAxisAlignment.end : MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      if (!mine && avatar != null) ...[
        _Avatar(avatar!, size: 30),
        const SizedBox(width: 8),
      ],
      Flexible(
        child: Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: mine
                ? StarbookColors.pink.withValues(alpha: 0.17)
                : StarbookColors.surface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
          ),
        ),
      ),
    ],
  );
}

class _ChatComposer extends StatelessWidget {
  const _ChatComposer();
  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Expanded(
        child: TextField(
          decoration: InputDecoration(hintText: 'Écrire un message…'),
        ),
      ),
      const SizedBox(width: 8),
      IconButton.filled(
        tooltip: 'Envoyer',
        onPressed: () {},
        icon: const Icon(Icons.send_rounded, size: 18),
      ),
    ],
  );
}

class _ToggleLine extends StatefulWidget {
  const _ToggleLine(
    this.title,
    this.subtitle, {
    this.price,
    this.initial = false,
  });
  final String title, subtitle;
  final String? price;
  final bool initial;
  @override
  State<_ToggleLine> createState() => _ToggleLineState();
}

class _ToggleLineState extends State<_ToggleLine> {
  late bool _value = widget.initial;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              widget.subtitle,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: StarbookColors.muted),
            ),
          ],
        ),
      ),
      if (widget.price != null) ...[
        Text(widget.price!, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(width: 5),
      ],
      Switch(
        value: _value,
        onChanged: (value) => setState(() => _value = value),
        activeThumbColor: StarbookColors.mint,
      ),
    ],
  );
}

class _Segments extends StatelessWidget {
  const _Segments(this.labels, this.selected, this.onChanged);
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;
  @override
  Widget build(BuildContext context) => SegmentedButton<int>(
    segments: [
      for (var i = 0; i < labels.length; i++)
        ButtonSegment(
          value: i,
          label: Text(labels[i], maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
    ],
    selected: {selected},
    onSelectionChanged: (selection) => onChanged(selection.first),
    showSelectedIcon: false,
    style: SegmentedButton.styleFrom(
      foregroundColor: StarbookColors.foreground,
      selectedForegroundColor: StarbookColors.rose,
      selectedBackgroundColor: StarbookColors.surfaceHigh,
      side: const BorderSide(color: StarbookColors.line),
      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
    ),
  );
}

class _PlanCard extends StatelessWidget {
  const _PlanCard(
    this.title,
    this.price,
    this.description,
    this.action,
    this.highlighted,
    this.onTap,
  );
  final String title, price, description, action;
  final bool highlighted;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: highlighted ? StarbookColors.surfaceHigh : StarbookColors.surface,
      border: Border.all(
        color: highlighted
            ? StarbookColors.rose.withValues(alpha: 0.65)
            : StarbookColors.line,
      ),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (highlighted) const _Tag('LE PLUS CHOISI', StarbookColors.rose),
        if (highlighted) const SizedBox(height: 8),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 7),
        Text(
          price,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 5),
        Text(
          description,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: StarbookColors.muted),
        ),
        const SizedBox(height: 13),
        SizedBox(
          width: double.infinity,
          child: highlighted
              ? _Primary(action, Icons.arrow_forward_rounded, onTap)
              : _Outline(action, Icons.check_rounded, onTap),
        ),
      ],
    ),
  );
}

class _Vote extends StatelessWidget {
  const _Vote(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 42,
    child: FilledButton.tonalIcon(
      onPressed: onTap,
      icon: Icon(icon, size: 17),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      style: FilledButton.styleFrom(
        backgroundColor: StarbookColors.surfaceHigh,
        foregroundColor: StarbookColors.rose,
      ),
    ),
  );
}

class _Battle extends StatelessWidget {
  const _Battle(this.asset, this.title, this.date);
  final String asset, title, date;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: SizedBox(width: 46, height: 46, child: _photo(asset)),
      ),
      const SizedBox(width: 9),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              date,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: StarbookColors.muted),
            ),
          ],
        ),
      ),
      IconButton(
        tooltip: 'Rappel',
        onPressed: () {},
        icon: const Icon(Icons.notifications_none_rounded, size: 20),
      ),
    ],
  );
}

class _Timeline extends StatelessWidget {
  const _Timeline(this.time, this.title, this.artist, this.asset, this.color);
  final String time, title, artist, asset;
  final Color color;
  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 58,
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Text(
              time,
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
        ),
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(top: 16),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            Expanded(child: Container(width: 1, color: StarbookColors.line)),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: StarbookColors.surface,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: SizedBox(width: 58, height: 54, child: _photo(asset)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        artist,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: StarbookColors.muted),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Remplacer',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz_rounded,
                    color: StarbookColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _VideoPreview extends StatelessWidget {
  const _VideoPreview(this.asset);
  final String asset;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: AspectRatio(
      aspectRatio: 0.82,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _photo(asset),
          const Center(
            child: Icon(
              Icons.play_circle_fill_rounded,
              color: Colors.white,
              size: 46,
            ),
          ),
          const Positioned(
            left: 12,
            top: 12,
            child: _Tag('APERÇU', StarbookColors.rose),
          ),
        ],
      ),
    ),
  );
}

void _toast(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
