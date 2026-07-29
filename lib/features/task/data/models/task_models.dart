import 'package:flutter/material.dart';

class TaskModel {
  final int id;
  final int userId;
  final String title;
  final String description;
  final String status;
  final String reason;
  final int revision;
  final String dueDate;
  final String submitDate;
  final String rejectedDate;
  final String approvedDate;
  final String attachment;
  final String createdAt;
  final String updatedAt;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.status,
    required this.reason,
    required this.revision,
    required this.dueDate,
    required this.submitDate,
    required this.rejectedDate,
    required this.approvedDate,
    required this.attachment,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      reason: json['reason'] ?? '',
      revision: json['revision'] ?? 0,
      dueDate: json['dueDate'] ?? '',
      submitDate: json['submitDate'] ?? '',
      rejectedDate: json['rejectedDate'] ?? '',
      approvedDate: json['approvedDate'] ?? '',
      attachment: json['attachment'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}

class TaskStatsModel {
  final int queue;
  final int inProgress;
  final int submitted;
  final int review;
  final int approved;
  final int rejected;
  final int total;

  TaskStatsModel({
    required this.queue,
    required this.inProgress,
    required this.submitted,
    required this.review,
    required this.approved,
    required this.rejected,
    required this.total,
  });

  factory TaskStatsModel.fromJson(Map<String, dynamic> json) {
    return TaskStatsModel(
      queue: json['queue'] ?? 0,
      inProgress: json['in_progress'] ?? 0,
      submitted: json['submitted'] ?? 0,
      review: json['review'] ?? 0,
      approved: json['approved'] ?? 0,
      rejected: json['rejected'] ?? 0,
      total: json['total'] ?? 0,
    );
  }
}
