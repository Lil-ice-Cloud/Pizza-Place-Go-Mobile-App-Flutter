import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/brand_logo.dart';
import '../widgets/liquid_glass.dart';

/// Auth screen mirroring the Pizza Place Go website portal with Liquid Glass
/// styling, Light & Dark modes, and responsive split-screen tablet layout.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isSignUp = false;
  bool _obscurePassword = true;

  final _nameCtrl = TextEditingController(text: 'Alex Johnson');
  final _emailCtrl = TextEditingController(text: 'guest@pizzaplacego.lk');
  final _passwordCtrl = TextEditingController(text: '••••••••');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);

    return Scaffold(
      backgroundColor: p.background,
      body: LiquidGlassBackdrop(
        isFestive: SeasonalBrand.isDecember(),
        child: SafeArea(
          child: r.isTablet
              ? Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(r.horizontalPadding),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1020),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 11,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildTopBar(state, p),
                                const SizedBox(height: 20),
                                _buildHeroHeadline(p),
                                const SizedBox(height: 22),
                                _buildPerksGrid(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 28),
                          Expanded(
                            flex: 9,
                            child: _buildAuthCard(context, state, p),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopBar(state, p),
                      const SizedBox(height: 18),
                      _buildHeroHeadline(p),
                      const SizedBox(height: 22),
                      _buildAuthCard(context, state, p),
                      const SizedBox(height: 18),
                      _buildPerksGrid(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildTopBar(AppState state, AppPalette p) {
    return Row(
      children: [
        const PizzaPlaceLogo(size: 42, showGlow: false),
        const SizedBox(width: 10),
        const Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: PizzaClubBadge(),
          ),
        ),
        LiquidGlassIconButton(
          icon: state.isWebDarkTheme
              ? Icons.light_mode_rounded
              : Icons.dark_mode_rounded,
          iconColor: p.isDark ? p.gold : p.crimson,
          onTap: state.toggleThemeMode,
        ),
      ],
    );
  }

  Widget _buildHeroHeadline(AppPalette p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              height: 1.08,
              letterSpacing: -0.6,
              color: p.textPrimary,
            ),
            children: [
              const TextSpan(text: 'JOIN THE HOTTEST '),
              TextSpan(
                text: 'PIZZA\nCOMMUNITY',
                style: TextStyle(color: p.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Sign in or create your free Pizza Place Go account for faster ordering, saved addresses & weekly wood-fired specials.',
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 13,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildAuthCard(BuildContext context, AppState state, AppPalette p) {
    return LiquidGlassSurface(
      borderRadius: 26,
      blurSigma: 24,
      strong: true,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const PizzaPlaceLogo(size: 62),
          const SizedBox(height: 12),
          Text(
            _isSignUp ? 'Create Account' : 'Welcome Back',
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _isSignUp
                ? 'Join Pizza Place Go Club and start earning free pizza points.'
                : 'Log in to track orders and claim exclusive Pizza Place deals.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 18),

          // Segmented Log In / Sign Up pill
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: p.inputFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: p.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isSignUp = false),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        gradient: !_isSignUp ? p.primaryGradient : null,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Log In',
                        style: TextStyle(
                          color: !_isSignUp ? Colors.white : p.textSecondary,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isSignUp = true),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        gradient: _isSignUp ? p.primaryGradient : null,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          color: _isSignUp ? Colors.white : p.textSecondary,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          if (_isSignUp) ...[
            const _FieldLabel('FULL NAME'),
            const SizedBox(height: 6),
            TextField(
              controller: _nameCtrl,
              style: TextStyle(color: p.textPrimary, fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Malindu Perera',
                prefixIcon: Icon(Icons.person_outline_rounded, size: 19),
              ),
            ),
            const SizedBox(height: 14),
          ],

          const _FieldLabel('EMAIL ADDRESS'),
          const SizedBox(height: 6),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(color: p.textPrimary, fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.mail_outline_rounded, size: 19),
            ),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              const Expanded(child: _FieldLabel('PASSWORD')),
              if (!_isSignUp)
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Password reset link sent to your email.'),
                      ),
                    );
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: p.gold,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _passwordCtrl,
            obscureText: _obscurePassword,
            style: TextStyle(color: p.textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: '••••••••',
              prefixIcon: const Icon(Icons.lock_outline_rounded, size: 19),
              suffixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 19,
                  color: p.textMuted,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          GestureDetector(
            onTap: () {
              state.signIn(
                email: _emailCtrl.text,
                name: _isSignUp ? _nameCtrl.text : null,
              );
            },
            child: Container(
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                gradient: p.primaryGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: p.primaryGlow,
              ),
              alignment: Alignment.center,
              child: Text(
                _isSignUp ? 'Create Account' : 'Log In',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                _isSignUp
                    ? 'Already have an account? '
                    : "Don't have an account? ",
                style: TextStyle(color: p.textSecondary, fontSize: 12.5),
              ),
              GestureDetector(
                onTap: () => setState(() => _isSignUp = !_isSignUp),
                child: Text(
                  _isSignUp ? 'Log In' : 'Sign Up Now',
                  style: TextStyle(
                    color: p.gold,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPerksGrid() {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _PerkCard(
                icon: Icons.delivery_dining_rounded,
                title: 'Fast Local Delivery',
                subtitle:
                    'Hot wood-fired pizzas & kottu straight from our oven.',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _PerkCard(
                icon: Icons.local_fire_department_rounded,
                title: 'Exclusive Hot Deals',
                subtitle: 'Member-only combos & instant live order tracking.',
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _PerkCard(
                icon: Icons.location_on_rounded,
                title: 'Two Sri Lankan Branches',
                subtitle: 'Hingurakgoda (Airport Rd) & Habarana (Dambulla Rd).',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _PerkCard(
                icon: Icons.bolt_rounded,
                title: 'Quick 1-Tap Reorder',
                subtitle:
                    'Save delivery details & favorite crusts for instant checkout.',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: TextStyle(
          color: p.textSecondary,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.9,
        ),
      ),
    );
  }
}

class _PerkCard extends StatelessWidget {
  const _PerkCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LiquidGlassSurface(
      borderRadius: 18,
      blurSigma: 16,
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              gradient: p.primaryGradient,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: Colors.white, size: 17),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
