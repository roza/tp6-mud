/// Une chose que l'on peut ranger dans une boite.
class Thing {
  String name;
  final int volume;

  Thing(this.name, {this.volume = 0});

  bool hasName(String name) => this.name == name;

  factory Thing.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    if (name is! String){
      throw FormatException('Chose sans nom : $json');
    }
    final volume = json['volume'] ?? 0;
    if (volume is! int){
      throw FormatException('Volume incorrect : $json');
    }

    return Thing(name, volume: volume);
  }

  Map<String, dynamic> toJson() => {'name': name, 'volume': volume};

  @override
  String toString() => name;
}
