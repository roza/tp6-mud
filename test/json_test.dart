import 'package:mud/thing.dart';
import 'package:test/test.dart';

void main() {
    test('Thing.toJson', () {
        final t = Thing('épée', volume: 3);
        expect(t.toJson(), equals({'name': 'épée', 'volume': 3}));
    });

    test('Thing.fromJson', () {
        final t = Thing.fromJson({'name': 'épée', 'volume': 3});
        expect(t.name, equals('épée'));
        expect(t.volume, equals(3));
    });
}
