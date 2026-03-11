class Task {
  final String title;
  final String assignee;
  final String status;
  final String deadline;

  Task({
    required this.title,
    required this.assignee,
    required this.status,
    required this.deadline,
  });
}

final List<Task> mockTasks = [
  Task(
    title: "Evaluasi Framework COBIT 2019",
    assignee: "Vito",
    status: "In Progress",
    deadline: "Besok",
  ),
  Task(
    title: "Sinkronisasi Status via ClickUp",
    assignee: "Tim Dev",
    status: "To Do",
    deadline: "14 Mar",
  ),
  Task(
    title: "Bantu Revisi Laporan Fanny",
    assignee: "Vito",
    status: "Done",
    deadline: "Selesai",
  ),
];

final List<String> mockActivities = [
  "Memindahkan task ke In Progress",
  "Dokumen arsitektur sistem telah disetujui",
  "Sprint planning minggu ke-3 selesai",
];

final List<String> teamMembers = [
  "Vito (PM)",
  "Fanny (QA)",
  "Budi (Dev)",
  "Siti (UI/UX)"
];