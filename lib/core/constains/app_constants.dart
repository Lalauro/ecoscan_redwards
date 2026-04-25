class AppConstants{
  AppConstants._();

  static const String appName = "EcoScan Rewards";
  static const String appVersion = "1.0.0";

  //roles
  static const String roleAdmin = "admin";
  static const String roleRecycler = "recycler";

  //Materiales reciclables
  static const String materialPlastic = "Plástico";
  static const String materialGlass = "Vidrio";
  static const String materialMetal = "Metal";
  static const String materialCardboard = "Cartón";
  static const String materialPaper = "Papel";
  static const String materialOther = "Otros";
  
  static const List<String> materials = [
    materialPlastic,
    materialGlass,
    materialMetal,
    materialCardboard,
    materialPaper,
    materialOther
  ];

  //Puntos por material
  static const Map<String, int> pointsPerMaterial = {
    materialPlastic: 10,
    materialGlass: 15,
    materialMetal: 20,
    materialCardboard: 8,
    materialPaper: 5,
    materialOther: 2
  };

  //Umbrales ML Kit
  static const double minConfidenceThreshold = 0.55; // Umbral de confianza para reconocimiento de materiales 
  static const double highConfidenceThreshold = 0.75; // Umbral de tamaño para considerar un objeto como reciclable

  //DB
  static const String dbName = "ecoscan_rewards.db";
  static const int dbVersion = 1; 

  //SharedPreferences keys
  static const String prefUserId = "user_id";
  static const String prefUserRole = "user_role";
  static const String prefUserName = "user_name";
}