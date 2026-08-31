enum SizeEnum {
  small(name: 'Small', shortName: 'S'),
  medium(name: 'Medium', shortName: 'M'),
  large(name: 'Large', shortName: 'L'),
  extraLarge(name: 'Extra Large', shortName: 'XL');
  ///I can add a new size here 

  final String name;
  final String shortName;

  const SizeEnum({required this.name, required this.shortName,});
}