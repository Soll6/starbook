import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'brand_mark.dart';
import 'screens.dart';
import 'theme.dart';

enum AppPage {
  home,
  categories,
  results,
  artist,
  quote,
  bookings,
  confirmation,
  studio,
  uploadVideo,
  profile,
  signIn,
  plans,
  lives,
  planner,
}

extension AppPageDetails on AppPage {
  String get label => switch (this) {
    AppPage.home => 'Accueil',
    AppPage.categories => 'Catégories',
    AppPage.results => 'Résultats jazz',
    AppPage.artist => 'Détail artiste',
    AppPage.quote => 'Devis IA',
    AppPage.bookings => 'Réservations',
    AppPage.confirmation => 'Confirmation & messages',
    AppPage.studio => 'Studio artiste',
    AppPage.uploadVideo => 'Publication vidéo',
    AppPage.profile => 'Profil & paramètres',
    AppPage.signIn => 'Connexion',
    AppPage.plans => 'Abonnements',
    AppPage.lives => 'Lives & battles',
    AppPage.planner => 'Planificateur',
  };

  IconData get icon => switch (this) {
    AppPage.home => Icons.home_rounded,
    AppPage.categories => Icons.grid_view_rounded,
    AppPage.results => Icons.search_rounded,
    AppPage.artist => Icons.mic_rounded,
    AppPage.quote => Icons.auto_awesome_rounded,
    AppPage.bookings => Icons.event_available_rounded,
    AppPage.confirmation => Icons.mark_chat_read_rounded,
    AppPage.studio => Icons.graphic_eq_rounded,
    AppPage.uploadVideo => Icons.video_call_rounded,
    AppPage.profile => Icons.person_rounded,
    AppPage.signIn => Icons.login_rounded,
    AppPage.plans => Icons.workspace_premium_rounded,
    AppPage.lives => Icons.sensors_rounded,
    AppPage.planner => Icons.calendar_month_rounded,
  };
}

const _allPages = AppPage.values;
const _bottomPages = [
  AppPage.home,
  AppPage.categories,
  AppPage.quote,
  AppPage.planner,
  AppPage.profile,
];
const _bottomLabels = ['Accueil', 'Catégories', 'Devis IA', 'Agenda', 'Profil'];

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  AppPage _page = AppPage.signIn;

  void _navigate(AppPage page) {
    setState(() => _page = page);
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
  }

  int get _bottomIndex {
    if (_bottomPages.contains(_page)) return _bottomPages.indexOf(_page);
    return switch (_page) {
      AppPage.results || AppPage.artist => 1,
      AppPage.quote || AppPage.confirmation => 2,
      AppPage.bookings ||
      AppPage.studio ||
      AppPage.uploadVideo ||
      AppPage.lives => 3,
      AppPage.signIn || AppPage.plans => 4,
      _ => 0,
    };
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final desktop = constraints.maxWidth >= 1000;
      if (desktop && (_scaffoldKey.currentState?.isDrawerOpen ?? false)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
            Navigator.of(context).pop();
          }
        });
      }
      if (_page == AppPage.signIn) {
        return Scaffold(
          body: SafeArea(
            child: buildScreen(_page, _navigate, desktop, key: ValueKey(_page)),
          ),
        );
      }
      return desktop ? _desktopLayout() : _mobileLayout();
    },
  );

  Widget _desktopLayout() => Scaffold(
    body: SafeArea(
      child: Row(
        children: [
          SizedBox(
            width: 250,
            child: _PageMenu(
              current: _page,
              onSelect: _navigate,
              desktop: true,
            ),
          ),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(
            child: Column(
              children: [
                _DesktopHeader(
                  page: _page,
                  onSearch: () => _navigate(AppPage.results),
                  onQuote: () => _navigate(AppPage.quote),
                  onProfile: () => _navigate(AppPage.profile),
                  onOrganizerMode: (isOrganizer) {
                    if (isOrganizer) {
                      _navigate(AppPage.planner);
                    } else {
                      _navigate(AppPage.home);
                    }
                  },
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: buildScreen(
                      _page,
                      _navigate,
                      true,
                      key: ValueKey(_page),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _mobileLayout() => Scaffold(
    key: _scaffoldKey,
    drawer: Drawer(
      backgroundColor: StarbookColors.background,
      child: _PageMenu(current: _page, onSelect: _navigate),
    ),
    body: SafeArea(
      child: Column(
        children: [
          _MobileHeader(
            onSearch: () => _navigate(AppPage.results),
            onQuote: () => _navigate(AppPage.quote),
            onProfile: () => _navigate(AppPage.profile),
            onOrganizerMode: (isOrganizer) {
              if (isOrganizer) _navigate(AppPage.planner);
            },
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: buildScreen(_page, _navigate, false, key: ValueKey(_page)),
            ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: NavigationBar(
      height: 72,
      selectedIndex: _bottomIndex,
      onDestinationSelected: (index) => _navigate(_bottomPages[index]),
      backgroundColor: StarbookColors.surfaceLow,
      indicatorColor: StarbookColors.pink.withValues(alpha: 0.16),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: List.generate(_bottomPages.length, (index) {
        final page = _bottomPages[index];
        return NavigationDestination(
          icon: Icon(page.icon, size: 20),
          selectedIcon: Icon(page.icon, size: 20, color: StarbookColors.rose),
          label: _bottomLabels[index],
        );
      }),
    ),
  );
}

class _PageMenu extends StatelessWidget {
  const _PageMenu({
    required this.current,
    required this.onSelect,
    this.desktop = false,
  });
  final AppPage current;
  final ValueChanged<AppPage> onSelect;
  final bool desktop;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.fromLTRB(20, desktop ? 22 : 34, 20, 22),
        child: Row(
          children: [
            const StarbookMark(boxed: true),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'STARBOOK',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.8),
              ),
            ),
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 10),
        child: Text(
          'EXPLORER',
          style: TextStyle(
            color: StarbookColors.muted,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
          itemCount: _allPages.length,
          itemBuilder: (context, index) {
            final page = _allPages[index];
            final selected = page == current;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: ListTile(
                dense: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                selected: selected,
                selectedTileColor: StarbookColors.surfaceHigh,
                leading: Icon(
                  page.icon,
                  size: 19,
                  color: selected ? StarbookColors.rose : StarbookColors.muted,
                ),
                title: Text(
                  page.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected
                        ? StarbookColors.foreground
                        : StarbookColors.muted,
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                onTap: () => onSelect(page),
              ),
            );
          },
        ),
      ),
      if (desktop)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
          child: Text(
            'Talents locaux, scènes ouvertes',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: StarbookColors.muted),
          ),
        ),
    ],
  );
}

class _MobileHeader extends StatefulWidget {
  const _MobileHeader({
    required this.onSearch,
    required this.onQuote,
    required this.onProfile,
    required this.onOrganizerMode,
  });

  final VoidCallback onSearch;
  final VoidCallback onQuote;
  final VoidCallback onProfile;
  final ValueChanged<bool> onOrganizerMode;

  @override
  State<_MobileHeader> createState() => _MobileHeaderState();
}

class _MobileHeaderState extends State<_MobileHeader> {
  bool _isOrganizer = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: const BoxDecoration(
        color: StarbookColors.background,
        border: Border(
          bottom: BorderSide(color: StarbookColors.line),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 1: Brand mark + Mode switch
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const StarbookMark(boxed: true),
                  const SizedBox(width: 8),
                  Text(
                    'StarBook',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: StarbookColors.foreground,
                    ),
                  ),
                ],
              ),
              // Mode Switcher: Découverte / Organisateur
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: StarbookColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: StarbookColors.line),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() => _isOrganizer = false);
                        widget.onOrganizerMode(false);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: !_isOrganizer ? StarbookColors.surfaceHigh : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.play_circle_fill_rounded,
                              size: 13,
                              color: !_isOrganizer ? StarbookColors.rose : StarbookColors.muted,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Découverte',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: !_isOrganizer ? StarbookColors.foreground : StarbookColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() => _isOrganizer = true);
                        widget.onOrganizerMode(true);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _isOrganizer ? StarbookColors.surfaceHigh : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.event_available_rounded,
                              size: 13,
                              color: _isOrganizer ? StarbookColors.rose : StarbookColors.muted,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Organisateur',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: _isOrganizer ? StarbookColors.foreground : StarbookColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Row 2: Search + AI Quick Entry + Profile
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: widget.onSearch,
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: StarbookColors.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: StarbookColors.line),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, size: 18, color: StarbookColors.muted),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Artiste, style ou ville...',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: StarbookColors.muted,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // AI Quick Entry Button
              GestureDetector(
                onTap: widget.onQuote,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: Color(0xFF006C4B), // secondary-container
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    size: 18,
                    color: Color(0xFFE0FFEC),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Profile Avatar Button
              GestureDetector(
                onTap: widget.onProfile,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: StarbookColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                    border: Border.all(color: StarbookColors.pink.withValues(alpha: 0.7), width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'CM',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: StarbookColors.foreground,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DesktopHeader extends StatefulWidget {
  const _DesktopHeader({
    super.key,
    required this.page,
    required this.onSearch,
    required this.onQuote,
    required this.onProfile,
    required this.onOrganizerMode,
  });

  final AppPage page;
  final VoidCallback onSearch;
  final VoidCallback onQuote;
  final VoidCallback onProfile;
  final ValueChanged<bool> onOrganizerMode;

  @override
  State<_DesktopHeader> createState() => _DesktopHeaderState();
}

class _DesktopHeaderState extends State<_DesktopHeader> {
  bool _isOrganizer = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Row(
          children: [
            Text(widget.page.label, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(width: 20),
            // Mode Switcher: Découverte / Organisateur
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: StarbookColors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: StarbookColors.line),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() => _isOrganizer = false);
                      widget.onOrganizerMode(false);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: !_isOrganizer ? StarbookColors.surfaceHigh : Colors.transparent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.play_circle_fill_rounded,
                            size: 15,
                            color: !_isOrganizer ? StarbookColors.rose : StarbookColors.muted,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Découverte',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: !_isOrganizer ? StarbookColors.foreground : StarbookColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => _isOrganizer = true);
                      widget.onOrganizerMode(true);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: _isOrganizer ? StarbookColors.surfaceHigh : Colors.transparent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.event_available_rounded,
                            size: 15,
                            color: _isOrganizer ? StarbookColors.rose : StarbookColors.muted,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Organisateur',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _isOrganizer ? StarbookColors.foreground : StarbookColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 270,
              height: 42,
              child: TextField(
                onTap: widget.onSearch,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: 'Artiste, style, ville…',
                  prefixIcon: Icon(Icons.search_rounded, size: 19),
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
            const SizedBox(width: 14),
            IconButton(
              tooltip: 'Devis IA',
              onPressed: widget.onQuote,
              icon: const Icon(Icons.auto_awesome_rounded, color: StarbookColors.mint),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'Profil',
              onPressed: widget.onProfile,
              icon: const Icon(Icons.account_circle_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
