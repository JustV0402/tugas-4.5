import 'package:flutter/material.dart';
import '../models/task_model.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Workspace: Project Tracker',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('1. Tim Proyek'),
              _buildStandardListView(),
              const SizedBox(height: 24),
              _buildSectionTitle('2. Backlog Tugas'),
              _buildBuilderListView(),
              const SizedBox(height: 24),
              _buildSectionTitle('3. Log Aktivitas'),
              _buildSeparatedListView(),
              const SizedBox(height: 24),
              _buildSectionTitle('4. Deadline Mendesak'),
              _buildCustomListView(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF323232),
        ),
      ),
    );
  }

  Widget _buildStandardListView() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        children: teamMembers.map((member) => Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Chip(
            label: Text(member, style: const TextStyle(fontSize: 12)),
            backgroundColor: const Color(0xFFE2E8F0),
            side: BorderSide.none,
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildBuilderListView() {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: mockTasks.length,
      itemBuilder: (context, index) {
        final task = mockTasks[index];
        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: ListTile(
            leading: const Icon(Icons.assignment, color: Color(0xFF0F4C75)),
            title: Text(task.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('Assignee: ${task.assignee}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: task.status == 'Done' ? Colors.green[100] : Colors.orange[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                task.status,
                style: TextStyle(
                  fontSize: 12,
                  color: task.status == 'Done' ? Colors.green[800] : Colors.orange[800],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSeparatedListView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: mockActivities.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.history, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    mockActivities[index],
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCustomListView() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFFFFEAEA),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: ListView.custom(
        padding: const EdgeInsets.all(8),
        childrenDelegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Peringatan: Laporan Audit (H-$index)',
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          },
          childCount: 3,
        ),
      ),
    );
  }
}