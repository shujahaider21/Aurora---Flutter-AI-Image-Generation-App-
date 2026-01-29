class GenerationModel {
  String id;
  String prompt;
  String filePath; // Local path where image is saved
  DateTime date;

  GenerationModel({
    required this.id,
    required this.prompt,
    required this.filePath,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'prompt': prompt,
    'filePath': filePath,
    'date': date.toIso8601String(),
  };

  factory GenerationModel.fromJson(Map<String, dynamic> json) =>
      GenerationModel(
        id: json['id'],
        prompt: json['prompt'],
        filePath: json['filePath'],
        date: DateTime.parse(json['date']),
      );
}
