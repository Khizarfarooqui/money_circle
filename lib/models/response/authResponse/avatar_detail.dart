class AvatarDetail {
  static String keyGender = 'gender';
  static String keyAgeGroup = 'ageGroup';
  static String keySkinColor = 'skinColor';
  static String keyOutFitColor = 'outFitColor';
  static String keyHair = 'hair';
  static String keyGlasses = 'glasses';

  AvatarDetail({
    this.gender,
    this.ageGroup,
    this.skinColor,
    this.outFitColor,
    this.hair,
    this.glasses,
  });

  AvatarDetail.fromJson(dynamic json) {
    gender = json[keyGender];
    ageGroup = json[keyAgeGroup];
    skinColor = json[keySkinColor];
    outFitColor = json[keyOutFitColor];
    hair = json[keyHair];
    glasses = json[keyGlasses];
  }

  String? gender;
  String? ageGroup;
  String? skinColor;
  String? outFitColor;
  String? hair;
  bool? glasses;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (gender != null && gender!.isNotEmpty) map[keyGender] = gender;
    if (ageGroup != null && ageGroup!.isNotEmpty) map[keyAgeGroup] = ageGroup;
    if (skinColor != null && skinColor!.isNotEmpty) {
      map[keySkinColor] = skinColor;
    }
    if (outFitColor != null && outFitColor!.isNotEmpty) {
      map[keyOutFitColor] = outFitColor;
    }
    if (hair != null && hair!.isNotEmpty) map[keyHair] = hair;
    if (glasses != null) map[keyGlasses] = glasses;
    return map;
  }

  static Map<String, dynamic> mock() => {
        "gender": "male",
        "ageGroup": "adult",
        "skinColor": "#E8B297",
        "outFitColor": "#f9ba13",
        "hair": "short hair",
        "glasses": false
      };
}
