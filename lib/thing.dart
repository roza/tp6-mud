/// Une chose que l'on peut ranger dans une boite.
class Thing {
  String name;
  final int volume;

  Thing(this.name, {this.volume = 0});

  bool hasName(String name) => this.name == name;

  factory Thing.fromJson(Map<String, dynamic> json) {
    return Thing(json['name'] as String, volume: json['volume'] as int);
  }

  Map<String, dynamic> toJson() => {'name': name, 'volume': volume};

  @override
  String toString() => name;
}
