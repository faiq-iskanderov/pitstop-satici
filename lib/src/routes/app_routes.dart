enum AppRoutes {
  onboarding(path: "/onboarding"),
  welcomeMobile(path: "/welcomeMobile"),
  otp(path: "/otp"),
  register(path: "/register"),
  gettingStarted(path: '/gettingStarted'),
  mainWrapper(path: '/mainWrapper'),
  brand(path: '/brand'),
  model(path: '/model'),
  year(path: '/year'),
  noInternet(path: '/noInternet'),
  splash(path: '/splash'),
  faq(path: '/faq'),
  notifications(path: '/notifications'),
  sorguyarat(path: '/sorguYarat'),
  sellerType(path: '/sellerType'),
  saticiRegister(path: '/saticiRegister'),
  magazaRegister(path: '/magazaRegister');

  final String path;
  const AppRoutes({required this.path});
}