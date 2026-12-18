import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
class LogModel extends Equatable {
  const LogModel({
    required this.title,
    required this.timestamp,
    required this.outcome,
    required this.note,
    required this.done,
  });
  final String title;
  final String outcome;
  final DateTime timestamp;
  final String note;
  final bool done;

  LogModel copyWith({
    String? title,
    DateTime? timestamp,
    String? note,
    bool? done,
  }) {
    return LogModel(
      title: title ?? this.title,
      outcome: outcome ?? this.outcome,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
      done: done ?? this.done,
    );
  }

  factory LogModel.fromJson(Map<String, dynamic> json) {
    return LogModel(
      title: json['title'],
      outcome: json['outcome'],
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
      done: json['done'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'outcome': outcome,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
      'done': done,
    };
  }

  @override
  List<Object?> get props => [title, timestamp, note, outcome, done];
}
