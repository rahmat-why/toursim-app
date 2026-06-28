class Province {
  final String provinceId;
  final String name;

  Province({
    required this.provinceId,
    required this.name,
  });

  factory Province.fromJson(
    Map<String, dynamic> json,
  ) {
    return Province(
      provinceId:
          json['ProvinceId']
              .toString(),
      name:
          json['Name'] ?? '',
    );
  }
}