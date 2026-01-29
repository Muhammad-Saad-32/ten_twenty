class MovieImageModel {
  final String filePath;

  MovieImageModel({required this.filePath});

  factory MovieImageModel.fromJson(Map<String, dynamic> json) {
    return MovieImageModel(filePath: json['file_path']);
  }
}