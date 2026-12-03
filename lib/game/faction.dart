enum Faction {
  red('Đội Đỏ'),
  blue('Đội Xanh'),
  neutral('Trung lập'),
  trap('Bẫy đen');

  const Faction(this.label);

  final String label;

  Faction get opponent => switch (this) {
    red => blue,
    blue => red,
    _ => throw StateError('Chỉ hai đội có lượt chơi.'),
  };
}
