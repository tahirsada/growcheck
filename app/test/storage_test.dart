import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:child_dev_screening/src/scoring.dart';
import 'package:child_dev_screening/src/storage.dart';

ScreeningRecord rec(String id, String name, DateTime at, {bool done = true, String zone = 'Green'}) => ScreeningRecord(
      id: id,
      createdAt: at,
      updatedAt: at,
      child: ChildInfo(parentName: 'Parent', childName: name, dob: DateTime(2023, 1, 15)),
      groupId: 'g2',
      answers: {'A_worry': const Answer.single(1), 'A_home_languages': const Answer.multi([0, 7])},
      completed: done,
      zone: zone,
      scores: {'developmental': 3, 'developmentalMax': 25},
    );

void main() {
  late HistoryRepository repo;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    repo = HistoryRepository(await SharedPreferences.getInstance());
  });

  test('completed screenings are saved and listed newest first', () async {
    await repo.save(rec('1', 'Ali', DateTime(2026, 1, 1)));
    await repo.save(rec('2', 'Sara', DateTime(2026, 3, 1), zone: 'Grey'));
    await repo.save(rec('3', 'Ali', DateTime(2026, 6, 1), zone: 'Orange'));
    final h = repo.history();
    expect(h.map((e) => e.id), ['3', '2', '1']);
    expect(h.first.zone, 'Orange');
    expect(h.first.answers['A_home_languages']!.multi, [0, 7]);
    expect(h.first.child.childName, 'Ali');
  });

  test('drafts are kept separately and can be resumed then completed', () async {
    final d = rec('d', 'Ali', DateTime(2026, 2, 1), done: false);
    await repo.save(d);
    expect(repo.drafts().single.id, 'd');
    expect(repo.history(), isEmpty);
    final loaded = repo.byId('d')!;
    loaded.answers['B_11'] = const Answer.single(0);
    loaded.completed = true;
    await repo.save(loaded);
    expect(repo.drafts(), isEmpty);
    expect(repo.history().single.answers['B_11']!.option, 0);
  });

  test('group by child and delete', () async {
    await repo.save(rec('1', 'Ali', DateTime(2026, 1, 1)));
    await repo.save(rec('2', 'ali ', DateTime(2026, 2, 1)));
    await repo.save(rec('3', 'Sara', DateTime(2026, 3, 1)));
    final g = repo.byChild();
    expect(g.length, 2);
    expect(g.values.firstWhere((v) => v.first.child.childName.trim().toLowerCase() == 'ali').length, 2);
    await repo.delete('2');
    expect(repo.history().length, 2);
    await repo.clear();
    expect(repo.history(), isEmpty);
  });

  test('records survive a JSON round trip', () {
    final r = rec('x', 'Zara', DateTime(2026, 5, 5, 10, 30));
    final back = ScreeningRecord.fromJson(r.toJson());
    expect(back.createdAt, r.createdAt);
    expect(back.child.dob, r.child.dob);
    expect(back.scores['developmental'], 3);
    expect(back.child.ageMonthsAt(DateTime(2026, 1, 14)), 35);
    expect(back.child.ageMonthsAt(DateTime(2026, 1, 15)), 36);
  });

  test('child sex "Other" is saved and loaded', () {
    final r = rec('o1', 'Sam', DateTime(2026, 6, 1, 9, 0));
    final j = r.toJson();
    (j['child'] as Map)['sex'] = 'o';
    expect(ScreeningRecord.fromJson(j).child.sex, 'o');
  });
}
