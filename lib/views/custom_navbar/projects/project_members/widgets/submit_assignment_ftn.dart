import 'package:flutter/material.dart';

import '../../../../../controllers/project_controller.dart';
import '../../../../../models/project_model.dart';

void submitAssignment(
  BuildContext context,
  ProjectController controller,
  ProjectModel project,
  List<EligibleCompanyMember> candidates,
) {
  final Set<String> selectedIds = {'ecm-mc'};
  ProjectMemberRole selectedRole = ProjectMemberRole.worker;
  final chosen = candidates
      .where(
        (c) =>
            selectedIds.contains(c.id) &&
            !controller.isMemberInProject(project.id, c.email),
      )
      .toList();

  if (chosen.isEmpty) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Select at least one eligible company member.'),
        ),
      );
    return;
  }

  controller.addMembersToProject(
    projectId: project.id,
    selected: chosen,
    role: selectedRole,
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          'Added ${chosen.length} ${chosen.length == 1 ? 'member' : 'members'} to ${project.name}',
        ),
      ),
    );
  Navigator.of(context).pop();
}
