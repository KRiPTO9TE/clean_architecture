import 'dart:ui';

import 'package:clean_architecture/core/injection/depedency_injection.dart';
import 'package:clean_architecture/features/driver/application/list_driver_bloc/list_driver_bloc.dart';
import 'package:clean_architecture/features/driver/application/list_driver_bloc/list_driver_state.dart';
import 'package:clean_architecture/features/driver/domain/entities/driver_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final ListDriverBloc _listDriverBloc;

  @override
  void initState() {
    super.initState();
    _listDriverBloc = getIt<ListDriverBloc>()..add(LoadDriverList());
  }

  @override
  void dispose() {
    _listDriverBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF05080F), Color(0xFF0B1224), Color(0xFF0D162C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            const _AmbientGlow(),
            BlocProvider.value(
              value: _listDriverBloc,
              child: SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 16),
                      Expanded(
                        child: BlocBuilder<ListDriverBloc, ListDriverState>(
                          builder: (context, state) {
                            return state.when(
                              initial: _buildLoadingList,
                              loading: _buildLoadingList,
                              loaded: _buildDriverList,
                              error: _buildError,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Formula 1',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Driver Grid',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            GlassCard(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.speed, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Refresh',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh, color: Colors.white70),
                    onPressed: () => _listDriverBloc.add(LoadDriverList()),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Live OpenF1 session • headshots and team colors rendered in glass cards.',
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDriverList(List<DriverEntity> drivers) {
    if (drivers.isEmpty) {
      return _buildError('Belum ada data pembalap.');
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return _DriverCard(driver: drivers[index]);
      },
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: drivers.length,
    );
  }

  Widget _buildLoadingList() {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const _SkeletonCard(),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: 6,
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.white70, size: 32),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => _listDriverBloc.add(LoadDriverList()),
              child: const Text(
                'Coba Lagi',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            left: -60,
            top: 120,
            child: _BlurredCircle(
              size: 240,
              colors: [Colors.red.withOpacity(0.35), Colors.orange.withOpacity(0.25)],
            ),
          ),
          Positioned(
            right: -40,
            top: 40,
            child: _BlurredCircle(
              size: 200,
              colors: [Colors.blue.withOpacity(0.35), Colors.cyan.withOpacity(0.25)],
            ),
          ),
          Positioned(
            bottom: -60,
            right: 20,
            child: _BlurredCircle(
              size: 220,
              colors: [Colors.purple.withOpacity(0.35), Colors.pink.withOpacity(0.25)],
            ),
          ),
        ],
      ),
    );
  }
}

class _BlurredCircle extends StatelessWidget {
  final double size;
  final List<Color> colors;

  const _BlurredCircle({
    required this.size,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: const SizedBox(),
      ),
    );
  }
}

class _DriverCard extends StatelessWidget {
  final DriverEntity driver;

  const _DriverCard({required this.driver});

  @override
  Widget build(BuildContext context) {
    final Color? teamColor = _hexToColor(driver.teamColour);
    final Color accentColor = teamColor ?? Colors.white.withOpacity(0.8);
    String placeholder = 'F1';
    if ((driver.nameAcronym ?? '').isNotEmpty) {
      placeholder = driver.nameAcronym!;
    } else if ((driver.lastName ?? '').isNotEmpty) {
      placeholder = driver.lastName!.substring(0, 1).toUpperCase();
    }
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _DriverAvatar(
            imageUrl: driver.headshotUrl,
            borderColor: accentColor,
            placeholder: placeholder,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driver.fullName ?? driver.broadcastName ?? '-',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  driver.teamName ?? 'Unknown team',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          _GradientBadge(
            text: "#${driver.driverNumber?.toString() ?? '-'}",
            color: accentColor,
          ),
        ],
      ),
    );
  }
}

class _DriverAvatar extends StatelessWidget {
  final String? imageUrl;
  final Color borderColor;
  final String placeholder;

  const _DriverAvatar({
    required this.imageUrl,
    required this.borderColor,
    required this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: [
            borderColor.withOpacity(0.9),
            borderColor.withOpacity(0.4),
            borderColor.withOpacity(0.9),
          ],
        ),
      ),
      child: CircleAvatar(
        backgroundColor: Colors.black.withOpacity(0.6),
        radius: 28,
        child: ClipOval(
          child: imageUrl != null && imageUrl!.isNotEmpty
              ? Image.network(
                  imageUrl!,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _Initials(text: placeholder),
                )
              : _Initials(text: placeholder),
        ),
      ),
    );
  }
}

class _Initials extends StatelessWidget {
  final String text;

  const _Initials({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      color: Colors.white.withOpacity(0.05),
      alignment: Alignment.center,
      child: Text(
        text.isEmpty ? 'F1' : text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _GradientBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _GradientBadge({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.45),
            Colors.white.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _InfoPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Text(
            '$label ',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonLine(width: 140),
                const SizedBox(height: 8),
                _SkeletonLine(width: 180),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    _SkeletonLine(width: 60),
                    SizedBox(width: 8),
                    _SkeletonLine(width: 80),
                    SizedBox(width: 8),
                    _SkeletonLine(width: 70),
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

class _SkeletonLine extends StatelessWidget {
  final double width;

  const _SkeletonLine({required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 10,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;

  const _TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double blur;
  final double opacity;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.blur = 16,
    this.opacity = 0.12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(opacity),
                Colors.white.withOpacity(opacity * 0.65),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: Colors.white.withOpacity(opacity * 1.8),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

Color? _hexToColor(String? hex) {
  if (hex == null || hex.isEmpty) return null;
  final sanitized = hex.replaceAll('#', '');
  final buffer = StringBuffer();
  if (sanitized.length == 6) buffer.write('FF');
  buffer.write(sanitized);
  final value = int.tryParse(buffer.toString(), radix: 16);
  if (value == null) return null;
  return Color(value);
}
