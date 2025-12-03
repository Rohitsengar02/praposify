import 'package:flutter_riverpod/flutter_riverpod.dart';

class DocumentModel {
  final String title;
  final String clientName;
  final String content;

  DocumentModel({this.title = '', this.clientName = '', this.content = ''});

  DocumentModel copyWith({String? title, String? clientName, String? content}) {
    return DocumentModel(
      title: title ?? this.title,
      clientName: clientName ?? this.clientName,
      content: content ?? this.content,
    );
  }
}

class DocumentNotifier extends StateNotifier<DocumentModel> {
  DocumentNotifier()
    : super(
        DocumentModel(
          title: 'Untitled Proposal',
          clientName: 'Client Name',
          content: 'Proposal content goes here...',
        ),
      );

  void updateTitle(String title) {
    state = state.copyWith(title: title);
  }

  void updateClientName(String name) {
    state = state.copyWith(clientName: name);
  }

  void updateContent(String content) {
    state = state.copyWith(content: content);
  }
}

final documentProvider = StateNotifierProvider<DocumentNotifier, DocumentModel>(
  (ref) {
    return DocumentNotifier();
  },
);
