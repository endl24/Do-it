import '../../models/todo.dart';

/// 이관 대상의 스냅샷·소유 계정·서버 저장 완료 여부를 보관한다.
class TodoMigrationRecord {
  /// 소유 계정 [uid], 이관할 할 일 [todos], 서버 저장 완료 여부 [isCompleted]로 기록을 만든다. 할 일 목록은 고칠 수 없게 복사해 둔다.
  TodoMigrationRecord({
    required this.uid,
    required Iterable<Todo> todos,
    this.isCompleted = false,
  }) : todos = List.unmodifiable(todos);

  final String uid;
  final List<Todo> todos;
  final bool isCompleted;
}

/// 이관 중 앱이 종료돼도 같은 스냅샷과 계정으로 재개할 수 있도록 기록한다.
abstract interface class TodoMigrationJournal {
  /// 마지막으로 남긴 이관 기록을 읽는다. 기록이 없으면 null을 돌려준다.
  Future<TodoMigrationRecord?> read();

  /// 이관 기록 [record]를 저장해 이전 기록을 바꾼다.
  Future<void> write(TodoMigrationRecord record);
}
