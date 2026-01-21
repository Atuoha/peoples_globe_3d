import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:people_globe/components/profile_bottom_sheet.dart';
import '../constants/colors.dart';
import '../model/person.dart';
import '../model/projected_item.dart';

class InteractiveGlobe extends StatefulWidget {
  const InteractiveGlobe({super.key});

  @override
  State<InteractiveGlobe> createState() => _InteractiveGlobeState();
}

class _InteractiveGlobeState extends State<InteractiveGlobe>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;

  double _rotationY = 0.0;
  double _rotationX = 0.1;
  double _velocity = 0.005;
  bool _isDragging = false;
  Offset? _lastDragPos;

  final double _globeRadius = 140.0;
  final double _orbitRadius = 220.0;

  final List<ProjectedItem> _renderList = [];

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      setState(() {
        if (!_isDragging) {
          _rotationY += _velocity;

          if (_velocity > 0.005) _velocity *= 0.95;
          if (_velocity < 0.005 && _velocity > 0) _velocity = 0.005;
        }
        _calculatePositions(elapsed.inMilliseconds / 1000.0);
      });
    });
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _calculatePositions(double time) {
    _renderList.clear();

    _renderList.add(ProjectedItem(
      type: ItemType.earth,
      z: 0,
      scale: 1.0,
      x: 0,
      y: 0,
    ));

    final phi = math.pi * (3.0 - math.sqrt(5.0));

    for (int i = 0; i < dummyPeople.length; i++) {
      final y = 1 - (i / (dummyPeople.length - 1)) * 2;
      final radiusAtY = math.sqrt(1 - y * y);
      final theta = phi * i;

      double x3D = math.cos(theta) * radiusAtY;
      double y3D = y;
      double z3D = math.sin(theta) * radiusAtY;

      x3D *= _orbitRadius;
      y3D *= _orbitRadius;
      z3D *= _orbitRadius;

      double tmpY = y3D * math.cos(_rotationX) - z3D * math.sin(_rotationX);
      double tmpZ = y3D * math.sin(_rotationX) + z3D * math.cos(_rotationX);
      y3D = tmpY;
      z3D = tmpZ;

      double tmpX = x3D * math.cos(_rotationY) - z3D * math.sin(_rotationY);
      tmpZ = x3D * math.sin(_rotationY) + z3D * math.cos(_rotationY);
      x3D = tmpX;
      z3D = tmpZ;

      double depth = 800;
      double scale = 1.0 / (1 - z3D / depth);

      double floatOffset = math.sin(time * 2 + i) * 5;

      _renderList.add(ProjectedItem(
        type: ItemType.avatar,
        person: dummyPeople[i],
        x: x3D * scale,
        y: (y3D + floatOffset) * scale,
        z: z3D,
        scale: scale,
        opacity: _calculateOpacity(z3D),
      ));
    }

    _renderList.sort((a, b) => a.z.compareTo(b.z));
  }

  double _calculateOpacity(double z) {
    if (z < -50) {
      return 0.4;
    }
    return 1.0;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _isDragging = true;
      _rotationY += details.delta.dx * 0.01;
      _rotationX -= details.delta.dy * 0.01;

      _rotationX = _rotationX.clamp(-0.5, 0.5);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    _isDragging = false;
    _velocity = details.velocity.pixelsPerSecond.dx * 0.0001;
  }

  void _showProfile(Person person) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ProfileBottomSheet(person: person),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (_) => setState(() => _isDragging = true),
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: Container(
        color: Colors.transparent,
        width: double.infinity,
        height: 500,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: _renderList.map((item) {

            if (item.type == ItemType.earth) {
              return Positioned(
                left: 0, top: 0, right: 0, bottom: 0,
                child: Center(
                  child: Container(
                    width: _globeRadius * 2,
                    height: _globeRadius * 2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        image: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/The_Earth_seen_from_Apollo_17.jpg/600px-The_Earth_seen_from_Apollo_17.jpg'),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: kColorPrimary.withOpacity(0.6),
                          blurRadius: 50,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          center: const Alignment(-0.3, -0.3),
                          radius: 1.3,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.3),
                            Colors.black.withOpacity(0.7),
                          ],
                          stops: const [0.4, 0.85, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }

            final double size = 50 * item.scale;
            if (size < 10) return const SizedBox();

            return Positioned(
              left: (MediaQuery.of(context).size.width / 2) + item.x - (size / 2),
              top: 250 + item.y - (size / 2),
              child: Opacity(
                opacity: item.opacity,
                child: Transform.scale(
                  scale: item.scale,
                  child: GestureDetector(
                    onTap: () => _showProfile(item.person!),
                    child: Hero(
                      tag: 'avatar_${item.person!.id}',
                      flightShuttleBuilder: (
                          flightContext,
                          animation,
                          flightDirection,
                          fromHeroContext,
                          toHeroContext,
                          ) {
                        return ClipOval(
                          child: Image.network(item.person!.imageUrl, fit: BoxFit.cover),
                        );
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                          image: DecorationImage(
                            image: NetworkImage(item.person!.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}