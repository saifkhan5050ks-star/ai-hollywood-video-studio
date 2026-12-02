
import 'package:flutter/material.dart';
import '../services/project_database.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  late Future<List<Map<String, dynamic>>> projectsFuture;

  @override
  void initState() {
    super.initState();
    loadProjects();
  }

  void loadProjects() {
    projectsFuture = ProjectDatabase.getProjects();
  }

  Future<void> deleteProject(int id) async {
    await ProjectDatabase.deleteProject(id);
    setState(() {
      loadProjects();
    });
  }

  void showProject(Map<String, dynamic> project) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(project['title'] ?? 'Untitled Project'),
        content: SingleChildScrollView(
          child: Text(
            '${project['story']}\n\n'
            'Mode: ${project['mode']}\n'
            'Length: ${project['length']}\n'
            'Quality: ${project['quality']}\n'
            'Ratio: ${project['ratio']}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: projectsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        final projects = snapshot.data ?? [];

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'My Projects',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your saved video projects appear here.',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 24),

            if (projects.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Column(
                    children: [
                      Icon(Icons.video_library_outlined, size: 48),
                      SizedBox(height: 14),
                      Text(
                        'No projects yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Start a new project from the Create tab.',
                      ),
                    ],
                  ),
                ),
              ),

            ...projects.map((project) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.video_library),
                  title: Text(
                    project['title'] ?? 'Untitled Project',
                  ),
                  subtitle: Text(
                    '${project['quality']} • '
                    '${project['ratio']} • '
                    '${project['length']}',
                  ),
                  onTap: () => showProject(project),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete Project?'),
                          content: const Text(
                            'Are you sure you want to delete this project?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        await deleteProject(project['id'] as int);
                      }
                    },
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
