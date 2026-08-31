enum SizeEnum {
  small(name: 'Small', shortName: 'S'),
  medium(name: 'Medium', shortName: 'M'),
  large(name: 'Large', shortName: 'L');

  final String name;
  final String shortName;

  const SizeEnum({required this.name, required this.shortName,});
}