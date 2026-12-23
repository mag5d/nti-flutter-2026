class RadioItemModel {
  final String name;
  final bool isReciter;

  const RadioItemModel({
    required this.name,
    required this.isReciter,
  });

  static const List<RadioItemModel> radioStations = [
    RadioItemModel(name: 'Radio Ibrahim Al-Akdar', isReciter: false),
    RadioItemModel(name: 'Radio Al-Qaria Yassen', isReciter: false),
    RadioItemModel(name: 'Radio Ahmed Al-trabulsi', isReciter: false),
    RadioItemModel(name: 'Radio Addokali Mohammad Alalim', isReciter: false),
    RadioItemModel(name: 'Radio Abdulbasit Abdulsamad', isReciter: false),
    RadioItemModel(name: 'Radio Mishary Rashid Alafasy', isReciter: false),
    RadioItemModel(name: 'Radio Maher Al-Muaiqly', isReciter: false),
  ];

  static const List<RadioItemModel> reciters = [
    RadioItemModel(name: 'Ibrahim Al-Akdar', isReciter: true),
    RadioItemModel(name: 'Akram Alalaqmi', isReciter: true),
    RadioItemModel(name: 'Majed Al-Enezi', isReciter: true),
    RadioItemModel(name: 'Malik shaibat Alhamed', isReciter: true),
    RadioItemModel(name: 'Saad Al-Ghamdi', isReciter: true),
    RadioItemModel(name: 'Yasser Al-Dosari', isReciter: true),
    RadioItemModel(name: 'Abdulrahman Al-Sudais', isReciter: true),
  ];
}
