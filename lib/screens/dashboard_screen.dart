import 'package:flutter/material.dart';

import '../theme/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.onLogout});

  final VoidCallback? onLogout;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _activeTab = 'Home';
  bool _qrOpen = false;

  void _logout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Do you want to return to the sign-in screen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              widget.onLogout?.call();
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.maroon),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).width >= 600;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final showHome = _activeTab == 'Home';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FD),
      drawer: null,
      bottomNavigationBar: isTablet
          ? null
          : _BottomNav(
              bottomInset: bottomInset,
              activeTab: _activeTab,
              onTab: (tab) => setState(() => _activeTab = tab),
              onScan: () => setState(() => _qrOpen = true),
            ),
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: showHome
                ? _HomeView(
                    isTablet: isTablet,
                    onLogout: _logout,
                    onTab: (tab) => setState(() => _activeTab = tab),
                    onQr: () => setState(() => _qrOpen = true),
                  )
                : _SectionRouter(
                    tab: _activeTab,
                    onBack: () => setState(() => _activeTab = 'Home'),
                    onTab: (tab) => setState(() => _activeTab = tab),
                    onLogout: _logout,
                    onQr: () => setState(() => _qrOpen = true),
                  ),
          ),
          if (showHome && !isTablet)
            Positioned(
              right: 20,
              bottom: 128 + bottomInset,
              child: GestureDetector(
                onTap: () => setState(() => _activeTab = 'Chat'),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.maroon,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.maroon.withOpacity(0.30),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.smart_toy_outlined,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
              ),
            ),
          if (_qrOpen)
            _QrOverlay(onClose: () => setState(() => _qrOpen = false)),
        ],
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView({
    required this.isTablet,
    required this.onLogout,
    required this.onTab,
    required this.onQr,
  });

  final bool isTablet;
  final VoidCallback onLogout;
  final ValueChanged<String> onTab;
  final VoidCallback onQr;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(24, 28, 24, isTablet ? 36 : 170),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/premier_logo.png',
                width: 56,
                height: 56,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 18),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PREMIER\nTRANSPORT',
                      style: TextStyle(
                        color: AppColors.maroon,
                        fontSize: 19,
                        height: 1.08,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'RFID SMART FARE SYSTEM',
                      style: TextStyle(
                        color: Color(0xFF45515F),
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              _HeaderIcon(
                icon: Icons.notifications_none,
                hasDot: true,
                onTap: () => onTab('Notifications'),
              ),
              const SizedBox(width: 12),
              if (isTablet) ...[
                _HeaderCommand(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  onTap: () => onTab('Profile'),
                ),
                _HeaderCommand(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  onTap: () => onTab('Settings'),
                ),
                _HeaderCommand(
                  icon: Icons.logout,
                  label: 'Logout',
                  onTap: onLogout,
                ),
              ],
            ],
          ),
          if (isTablet) ...[
            const SizedBox(height: 34),
            const _TabletWelcomePanel(),
          ],
          const SizedBox(height: 36),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 22 : 14,
                vertical: isTablet ? 16 : 11,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFDEBEC),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: Color(0xFFD49312),
                    size: isTablet ? 26 : 18,
                  ),
                  SizedBox(width: isTablet ? 16 : 8),
                  Flexible(
                    child: Text(
                      'SECURE SESSION ACTIVE',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.maroon,
                        fontSize: isTablet ? 13 : 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 34),
          const _BalanceCard(),
          const SizedBox(height: 30),
          _ActionPanel(onTab: onTab, onQr: onQr),
          const SizedBox(height: 38),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'RECENT ACTIVITY',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF101827),
                    fontSize: isTablet ? 19 : 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => onTab('Activity'),
                child: const Text(
                  'SEE ALL',
                  style: TextStyle(
                    color: AppColors.maroon,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _ActivityCard(
            icon: Icons.phone_android,
            title: 'Top-Up Load',
            reference: 'PMR-114D433A',
            time: 'Jun 20, 9:40 AM via Wallet',
            amount: '+PHP 40.00',
            positive: true,
          ),
          const SizedBox(height: 18),
          const _ActivityCard(
            icon: Icons.location_on_outlined,
            title: 'Fare Payment',
            reference: 'PMR-114D433B',
            time: 'Jun 20, 8:12 AM via RFID',
            amount: '-PHP 18.00',
            positive: false,
          ),
        ],
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({
    required this.icon,
    required this.onTap,
    this.hasDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool hasDot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: appShadow,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, color: AppColors.maroon, size: 24),
            if (hasDot)
              const Positioned(
                right: 17,
                top: 17,
                child: CircleAvatar(
                  radius: 7,
                  backgroundColor: AppColors.yellow,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HeaderCommand extends StatelessWidget {
  const _HeaderCommand({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: TextButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: AppColors.maroon, size: 20),
        label: Text(
          label,
          style: const TextStyle(
            color: AppColors.maroon,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _TabletWelcomePanel extends StatelessWidget {
  const _TabletWelcomePanel();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: appShadow,
          ),
          child: Row(
            children: [
              Container(
                width: 160,
                height: 132,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDEBEC),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Icon(
                  Icons.directions_bus_filled_outlined,
                  color: AppColors.maroon,
                  size: 72,
                ),
              ),
              const SizedBox(width: 32),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Welcome back, Passenger',
                      style: TextStyle(
                        color: AppColors.maroon,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your static RFID fare dashboard is ready for preview.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 17,
                        height: 1.45,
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

class _BalanceCard extends StatelessWidget {
  const _BalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 30, 28, 28),
      decoration: BoxDecoration(
        color: AppColors.maroon,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.maroon.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: 8,
            top: 30,
            child: Icon(
              Icons.directions_bus,
              color: Colors.white.withOpacity(0.08),
              size: 82,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'AVAILABLE BALANCE',
                style: TextStyle(
                  color: AppColors.yellow,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 46),
              const Text(
                'PHP 880.00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 40),
              Container(height: 2, color: AppColors.yellow.withOpacity(0.65)),
              const SizedBox(height: 32),
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RFID CARD',
                          style: TextStyle(
                            color: Color(0xFFE8BDC2),
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '**** 7890',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.credit_card,
                    color: Color(0xFFE8BDC2),
                    size: 32,
                  ),
                  const SizedBox(width: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF275726),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Text(
                      'ACTIVE',
                      style: TextStyle(
                        color: Color(0xFF4ADE80),
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionPanel extends StatelessWidget {
  const _ActionPanel({required this.onTab, required this.onQr});

  final ValueChanged<String> onTab;
  final VoidCallback onQr;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _ActionData(
        'TOP UP',
        Icons.add_card,
        AppColors.yellow,
        () => onTab('Top Up'),
      ),
      _ActionData(
        'TRANSACTIONS',
        Icons.history,
        AppColors.maroon,
        () => onTab('Activity'),
      ),
      _ActionData('MY CARD', Icons.credit_card, const Color(0xFF0F203A), () {
        onTab('Wallet');
      }),
      _ActionData('PAY QR', Icons.qr_code_2, const Color(0xFF16832D), onQr),
      _ActionData('NFC PAY', Icons.nfc, const Color(0xFF0E9384), () {}),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: appShadow,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 22,
        runSpacing: 24,
        children: actions
            .map(
              (action) => GestureDetector(
                onTap: action.onTap,
                child: SizedBox(
                  width: 68,
                  child: Column(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: action.color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(action.icon, color: Colors.white, size: 28),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        action.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF101827),
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.icon,
    required this.title,
    required this.reference,
    required this.time,
    required this.amount,
    required this.positive,
  });

  final IconData icon;
  final String title;
  final String reference;
  final String time;
  final String amount;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: appShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: positive
                  ? const Color(0xFFE8FFF6)
                  : const Color(0xFFFFF1F3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: positive ? const Color(0xFF00A86B) : AppColors.maroon,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF101827),
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'ID: $reference',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.maroon,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  time,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF7186A5),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amount,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: positive
                        ? const Color(0xFF00A86B)
                        : AppColors.maroon,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'COMPLETED',
                  style: TextStyle(
                    color: positive
                        ? const Color(0xFF00A86B)
                        : AppColors.maroon,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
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

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.bottomInset,
    required this.activeTab,
    required this.onTab,
    required this.onScan,
  });

  final double bottomInset;
  final String activeTab;
  final ValueChanged<String> onTab;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86 + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                label: 'Home',
                active: activeTab == 'Home',
                onTap: () => onTab('Home'),
              ),
              _NavItem(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Wallet',
                active: activeTab == 'Wallet',
                onTap: () => onTab('Wallet'),
              ),
              const SizedBox(width: 56),
              _NavItem(
                icon: Icons.history,
                label: 'Activity',
                active: activeTab == 'Activity',
                onTap: () => onTab('Activity'),
              ),
              _NavItem(
                icon: Icons.person_outline,
                label: 'Profile',
                active: activeTab == 'Profile',
                onTap: () => onTab('Profile'),
              ),
            ],
          ),
          Positioned(
            top: -34,
            child: GestureDetector(
              onTap: onScan,
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 7),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB87900).withOpacity(0.28),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 6,
            child: Text(
              'SCAN',
              style: TextStyle(
                color: Color(0xFF334155),
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.maroon : const Color(0xFF8AA0BF);
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 7),
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionRouter extends StatelessWidget {
  const _SectionRouter({
    required this.tab,
    required this.onBack,
    required this.onTab,
    required this.onLogout,
    required this.onQr,
  });

  final String tab;
  final VoidCallback onBack;
  final ValueChanged<String> onTab;
  final VoidCallback onLogout;
  final VoidCallback onQr;

  @override
  Widget build(BuildContext context) {
    switch (tab) {
      case 'Wallet':
        return _WalletView(onBack: onBack, onTab: onTab, onQr: onQr);
      case 'Activity':
        return _ActivityView(onBack: onBack);
      case 'Profile':
        return _ProfileView(onBack: onBack, onLogout: onLogout);
      case 'Settings':
        return _SettingsView(onBack: onBack, onLogout: onLogout);
      case 'Top Up':
        return _TopUpView(onBack: onBack);
      case 'Notifications':
        return _NotificationsView(onBack: onBack);
      case 'Chat':
        return _ChatView(onBack: onBack);
      default:
        return _ActivityView(onBack: onBack);
    }
  }
}

class _WalletView extends StatelessWidget {
  const _WalletView({
    required this.onBack,
    required this.onTab,
    required this.onQr,
  });

  final VoidCallback onBack;
  final ValueChanged<String> onTab;
  final VoidCallback onQr;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Wallet',
      onBack: onBack,
      children: [
        _WalletCard(),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _MiniAction(
                icon: Icons.add_card,
                label: 'Top Up',
                color: AppColors.yellow,
                onTap: () => onTab('Top Up'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MiniAction(
                icon: Icons.qr_code_scanner,
                label: 'Pay QR',
                color: AppColors.maroon,
                onTap: onQr,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const _SectionTitle('Wallet Activity'),
        const SizedBox(height: 10),
        const _ActivityCard(
          icon: Icons.add_card,
          title: 'Top-Up Load',
          reference: 'PMR-114D433A',
          time: 'Jun 20, 9:40 AM via Wallet',
          amount: '+PHP 40.00',
          positive: true,
        ),
        const SizedBox(height: 12),
        const _ActivityCard(
          icon: Icons.directions_bus,
          title: 'Bus Fare',
          reference: 'TRP-7890',
          time: 'Jun 20, 8:12 AM Route 12',
          amount: '-PHP 18.00',
          positive: false,
        ),
      ],
    );
  }
}

class _ActivityView extends StatelessWidget {
  const _ActivityView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Activity',
      onBack: onBack,
      children: const [
        _SummaryStrip(),
        SizedBox(height: 16),
        _SectionTitle('Recent Trips'),
        SizedBox(height: 10),
        _ActivityCard(
          icon: Icons.add_card,
          title: 'Top-Up Load',
          reference: 'PMR-114D433A',
          time: 'Jun 20, 9:40 AM via Wallet',
          amount: '+PHP 40.00',
          positive: true,
        ),
        SizedBox(height: 12),
        _ActivityCard(
          icon: Icons.directions_bus,
          title: 'Bus Fare',
          reference: 'BUS-7741',
          time: 'Jun 20, 8:12 AM Route 12',
          amount: '-PHP 18.00',
          positive: false,
        ),
        SizedBox(height: 12),
        _ActivityCard(
          icon: Icons.nfc,
          title: 'NFC Payment',
          reference: 'NFC-9007',
          time: 'Jun 19, 5:20 PM Terminal Gate',
          amount: '-PHP 22.00',
          positive: false,
        ),
      ],
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.onBack, required this.onLogout});

  final VoidCallback onBack;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Profile',
      onBack: onBack,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: _cardDecoration(),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Color(0xFFFFF3C4),
                child: Icon(Icons.person, color: AppColors.maroon, size: 34),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Passenger',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'RFID Card **** 7890',
                      style: TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              _StatusPill(text: 'ACTIVE', color: AppColors.green),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const _InfoTile(
          icon: Icons.credit_card,
          title: 'My Card',
          value: '**** 7890',
        ),
        const SizedBox(height: 10),
        const _InfoTile(
          icon: Icons.security,
          title: 'Secure Session',
          value: 'Enabled',
        ),
        const SizedBox(height: 10),
        const _InfoTile(
          icon: Icons.notifications,
          title: 'Alerts',
          value: 'On',
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.maroon,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
        ),
      ],
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView({required this.onBack, required this.onLogout});

  final VoidCallback onBack;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Settings',
      onBack: onBack,
      children: [
        const _InfoTile(
          icon: Icons.lock_outline,
          title: 'Two-Step Login',
          value: 'On',
        ),
        const SizedBox(height: 10),
        const _InfoTile(
          icon: Icons.notifications_active,
          title: 'Push Notifications',
          value: 'On',
        ),
        const SizedBox(height: 10),
        const _InfoTile(
          icon: Icons.language,
          title: 'Language',
          value: 'English',
        ),
        const SizedBox(height: 10),
        const _InfoTile(
          icon: Icons.storage_outlined,
          title: 'Backend Connection',
          value: 'Static UI',
        ),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.maroon,
            side: const BorderSide(color: AppColors.maroon),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
        ),
      ],
    );
  }
}

class _TopUpView extends StatelessWidget {
  const _TopUpView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Top Up',
      onBack: onBack,
      children: [
        const _WalletCard(compact: true),
        const SizedBox(height: 18),
        const _SectionTitle('Select Amount'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _AmountChip('PHP 40'),
            _AmountChip('PHP 100'),
            _AmountChip('PHP 200'),
            _AmountChip('PHP 500'),
          ],
        ),
        const SizedBox(height: 18),
        const _InfoTile(
          icon: Icons.account_balance_wallet,
          title: 'Payment Method',
          value: 'Wallet',
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.maroon,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {},
          icon: const Icon(Icons.check),
          label: const Text('Preview Top Up'),
        ),
      ],
    );
  }
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Notifications',
      onBack: onBack,
      children: const [
        _InfoTile(
          icon: Icons.check_circle_outline,
          title: 'Top-up successful',
          value: 'Today',
        ),
        SizedBox(height: 10),
        _InfoTile(
          icon: Icons.directions_bus,
          title: 'Route 12 fare posted',
          value: 'Today',
        ),
        SizedBox(height: 10),
        _InfoTile(
          icon: Icons.security,
          title: 'Secure login verified',
          value: 'Yesterday',
        ),
      ],
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'Support',
      onBack: onBack,
      children: const [
        _ChatBubble(
          text: 'Hi Passenger, how can we help today?',
          incoming: true,
        ),
        SizedBox(height: 10),
        _ChatBubble(text: 'I want to check my latest fare.', incoming: false),
        SizedBox(height: 10),
        _ChatBubble(
          text: 'Your latest posted fare is PHP 18.00.',
          incoming: true,
        ),
        SizedBox(height: 18),
        _InfoTile(
          icon: Icons.chat_bubble_outline,
          title: 'Type a message',
          value: 'Static only',
        ),
      ],
    );
  }
}

class _PageShell extends StatelessWidget {
  const _PageShell({
    required this.title,
    required this.onBack,
    required this.children,
  });

  final String title;
  final VoidCallback onBack;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 140),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back, color: AppColors.maroon),
              ),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.maroon,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 18 : 20),
      decoration: BoxDecoration(
        color: AppColors.maroon,
        borderRadius: BorderRadius.circular(22),
        boxShadow: appShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'AVAILABLE BALANCE',
                  style: TextStyle(
                    color: AppColors.yellow,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Icon(
                Icons.directions_bus_filled,
                color: Colors.white.withOpacity(0.16),
                size: compact ? 34 : 44,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            compact ? 'PHP 880' : 'PHP 880.00',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          Divider(color: AppColors.yellow.withOpacity(0.7)),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(
                child: Text(
                  'RFID CARD\n**** 7890',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.45,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              _StatusPill(text: 'ACTIVE', color: AppColors.green),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  const _MiniAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = color == AppColors.yellow
        ? AppColors.maroon
        : Colors.white;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
          boxShadow: appShadow,
        ),
        child: Column(
          children: [
            Icon(icon, color: foreground, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: foreground,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _SmallStat(label: 'Trips', value: '18'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _SmallStat(label: 'Loaded', value: 'PHP 240'),
        ),
      ],
    );
  }
}

class _SmallStat extends StatelessWidget {
  const _SmallStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.muted, fontSize: 11),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.text,
        fontSize: 16,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3C4),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.maroon, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  const _AmountChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.maroon.withOpacity(0.18)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.maroon,
          fontSize: 13,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.text, required this.incoming});

  final String text;
  final bool incoming;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: incoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 250),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: incoming ? Colors.white : AppColors.maroon,
          borderRadius: BorderRadius.circular(18),
          boxShadow: incoming ? appShadow : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: incoming ? AppColors.text : Colors.white,
            fontSize: 13,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: appShadow,
  );
}

class _QrOverlay extends StatelessWidget {
  const _QrOverlay({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          width: 286,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'PAY FARE QR',
                      style: TextStyle(
                        color: AppColors.maroon,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.qr_code, size: 140),
              ),
              const SizedBox(height: 16),
              const Text(
                'Static QR preview',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionData {
  const _ActionData(this.label, this.icon, this.color, this.onTap);

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}
