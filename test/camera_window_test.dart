import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/camera/camera_director.dart';
import 'package:narrow_haul/game/ship/flight_tuning.dart';

const _dt = 1 / 60;
final _box = CameraMode.classic.profile;

CameraInputs _at(double x, double y) => CameraInputs(
      shipX: x,
      shipY: y,
      velX: 0,
      velY: 0,
      launched: true,
      towing: false,
      viewHalfW: 15,
      viewHalfH: 7,
    );

CameraShot _hold(CameraDirector d, double x, double y, double seconds) {
  late CameraShot shot;
  for (var t = 0.0; t < seconds - 1e-9; t += _dt) {
    shot = d.update(_at(x, y), _dt);
  }
  return shot;
}

/// The classic camera window: the ship moves inside a box and the view
/// only scrolls by what it pushes past an edge.
void main() {
  test('the view holds still while the ship stays inside the box', () {
    final d = CameraDirector(_box)..reset(0, 0);
    final shot = _hold(d, 4, -2, 3);
    expect(shot.x, closeTo(0, 1e-6));
    expect(shot.y, closeTo(0, 1e-6));
    expect(shot.zoom, 1);
  });

  test('past an edge the view follows just enough to keep it on the edge',
      () {
    final d = CameraDirector(_box)..reset(0, 0);
    final shot = _hold(d, 10, 5, 3);
    expect(shot.x, closeTo(10 - 4.5, 1e-3));
    expect(shot.y, closeTo(5 - 2.1, 1e-3));
  });

  test('coming back inside does not pull the view back', () {
    final d = CameraDirector(_box)..reset(0, 0);
    _hold(d, 10, 0, 3);
    final shot = _hold(d, 6, 0, 3);
    expect(shot.x, closeTo(5.5, 1e-3));
  });

  test('a box with no lead or zoom counts as a still camera', () {
    expect(_box.isStatic, isTrue);
  });
}
