import 'package:mud/thing.dart';
import 'package:test/test.dart';

void main() {
 group('Thing et JSON', (){
    
    test('Thing.toJson', () {
        final t = Thing('épée', volume: 3);
        expect(t.toJson(), equals({'name': 'épée', 'volume': 3}));
    });

    test('Thing.fromJson', () {
        final t = Thing.fromJson({'name': 'épée', 'volume': 3});
        expect(t.name, equals('épée'));
        expect(t.volume, equals(3));
    });

    test('Thing.fromJson volume 0 par défaut', () {
        final t = Thing.fromJson({'name': 'épée'});
        expect(t.name, equals('épée'));
        expect(t.volume, equals(0));
    });

    test('Thing.fromJson FormatException si nom manque',(){
        expect(()=> Thing.fromJson({'volume':3}), throwsA(isA <FormatException>()));
    });

    test('Thing.fromJson FormatException si volume non int',(){
        expect(
            () => Thing.fromJson({'name': 'heaume','volume': 'gros'}), 
            throwsA(isA <FormatException>())
    );
    });
});
}
