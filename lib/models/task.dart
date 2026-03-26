class Task {
  String? id;
  String? task_name;
  String? task_where;
  int? tesk_person;
  bool? tesk_status;
  String? task_dudate;
  String? task_imge_url;

  Task({
    this.id,
    this.task_name,
    this.task_where,
    this.tesk_person,
    this.tesk_status,
    this.task_dudate,
    this.task_imge_url,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        task_name: json['task_name'],
        task_where: json['task_where'],
        tesk_person: json['tesk_person'],
        tesk_status: json['tesk_status'],
        task_dudate: json['task_dudate'],
        task_imge_url: json['task_imge_url'],
      );
}