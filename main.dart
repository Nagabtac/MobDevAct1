// 02 Enums & Extensions

enum Priority { low, mid, high }

extension PriorityExtension on Priority {
  String get label {
    switch (this) {
      case Priority.low:
        return "Low";
      case Priority.mid:
        return "Mid";
      case Priority.high:
        return "High";
    }
  }
}

enum Category { personal, work, health, creative }

extension CategoryExtension on Category {
  String get emoji {
    switch (this) {
      case Category.personal:
        return "🌿";
      case Category.work:
        return "⚡";
      case Category.health:
        return "❤️";
      case Category.creative:
        return "🎨";
    }
  }
}

// 03 Classes & Constructors

class Todo {
  final String id;
  final String text;
  final bool isDone;
  final Category category;
  final Priority priority;

  const Todo({
    required this.id,
    required this.text,
    required this.isDone,
    required this.category,
    required this.priority,
  });

  Todo copyWith({
    String? id,
    String? text,
    bool? isDone,
    Category? category,
    Priority? priority,
  }) {
    return Todo(
      id: id ?? this.id,
      text: text ?? this.text,
      isDone: isDone ?? this.isDone,
      category: category ?? this.category,
      priority: priority ?? this.priority,
    );
  }
}

// 05 Functions & Logic

List<Todo> addTodo(
  List<Todo> todos,
  String text,
  Category category,
  Priority priority,
) {
  final newTodo = Todo(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    text: text,
    isDone: false,
    category: category,
    priority: priority,
  );
  return [...todos, newTodo];
}

List<Todo> deleteTodo(List<Todo> todos, String id) {
  return todos.where((t) => t.id != id).toList();
}

List<Todo> toggleTodo(List<Todo> todos, String id) {
  return todos.map((t) {
    if (t.id == id) {
      return t.copyWith(isDone: !t.isDone);
    }
    return t;
  }).toList();
}

// 🚀 Challenge Extensions (Optional)

void sortTodosByPriority(List<Todo> todos) {
  todos.sort((a, b) => b.priority.index.compareTo(a.priority.index));
}

int countByCategory(List<Todo> todos, Category cat) {
  return todos.where((t) => t.category == cat).length;
}

double progress(List<Todo> todos) {
  if (todos.isEmpty) return 0.0;
  final done = todos.where((t) => t.isDone).length;
  return done / todos.length;
}

void main() {
  // 01 Variables & Types
  String taskText = "Buy groceries";
  print('Task text: $taskText');

  bool isDone = false;
  print('Is done: $isDone');

  final String id = "todo-001";
  print('ID: $id');
  // id = "todo-002"; // This would cause an error because id is final

  String? dueDate = null;
  print('Due Date: $dueDate');

  // Enums test
  Priority myPriority = Priority.high;
  print('Priority enum: $myPriority, label: ${myPriority.label}');
  print('Category enum: ${Category.personal}, emoji: ${Category.personal.emoji}');

  // 04 Collections & Functional Style
  List<Todo> todos = [
    Todo(
        id: "1",
        text: "Morning run",
        isDone: false,
        category: Category.health,
        priority: Priority.mid),
    Todo(
        id: "2",
        text: "Design review",
        isDone: false,
        category: Category.work,
        priority: Priority.high),
    Todo(
        id: "3",
        text: "Read 30 pages",
        isDone: true,
        category: Category.personal,
        priority: Priority.low),
  ];

  final doneTodos = todos.where((t) => t.isDone).toList();
  print("Done: ${doneTodos.length}");

  final textList = todos.map((t) => t.text).toList();
  print('Text list: $textList');

  bool hasUrgent = todos.any((t) => t.priority == Priority.high);
  print("Has urgent task: $hasUrgent");

  final updatedTodos = [
    ...todos,
    Todo(
        id: "4",
        text: "Sketch logos",
        isDone: false,
        category: Category.creative,
        priority: Priority.mid),
  ];
  print("Total todos in updated list: ${updatedTodos.length}");

  // Testing Functions & Logic
  print('\n--- Testing Core Actions ---');
  var appTodos = [...todos]; // copy to test with
  
  // Add
  appTodos = addTodo(appTodos, "Buy coffee", Category.personal, Priority.low);
  print("After add: ${appTodos.length} todos");
  
  // Toggle
  appTodos = toggleTodo(appTodos, appTodos.first.id);
  print("First todo done: ${appTodos.first.isDone}");
  
  // Delete
  appTodos = deleteTodo(appTodos, appTodos.last.id);
  print("After delete: ${appTodos.length} todos");

  // Testing bonus extensions
  print('\n--- Testing Bonus Extensions ---');
  sortTodosByPriority(appTodos);
  print('Sorted priorities: ${appTodos.map((t) => t.priority.label).toList()}');
  
  int personalCount = countByCategory(appTodos, Category.personal);
  print('Personal category count: $personalCount');
  
  double p = progress(appTodos);
  print('Progress: ${(p * 100).toStringAsFixed(1)}%');
}
