import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../models/project_model.dart';

void submitAssignment({
  required BuildContext context,
  required Set<String> selectedIds,
  required ProjectMemberRole selectedRole,
  required List<EligibleCompanyMember> candidates,
  required Set<String> existingEmails,
}) {
  final validIds = selectedIds.where((id) {
    for (final c in candidates) {
      if (c.id == id && !existingEmails.contains(c.email.toLowerCase())) {
        return true;
      }
    }
    return false;
  }).toList();

  if (validIds.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Select at least one company member to add'),
        backgroundColor: AppColors.error,
      ),
    );
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        'Added ${validIds.length} member${validIds.length > 1 ? 's' : ''} as ${_roleTitle(selectedRole)}',
      ),
    ),
  );
  Navigator.of(context).pop();
}

String _roleTitle(ProjectMemberRole role) {
  return switch (role) {
    ProjectMemberRole.admin => 'Project Manager',
    ProjectMemberRole.worker => 'Worker',
    ProjectMemberRole.client => 'Client',
  };
}
