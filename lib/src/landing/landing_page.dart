import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  // Neon Lime Color from the image
  static const Color kNeonLime = Color(0xFFCCFF00);
  static const Color kDarkBg = Color(0xFF050505);
  static const Color kCardBg = Color(0xFF111111);

  @override
  Widget build(BuildContext context) {
    // Force dark theme for landing page to match image
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kDarkBg,
        colorScheme: const ColorScheme.dark(
          primary: kNeonLime,
          surface: kCardBg,
          onSurface: Colors.white,
        ),
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
      ),
      child: const Scaffold(backgroundColor: kDarkBg, body: LandingContent()),
    );
  }
}

class LandingContent extends StatefulWidget {
  const LandingContent({super.key});

  @override
  State<LandingContent> createState() => _LandingContentState();
}

class _LandingContentState extends State<LandingContent> {
  final ScrollController _scrollController = ScrollController();
  bool _templatesVisible = false;
  bool _cardsVisible = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final screenHeight = MediaQuery.of(context).size.height;

    // Trigger templates section
    if (!_templatesVisible && _scrollController.offset > screenHeight * 0.5) {
      setState(() {
        _templatesVisible = true;
      });
    }

    // Trigger cards section
    if (!_cardsVisible && _scrollController.offset > screenHeight * 1.5) {
      setState(() {
        _cardsVisible = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        children: [
          _buildHeroSection(context, isDesktop),
          _buildProposalTemplates(context, isDesktop),
          _buildInfiniteMarquee(context, isDesktop),
          _buildHowItWorks(context, isDesktop),
          _buildUseCases(context, isDesktop),
          _buildPricing(context, isDesktop),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isDesktop) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Background Circles
          const Positioned.fill(child: HeroBackground()),

          // Navbar (Absolute Top)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildNavbar(context, isDesktop),
          ),

          // Main Content
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 100 : 24,
              vertical: 80,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: LandingPage.kNeonLime.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: LandingPage.kNeonLime.withValues(alpha: 0.2),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.all_inclusive,
                        color: LandingPage.kNeonLime,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "AI-Enhanced Creativity",
                        style: TextStyle(
                          color: LandingPage.kNeonLime,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn().moveY(begin: 20, end: 0),
                const SizedBox(height: 32),

                // Headline
                Text(
                  "Supercharge Your Content\nWith AI-Powered Copywriting",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: isDesktop ? 72 : 42,
                    height: 1.1,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(delay: 200.ms).moveY(begin: 20, end: 0),

                const SizedBox(height: 24),

                // Subheadline
                SizedBox(
                  width: 700,
                  child: Text(
                    "Create compelling, high-converting copy in seconds. Harness the power of AI to craft engaging content that drives results.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: Colors.grey[400],
                      height: 1.6,
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms).moveY(begin: 20, end: 0),

                const SizedBox(height: 48),

                // CTA
                FilledButton(
                  onPressed: () => context.go('/templates'),
                  style: FilledButton.styleFrom(
                    backgroundColor: LandingPage.kNeonLime,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 24,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    elevation: 10,
                    shadowColor: LandingPage.kNeonLime.withValues(alpha: 0.4),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Try It Free",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ).animate().scale(delay: 600.ms, curve: Curves.elasticOut),
              ],
            ),
          ),

          // Floating Elements (Desktop Only)
          if (isDesktop) ...[
            // Top Right

            // Bottom Left
            Positioned(
              bottom: 60,
              left: 50,
              child: const GlassCard(
                icon: Icons.edit_note,
                title: "AI Writing\nPrecision",
                subtitle: "Crafted to Perfection",
              ).animate().fadeIn(delay: 1000.ms).moveX(begin: -50, end: 0),
            ),
            // Bottom Right
            Positioned(
              bottom: 60,
              right: 50,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      height: 40,
                      child: Stack(
                        children: [
                          for (int i = 0; i < 3; i++)
                            Positioned(
                              left: i * 25.0,
                              child: const CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Color(0xFF424242),
                                  child: Icon(
                                    Icons.person,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Trusted By Over",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Text(
                          "10,000 Creators",
                          style: TextStyle(
                            color: LandingPage.kNeonLime,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 1200.ms).moveY(begin: 70, end: 0),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNavbar(BuildContext context, bool isDesktop) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Row(
        children: [
          const Icon(
            Icons.hexagon_outlined,
            color: LandingPage.kNeonLime,
            size: 32,
          ),
          const SizedBox(width: 8),
          Text(
            "PROPOSIFY",
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
          const Spacer(),
          if (isDesktop) ...[
            _navLink("Features"),
            _navLink("Templates"),
            _navLink("Pricing"),
            const SizedBox(width: 24),
            TextButton(
              onPressed: () => context.go('/login'),
              child: const Text("Login", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 16),
          ],
          FilledButton(
            onPressed: () => context.go('/templates'),
            style: FilledButton.styleFrom(
              backgroundColor: LandingPage.kNeonLime,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
            child: const Text("Get Started"),
          ),
        ],
      ),
    );
  }

  Widget _navLink(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildProposalTemplates(BuildContext context, bool isDesktop) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: isDesktop ? 20 : 24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(45, 204, 255, 0),
            Color(0xFF0A0A0A),
            LandingPage.kDarkBg,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Animated Sun Ray Shadow (Darker)
          if (_templatesVisible)
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.4, 1.0],
                  ),
                ),
              ).animate().fadeIn(duration: 1500.ms, curve: Curves.easeOut),
            ),
          // Content
          Column(
            children: [
              Text(
                "Featured Proposal Templates",
                style: GoogleFonts.outfit(
                  fontSize: isDesktop ? 48 : 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                "Choose from our professional templates and get started in seconds",
                style: GoogleFonts.inter(fontSize: 18, color: Colors.grey[400]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              // Cards in horizontal row
              isDesktop
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _buildTemplateCard(
                            0,
                            "Business Proposal",
                            "Professional template for business pitches",
                            Icons.business_center,
                            const Color(0xFF6366F1),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildTemplateCard(
                            1,
                            "Marketing Proposal",
                            "Perfect for marketing campaigns",
                            Icons.campaign,
                            const Color(0xFFEC4899),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildTemplateCard(
                            2,
                            "Sales Proposal",
                            "Convert leads with compelling proposals",
                            Icons.trending_up,
                            LandingPage.kNeonLime,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildTemplateCard(
                            3,
                            "Project Proposal",
                            "Comprehensive template for projects",
                            Icons.folder_special,
                            const Color(0xFF8B5CF6),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _buildTemplateCard(
                          0,
                          "Business Proposal",
                          "Professional template for business pitches",
                          Icons.business_center,
                          const Color(0xFF6366F1),
                        ),
                        const SizedBox(height: 24),
                        _buildTemplateCard(
                          1,
                          "Marketing Proposal",
                          "Perfect for marketing campaigns",
                          Icons.campaign,
                          const Color(0xFFEC4899),
                        ),
                        const SizedBox(height: 24),
                        _buildTemplateCard(
                          2,
                          "Sales Proposal",
                          "Convert leads with compelling proposals",
                          Icons.trending_up,
                          LandingPage.kNeonLime,
                        ),
                        const SizedBox(height: 24),
                        _buildTemplateCard(
                          3,
                          "Project Proposal",
                          "Comprehensive template for projects",
                          Icons.folder_special,
                          const Color(0xFF8B5CF6),
                        ),
                      ],
                    ),
              const SizedBox(height: 60),
              FilledButton(
                onPressed: () => context.go('/templates'),
                style: FilledButton.styleFrom(
                  backgroundColor: LandingPage.kNeonLime,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "View All Templates",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(
    int index,
    String title,
    String description,
    IconData icon,
    Color accentColor,
  ) {
    return _TemplateCardWithHover(
      index: index,
      title: title,
      description: description,
      icon: icon,
      accentColor: accentColor,
      isVisible: _templatesVisible,
    );
  }

  Widget _buildInfiniteMarquee(BuildContext context, bool isDesktop) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      color: Colors.black,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 100 : 24),
            child: Text(
              "Trusted by Industry Leaders",
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[400],
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 40),
          const _InfiniteMarquee(),
        ],
      ),
    );
  }

  Widget _buildHowItWorks(BuildContext context, bool isDesktop) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isDesktop ? 100 : 24,
      ),
      child: Column(
        children: [
          Text(
            "How Our Proposal Engine Works",
            style: GoogleFonts.outfit(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 60),
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _stepCard(
                        1,
                        "Pick a Template",
                        "Choose from our gallery of industry-standard templates.",
                        true,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _stepCard(
                        2,
                        "Customize",
                        "Edit content, add pricing, and brand it with your logo.",
                        false,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _stepCard(
                        3,
                        "Export & Send",
                        "Generate a PDF or share a live tracking link instantly.",
                        true,
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _stepCard(
                      1,
                      "Pick a Template",
                      "Choose from our gallery of industry-standard templates.",
                      true,
                    ),
                    const SizedBox(height: 24),
                    _stepCard(
                      2,
                      "Customize",
                      "Edit content, add pricing, and brand it with your logo.",
                      false,
                    ),
                    const SizedBox(height: 24),
                    _stepCard(
                      3,
                      "Export & Send",
                      "Generate a PDF or share a live tracking link instantly.",
                      true,
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _stepCard(int number, String title, String desc, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111111) : LandingPage.kNeonLime,
        borderRadius: BorderRadius.circular(24),
        border: isDark ? Border.all(color: Colors.white10) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isDark ? Colors.white : Colors.black,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.black : Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale();
  }

  Widget _buildUseCases(BuildContext context, bool isDesktop) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: LandingPage.kNeonLime,
        borderRadius: BorderRadius.circular(48),
      ),
      child: Column(
        children: [
          Text(
            "Featured Proposals",
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _useCaseCard(
                "Marketing Campaigns",
                "Create compelling ad copy, email campaigns, and social media posts.",
                Icons.campaign,
                "assets/images/marketing.jpg",
                0,
              ),
              _useCaseCard(
                "Blogging And Articles",
                "Generate well-structured, informative blog posts and articles in minutes.",
                Icons.article,
                "assets/images/blogging.jpg",
                1,
              ),
              _useCaseCard(
                "Product Descriptions",
                "Craft persuasive product descriptions that highlight features and benefits.",
                Icons.shopping_bag,
                "assets/images/product.jpg",
                2,
              ),
            ],
          ),
          const SizedBox(height: 48),
          FilledButton(
            onPressed: () => context.go('/templates'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Explore All Use Cases",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _useCaseCard(
    String title,
    String desc,
    IconData icon,
    String imagePath,
    int index,
  ) {
    Widget card = Container(
      width: 300,
      height: 380,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(child: Icon(icon, size: 48, color: Colors.grey[400])),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: TextStyle(
              color: Colors.grey[600],
              height: 1.5,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );

    return _cardsVisible
        ? card
              .animate()
              .fadeIn(delay: (200 * index).ms, duration: 600.ms)
              .slideY(
                begin: 0.2,
                end: 0,
                duration: 600.ms,
                curve: Curves.easeOut,
              )
        : Opacity(opacity: 0, child: card);
  }

  Widget _buildPricing(BuildContext context, bool isDesktop) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isDesktop ? 100 : 24,
      ),
      child: Column(
        children: [
          Text(
            "Choose The Perfect Plan For You",
            style: GoogleFonts.outfit(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _pricingCard(
                "Starter Plan",
                "Free",
                "Ideal for individuals and small businesses.",
                ["5 Proposals/mo", "Basic Templates", "PDF Export"],
                false,
              ),
              _pricingCard(
                "Pro Plan",
                "\$29/mo",
                "For growing teams and agencies.",
                [
                  "Unlimited Proposals",
                  "Premium Templates",
                  "Analytics",
                  "Custom Branding",
                ],
                true,
              ),
              _pricingCard(
                "Enterprise",
                "Custom",
                "For large organizations with specific needs.",
                [
                  "SSO & Security",
                  "Dedicated Support",
                  "API Access",
                  "Custom Contracts",
                ],
                false,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pricingCard(
    String title,
    String price,
    String desc,
    List<String> features,
    bool isPopular,
  ) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isPopular ? LandingPage.kNeonLime : const Color(0xFF111111),
        borderRadius: BorderRadius.circular(24),
        border: isPopular ? null : Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPopular)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Most Popular",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isPopular ? Colors.black : Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isPopular ? Colors.black : Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            desc,
            style: TextStyle(
              color: isPopular ? Colors.black87 : Colors.grey[400],
              height: 1.4,
            ),
          ),
          const SizedBox(height: 32),
          ...features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 20,
                    color: isPopular ? Colors.black : LandingPage.kNeonLime,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    f,
                    style: TextStyle(
                      color: isPopular ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: isPopular
                    ? Colors.black
                    : LandingPage.kNeonLime,
                foregroundColor: isPopular ? Colors.white : Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Get Started",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale();
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(48),
      child: Column(
        children: [
          const Divider(color: Colors.white10),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "© 2024 Proposify. All rights reserved.",
                style: TextStyle(color: Colors.grey[600]),
              ),
              Row(
                children: [
                  _footerLink("Privacy"),
                  const SizedBox(width: 24),
                  _footerLink("Terms"),
                  const SizedBox(width: 24),
                  _footerLink("Contact"),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerLink(String text) {
    return Text(
      text,
      style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w500),
    );
  }
}

class _TemplateCardWithHover extends StatefulWidget {
  final int index;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final bool isVisible;

  const _TemplateCardWithHover({
    required this.index,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.isVisible,
  });

  @override
  State<_TemplateCardWithHover> createState() => _TemplateCardWithHoverState();
}

class _TemplateCardWithHoverState extends State<_TemplateCardWithHover> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    Widget card = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // perspective
          ..rotateX(_isHovered ? -0.05 : 0.0)
          ..rotateY(_isHovered ? 0.05 : 0.0)
          ..translate(0.0, _isHovered ? -10.0 : 0.0, 0.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: 320,
              height: 380,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: widget.accentColor.withValues(
                    alpha: _isHovered ? 0.6 : 0.4,
                  ),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.accentColor.withValues(
                      alpha: _isHovered ? 0.4 : 0.2,
                    ),
                    blurRadius: _isHovered ? 30 : 20,
                    spreadRadius: _isHovered ? 5 : 0,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.accentColor.withValues(alpha: 0.2),
                          widget.accentColor.withValues(alpha: 0.05),
                        ],
                      ),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(23),
                      ),
                    ),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: widget.accentColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: widget.accentColor.withValues(alpha: 0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(widget.icon, size: 48, color: Colors.black),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Icon(
                          Icons.arrow_forward,
                          color: widget.accentColor,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return widget.isVisible
        ? card
              .animate()
              .fadeIn(delay: (200 * widget.index).ms, duration: 600.ms)
              .slideY(
                begin: 0.2,
                end: 0,
                duration: 600.ms,
                curve: Curves.easeOut,
              )
              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.0, 1.0))
        : Opacity(opacity: 0, child: card);
  }
}

class HeroBackground extends StatefulWidget {
  const HeroBackground({super.key});

  @override
  State<HeroBackground> createState() => _HeroBackgroundState();
}

class _HeroBackgroundState extends State<HeroBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer Diffuse Glow
        Container(
          width: 1000,
          height: 1000,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                LandingPage.kNeonLime.withValues(alpha: 0.08),
                Colors.transparent,
              ],
              stops: const [0.0, 0.6],
            ),
          ),
        ),
        // Inner Core Glow
        Container(
          width: 500,
          height: 500,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                LandingPage.kNeonLime.withValues(alpha: 0.2),
                Colors.transparent,
              ],
              stops: const [0.0, 0.7],
            ),
          ),
        ),
        // Animated Rings
        for (int i = 0; i < 4; i++)
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              // Calculate staggered progress
              final progress = (_controller.value + (i * 0.25)) % 1.0;

              // Scale: Grows from 0.5x to 4.0x
              final scale = 0.5 + (progress * 3.5);

              // Opacity: Fades out as it grows
              // Starts at 0.3, fades to 0
              double opacity = (1.0 - progress) * 0.3;

              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: LandingPage.kNeonLime.withValues(alpha: opacity),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: LandingPage.kNeonLime.withValues(alpha: opacity),
                        blurRadius: 15,
                        spreadRadius: 0,
                        blurStyle: BlurStyle.outer,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class GlassCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const GlassCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: LandingPage.kNeonLime,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.black, size: 24),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfiniteMarquee extends StatefulWidget {
  const _InfiniteMarquee();

  @override
  State<_InfiniteMarquee> createState() => _InfiniteMarqueeState();
}

class _InfiniteMarqueeState extends State<_InfiniteMarquee> {
  late ScrollController _scrollController;
  late Timer _timer;
  final List<Map<String, dynamic>> _items = [
    {
      "title": "Enterprise Security",
      "subtitle": "Bank-grade encryption & SSO",
      "icon": Icons.security,
    },
    {
      "title": "Real-time Analytics",
      "subtitle": "Track opens, views & clicks",
      "icon": Icons.analytics,
    },
    {
      "title": "CRM Integration",
      "subtitle": "Sync with Salesforce & HubSpot",
      "icon": Icons.sync,
    },
    {
      "title": "eSignatures",
      "subtitle": "Legally binding digital signatures",
      "icon": Icons.draw,
    },
    {
      "title": "Team Collaboration",
      "subtitle": "Real-time editing & comments",
      "icon": Icons.group,
    },
    {
      "title": "Custom Branding",
      "subtitle": "White-label your proposals",
      "icon": Icons.branding_watermark,
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_scrollController.hasClients) {
        double newOffset = _scrollController.offset + 1.5;
        if (newOffset >= _scrollController.position.maxScrollExtent) {
          newOffset = 0;
        }
        _scrollController.jumpTo(newOffset);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final item = _items[index % _items.length];
          return _MarqueeCard(
            title: item['title'],
            subtitle: item['subtitle'],
            icon: item['icon'],
          );
        },
      ),
    );
  }
}

class _MarqueeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _MarqueeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: LandingPage.kNeonLime.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: LandingPage.kNeonLime, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
