class Abonelik {
  final String ad;
  final double aylikUcret;
  final int OdemeGunu;
  final bool aktifMi;

  Abonelik({
    required this.ad,
    required this.aylikUcret,
    required this.OdemeGunu,
    required this.aktifMi,
  });

  Map<String, dynamic> toJson() {
    return {
      'ad': ad,
      'aylikUcret': aylikUcret,
      'odemeGunu': OdemeGunu,
      'aktifMi': aktifMi,
    };
  }

  factory Abonelik.fromJson(Map<String, dynamic> json) {
    return Abonelik(
      ad: json['ad'] as String,
      aylikUcret: (json['aylikUcret'] as num).toDouble(),
      OdemeGunu: json['odemeGunu'] as int,
      aktifMi: json['aktifMi'] as bool,
    );
  }
}
