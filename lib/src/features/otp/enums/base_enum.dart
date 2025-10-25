enum BaseEnum {
  login(base: 'giris'),
  register(base: 'register');

  final String base;
  const BaseEnum({required this.base});
}