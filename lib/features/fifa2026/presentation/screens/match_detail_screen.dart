import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/cached_image.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../providers/match_detail_provider.dart';
import '../widgets/events_timeline.dart';
import '../widgets/lineup_widget.dart';
import '../widgets/statistics_table.dart';

class MatchDetailScreen extends StatefulWidget {
  final int fixtureId;
  final String homeTeam;
  final String awayTeam;
  final String leagueName;

  const MatchDetailScreen({
    super.key,
    required this.fixtureId,
    required this.homeTeam,
    required this.awayTeam,
    required this.leagueName,
  });

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  WebViewController? _streamController;
  bool _isStreamLoading = true;
  bool _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchDetailProvider>().loadMatchDetail(widget.fixtureId);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _loadStream(String url) {
    setState(() => _isStreamLoading = true);
    _streamController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.background)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => setState(() => _isStreamLoading = false),
          onWebResourceError: (_) => setState(() => _isStreamLoading = false),
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  void _toggleFullScreen() {
    setState(() => _isFullScreen = !_isFullScreen);
    if (_isFullScreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: '${widget.homeTeam} vs ${widget.awayTeam}',
      body: Consumer<MatchDetailProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: LoadingIndicator());
          }

          final match = provider.matchDetail;
          if (match == null) {
            return const Center(
              child: Text('Match not found', style: TextStyle(color: AppColors.textMuted)),
            );
          }

          return Column(
            children: [
              _buildScoreHeader(match, provider),
              if (provider.viewMode == ViewMode.live && provider.streamSources.isNotEmpty)
                _buildStreamPlayer(provider),
              if (provider.viewMode == ViewMode.highlights && provider.highlightSources.isNotEmpty)
                _buildHighlightsPlayer(provider),
              if (provider.streamSources.isNotEmpty || provider.highlightSources.isNotEmpty)
                _buildModeToggle(provider),
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Summary'),
                  Tab(text: 'Lineups'),
                  Tab(text: 'Events'),
                  Tab(text: 'Stats'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildSummaryTab(match, provider),
                    LineupWidget(lineups: provider.lineups),
                    EventsTimeline(events: provider.events),
                    StatisticsTable(statistics: provider.statistics),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildScoreHeader(match, MatchDetailProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.fifaBlue.withOpacity(0.3),
            AppColors.fifaRed.withOpacity(0.2),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          if (match.isLive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppColors.live.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PulsingDot(),
                  const SizedBox(width: 6),
                  Text(
                    "LIVE ${match.elapsed ?? 0}'",
                    style: const TextStyle(
                      color: AppColors.live,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          if (match.isFinished)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppColors.finished.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'FULL TIME',
                style: TextStyle(
                  color: AppColors.finished,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTeamColumn(match.homeTeam, match.homeLogo, match.homeGoals),
              Text(
                match.homeGoals != null && match.awayGoals != null
                    ? '${match.homeGoals} - ${match.awayGoals}'
                    : 'VS',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              _buildTeamColumn(match.awayTeam, match.awayLogo, match.awayGoals),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            DateFormatter.formatFullDate(match.date),
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
          ),
          if (match.venue != null)
            Text(
              match.venue!,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
        ],
      ),
    );
  }

  Widget _buildTeamColumn(String name, String logo, int? goals) {
    return Column(
      children: [
        CachedTeamLogo(url: logo, size: 56),
        const SizedBox(height: 8),
        SizedBox(
          width: 100,
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildStreamPlayer(MatchDetailProvider provider) {
    final source = provider.selectedStream;
    if (source == null) return const SizedBox.shrink();

    if (_streamController == null || _isStreamLoading) {
      _loadStream(source.url);
    }

    return GestureDetector(
      onTap: _toggleFullScreen,
      child: Container(
        height: _isFullScreen ? double.infinity : 220,
        color: AppColors.background,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_streamController != null)
              WebViewWidget(controller: _streamController!),
            if (_isStreamLoading)
              Container(
                color: AppColors.background,
                child: const Center(
                  child: LoadingIndicator(),
                ),
              ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.live,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      source.quality,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightsPlayer(MatchDetailProvider provider) {
    final source = provider.highlightSources.isNotEmpty ? provider.highlightSources.first : null;
    if (source == null) return const SizedBox.shrink();

    return Container(
      height: 220,
      color: AppColors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          WebViewWidget(
            controller: WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..loadRequest(Uri.parse(source.url)),
          ),
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'HIGHLIGHTS',
                style: TextStyle(color: AppColors.fifaGold, fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeToggle(MatchDetailProvider provider) {
    final match = provider.matchDetail;
    if (match == null || !match.isLive) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ModeButton(
              label: AppStrings.streams,
              icon: Icons.videocam,
              isActive: provider.viewMode == ViewMode.live,
              onTap: () => provider.switchViewMode(ViewMode.live),
            ),
          ),
          Expanded(
            child: _ModeButton(
              label: AppStrings.highlights,
              icon: Icons.play_circle,
              isActive: provider.viewMode == ViewMode.highlights,
              onTap: () => provider.switchViewMode(ViewMode.highlights),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryTab(match, MatchDetailProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (match.referee != null)
            _buildInfoRow('Referee', match.referee!),
          if (match.round != null)
            _buildInfoRow('Round', match.round!),
          const SizedBox(height: 16),
          if (provider.events.isNotEmpty) ...[
            const Text(
              'Match Timeline',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            EventsTimeline(events: provider.events.take(5).toList(), compact: true),
          ],
          if (match.isFinished) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.fifaGold.withOpacity(0.2),
                    AppColors.fifaGold.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.fifaGold.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.fifaGold, size: 32),
                  const SizedBox(height: 8),
                  const Text(
                    'Match Complete',
                    style: TextStyle(
                      color: AppColors.fifaGold,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Full Time: ${match.homeGoals} - ${match.awayGoals}',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(color: AppColors.textMuted, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _ModeButton({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: isActive ? Colors.white : AppColors.textMuted),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : AppColors.textMuted,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: AppColors.live,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
