class MediaResources {
  /* We lockup our class using this private constructor.
     For this we cannot instantiated. */
  MediaResources._();

  static const _baseIconsLocation = 'assets/icons';
  static const commonBackground = '$_baseIconsLocation/common-bg.png';

  static const _baseLottieLocation = 'assets/lottie';
  static const underMaintenance = '$_baseLottieLocation/under-maintenance.json';
  static const buildingBuild = '$_baseLottieLocation/building-build.json';
  static const maintenanceMode = '$_baseLottieLocation/maintenance-mode.json';

  static const _vectorsLocation = 'assets/vectors';
  static const bookSets = '$_vectorsLocation/book-sets.jpg';
  static const openBookTeaGlasses = '$_vectorsLocation/open-book-tea-glasses.jpg';
  static const openBookWhiteBg = '$_vectorsLocation/open-book-white-bg.jpg';

  static const _baseImages = 'assets/images';
  static const userAvatar = '$_baseImages/user_avatar.png';
}