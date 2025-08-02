// class Listmodel {
//   final int userId;
//   final int id;
//   final String title;
//   final String body;

//   ListModel({
//     required this.userId,
//     required this.id,
//     required this.title,
//     required this.body,
//   });
//   factory Listmodel.fromJson(Map<String, dynamic> json) {
//     return Listmodel(
//       userId: json['userId'],
//       id: json['id'],
//       title: json['title'],
//       body: json['body'],
//     );
//   }
// }

class ListsModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  ListsModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });
  factory ListsModel.fromJson(Map<String, dynamic> json) {
    return ListsModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
