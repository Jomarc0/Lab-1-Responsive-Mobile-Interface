import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme.dart';

class TotpVerifyScreen extends StatefulWidget {
  const TotpVerifyScreen({super.key, this.onVerified, this.onBack});

  final VoidCallback? onVerified;
  final VoidCallback? onBack;

  @override
  State<TotpVerifyScreen> createState() => _TotpVerifyScreenState();
}

class _TotpVerifyScreenState extends State<TotpVerifyScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _timer;
  int _secondsLeft = 48;

  bool get _complete => _controller.text.length == 6;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _secondsLeft = _secondsLeft == 0 ? 48 : _secondsLeft - 1;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _verify() {
    if (_complete) widget.onVerified?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCFD),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final contentWidth = isWide ? 1040.0 : 520.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                isWide ? 42 : 28,
                isWide ? 36 : 26,
                isWide ? 42 : 28,
                22,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - (isWide ? 58 : 48),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: widget.onBack,
                        icon: Icon(
                          Icons.arrow_back,
                          color: AppColors.maroon,
                          size: isWide ? 30 : 34,
                        ),
                        label: Text(
                          'Back',
                          style: TextStyle(
                            color: AppColors.maroon,
                            fontSize: isWide ? 20 : 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: isWide ? 28 : 58),
                    Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: contentWidth),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _SecurityMark(compact: isWide),
                            SizedBox(height: isWide ? 30 : 62),
                            Text(
                              'Verify Your Identity',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.maroon,
                                fontSize: isWide ? 40 : 34,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: isWide ? 22 : 34),
                            Text(
                              'Enter the 6-digit code from your\nauthenticator app to continue.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF66717D),
                                fontSize: isWide ? 25 : 23,
                                height: 1.48,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: isWide ? 42 : 44),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => _focusNode.requestFocus(),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  _CodeInputRow(
                                    code: _controller.text,
                                    isWide: isWide,
                                  ),
                                  SizedBox(
                                    width: 1,
                                    height: 1,
                                    child: TextField(
                                      controller: _controller,
                                      focusNode: _focusNode,
                                      autofocus: true,
                                      keyboardType: TextInputType.number,
                                      maxLength: 6,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      decoration: const InputDecoration(
                                        counterText: '',
                                        border: InputBorder.none,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.transparent,
                                      ),
                                      cursorColor: Colors.transparent,
                                      onChanged: (_) => setState(() {}),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isWide ? 34 : 38),
                            Center(
                              child: _TimerPill(secondsLeft: _secondsLeft),
                            ),
                            SizedBox(height: isWide ? 44 : 48),
                            GestureDetector(
                              onTap: _complete ? _verify : null,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 160),
                                height: isWide ? 78 : 64,
                                decoration: BoxDecoration(
                                  color: _complete
                                      ? AppColors.maroon
                                      : AppColors.maroon.withOpacity(0.56),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.maroon.withOpacity(0.15),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: isWide ? 42 : 34,
                                    ),
                                    SizedBox(width: isWide ? 34 : 22),
                                    Text(
                                      'VERIFY & LOGIN',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isWide ? 24 : 19,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: isWide ? 40 : 56),
                            _OrDivider(isWide: isWide),
                            SizedBox(height: isWide ? 24 : 36),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: TextStyle(
                                  color: const Color(0xFF616B76),
                                  fontSize: isWide ? 23 : 21,
                                  fontFamily: 'Roboto',
                                ),
                                children: const [
                                  TextSpan(text: "Didn't receive the code? "),
                                  TextSpan(
                                    text: 'Resend',
                                    style: TextStyle(
                                      color: AppColors.maroon,
                                      fontWeight: FontWeight.w900,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isWide ? 34 : 54),
                            const Divider(color: Color(0xFFD8DDE3)),
                            SizedBox(height: isWide ? 24 : 28),
                            _Footer(isWide: isWide),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CodeInputRow extends StatelessWidget {
  const _CodeInputRow({required this.code, required this.isWide});

  final String code;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = isWide ? 44.0 : 10.0;
        final boxWidth = isWide
            ? 92.0
            : ((constraints.maxWidth - (gap * 5)) / 6).clamp(38.0, 48.0);
        final boxHeight = isWide ? 102.0 : boxWidth * 1.85;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(6, (index) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _CodeBox(
                  value: index < code.length ? code[index] : '',
                  active: index == code.length,
                  width: boxWidth,
                  height: boxHeight,
                  isWide: isWide,
                ),
                if (index != 5) SizedBox(width: gap),
              ],
            );
          }),
        );
      },
    );
  }
}

class _TimerPill extends StatelessWidget {
  const _TimerPill({required this.secondsLeft});

  final int secondsLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7F2),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.schedule, color: AppColors.maroon, size: 24),
          const SizedBox(width: 12),
          Text(
            'Expires in ',
            style: TextStyle(
              color: AppColors.text.withOpacity(0.68),
              fontSize: 18,
            ),
          ),
          Text(
            '00:${secondsLeft.toString().padLeft(2, '0')}',
            style: const TextStyle(
              color: AppColors.maroon,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFD8DDE3))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isWide ? 28 : 24),
          child: Text(
            'OR',
            style: TextStyle(
              color: const Color(0xFF68717E),
              fontSize: isWide ? 22 : 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFFD8DDE3))),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.lock_outline,
          color: const Color(0xFF68717E),
          size: isWide ? 34 : 30,
        ),
        const SizedBox(width: 20),
        Flexible(
          child: Text(
            isWide
                ? '© 2026 Premier Transport Corp. • Encrypted Portal'
                : '© 2026 Premier Transport Corp.\nEncrypted Portal',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF646D78),
              fontSize: isWide ? 20 : 19,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}

class _SecurityMark extends StatelessWidget {
  const _SecurityMark({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 160.0 : 180.0;
    final inner = compact ? 122.0 : 138.0;
    final tile = compact ? 96.0 : 108.0;
    final bus = compact ? 54.0 : 58.0;

    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF2DDDF), width: 1.5),
              ),
            ),
            Container(
              width: inner,
              height: inner,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF2DDDF), width: 1.5),
              ),
            ),
            Container(
              width: tile,
              height: tile,
              decoration: BoxDecoration(
                color: AppColors.maroon,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.maroon.withOpacity(0.16),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(
                Icons.security,
                color: Colors.white,
                size: compact ? 52 : 58,
              ),
            ),
            Positioned(
              right: compact ? 22 : 24,
              bottom: compact ? 24 : 28,
              child: Container(
                width: bus,
                height: bus,
                decoration: BoxDecoration(
                  color: AppColors.maroon,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 5),
                ),
                child: Icon(
                  Icons.directions_bus,
                  color: Colors.white,
                  size: compact ? 28 : 30,
                ),
              ),
            ),
            Positioned(
              left: compact ? 26 : 30,
              top: compact ? 42 : 48,
              child: const CircleAvatar(
                radius: 6,
                backgroundColor: AppColors.maroon,
              ),
            ),
            Positioned(
              right: compact ? 24 : 28,
              top: compact ? 54 : 62,
              child: const CircleAvatar(
                radius: 6,
                backgroundColor: AppColors.maroon,
              ),
            ),
            Positioned(
              left: compact ? 34 : 40,
              bottom: compact ? 40 : 46,
              child: const CircleAvatar(
                radius: 6,
                backgroundColor: Color(0xFFE7C9CC),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CodeBox extends StatelessWidget {
  const _CodeBox({
    required this.value,
    required this.active,
    required this.width,
    required this.height,
    required this.isWide,
  });

  final String value;
  final bool active;
  final double width;
  final double height;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: active ? AppColors.maroon : const Color(0xFFD8DEE4),
          width: active ? 2.0 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: value.isEmpty
            ? Text(
                active ? '|' : '-',
                style: TextStyle(
                  color: active ? AppColors.maroon : const Color(0xFF9AA3AD),
                  fontSize: isWide ? 44 : 38,
                  fontWeight: FontWeight.w300,
                  height: 1,
                ),
              )
            : Text(
                value,
                style: TextStyle(
                  color: AppColors.maroon,
                  fontSize: isWide ? 32 : 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
      ),
    );
  }
}
