import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_isi_olcer/oyun_isi_olcer.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(isiOlcerConfig.title.length, 33);
    expect(isiOlcerConfig.tagline.length, 33);
    for (final s in isiOlcerConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(isiOlcerConfig.gameId, isiOlcerId);
    expect(isiOlcerRules.gameId, isiOlcerId);
  });

  test('desteler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(isiOlcerRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: isiOlcerId, optionalMechanics: isiOlcerRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(isiOlcerRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
