import 'package:flutter/material.dart';

// ─── Enums & Extensions ───────────────────────────────────────────────────────

enum Priority { low, mid, high }

extension PriorityExtension on Priority {
  String get label {
    switch (this) {
      case Priority.low:
        return 'Low';
      case Priority.mid:
        return 'Mid';
      case Priority.high:
        return 'High';
    }
  }

  Color get color {
    switch (this) {
      case Priority.low:
        return const Color(0xFF4CAF50);
      case Priority.mid:
        return const Color(0xFFFF9800);
      case Priority.high:
        return const Color(0xFFF44336);
    }
  }

  IconData get icon {
    switch (this) {
      case Priority.low:
        return Icons.arrow_downward_rounded;
      case Priority.mid:
        return Icons.remove_rounded;
      case Priority.high:
        return Icons.arrow_upward_rounded;
    }
  }
}

enum Category { personal, work, health, creative }

extension CategoryExtension on Category {
  String get emoji {
    switch (this) {
      case Category.personal:
        return '🌿';
      case Category.work:
        return '⚡';
      case Category.health:
        return '❤️';
      case Category.creative:
        return '🎨';
    }
  }

  String get label {
    switch (this) {
      case Category.personal:
        return 'Personal';
      case Category.work:
        return 'Work';
      case Category.health:
        return 'Health';
      case Category.creative:
        return 'Creative';
    }
  }

  Color get color {
    switch (this) {
      case Category.personal:
        return const Color(0xFF66BB6A);
      case Category.work:
        return const Color(0xFF42A5F5);
      case Category.health:
        return const Color(0xFFEF5350);
      case Category.creative:
        return const Color(0xFFAB47BC);
    }
  }
}

// ─── Todo Model ───────────────────────────────────────────────────────────────

class Todo {
  final String id;
  final String text;
  final bool isDone;
  final Category category;
  final Priority priority;
  final String? dueDate;

  const Todo({
    required this.id,
    required this.text,
    required this.isDone,
    required this.category,
    required this.priority,
    this.dueDate,
  });

  Todo copyWith({
    String? id,
    String? text,
    bool? isDone,
    Category? category,
    Priority? priority,
    String? dueDate,
  }) {
    return Todo(
      id: id ?? this.id,
      text: text ?? this.text,
      isDone: isDone ?? this.isDone,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
    );
  }
}

// ─── Core Functions ────────────────────────────────────────────────────────────

List<Todo> addTodo(List<Todo> todos, String text, Category category, Priority priority) {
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
    if (t.id == id) return t.copyWith(isDone: !t.isDone);
    return t;
  }).toList();
}

double progress(List<Todo> todos) {
  if (todos.isEmpty) return 0.0;
  final done = todos.where((t) => t.isDone).length;
  return done / todos.length;
}

int countByCategory(List<Todo> todos, Category cat) {
  return todos.where((t) => t.category == cat).length;
}

// ─── App Entry ─────────────────────────────────────────────────────────────────

void main() {
  runApp(const MyFocusApp());
}

class MyFocusApp extends StatelessWidget {
  const MyFocusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Focus Todo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F1A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7C6FFF),
          secondary: Color(0xFF42E2B8),
          surface: Color(0xFF1A1A2E),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ─── Home Screen ───────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Todo> _todos = [
    const Todo(id: '1', text: 'Morning run', isDone: false, category: Category.health, priority: Priority.mid),
    const Todo(id: '2', text: 'Design review', isDone: false, category: Category.work, priority: Priority.high),
    const Todo(id: '3', text: 'Read 30 pages', isDone: true, category: Category.personal, priority: Priority.low),
    const Todo(id: '4', text: 'Sketch logos', isDone: false, category: Category.creative, priority: Priority.mid),
  ];

  Category? _filterCategory;
  final TextEditingController _textController = TextEditingController();
  Priority _selectedPriority = Priority.mid;
  Category _selectedCategory = Category.personal;

  List<Todo> get _filteredTodos {
    if (_filterCategory == null) return _todos;
    return _todos.where((t) => t.category == _filterCategory).toList();
  }

  void _addTodo() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _todos = addTodo(_todos, text, _selectedCategory, _selectedPriority);
    });
    _textController.clear();
    Navigator.of(context).pop();
  }

  void _toggle(String id) => setState(() => _todos = toggleTodo(_todos, id));
  void _delete(String id) => setState(() => _todos = deleteTodo(_todos, id));

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: const Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('New Task', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _textController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'What do you need to do?',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
                  filled: true,
                  fillColor: const Color(0xFF0F0F1A),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Priority:', style: TextStyle(color: Colors.white70)),
                  const SizedBox(width: 8),
                  ...Priority.values.map((p) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(p.label, style: const TextStyle(fontSize: 12)),
                      selected: _selectedPriority == p,
                      selectedColor: p.color,
                      onSelected: (_) => setModalState(() => _selectedPriority = p),
                    ),
                  )),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text('Category:', style: TextStyle(color: Colors.white70)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButton<Category>(
                      value: _selectedCategory,
                      dropdownColor: const Color(0xFF1A1A2E),
                      isExpanded: true,
                      items: Category.values.map((c) => DropdownMenuItem(
                        value: c,
                        child: Text('${c.emoji} ${c.label}', style: const TextStyle(color: Colors.white)),
                      )).toList(),
                      onChanged: (c) => setModalState(() => _selectedCategory = c!),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: _addTodo,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7C6FFF)),
              child: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = _todos.where((t) => t.isDone).length;
    final total = _todos.length;
    final prog = progress(_todos);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ─── Header ───────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('My Focus', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                          Text('$done of $total tasks done', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14)),
                        ],
                      ),
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7C6FFF), Color(0xFF42E2B8)],
                          ),
                        ),
                        child: Center(
                          child: Text('${(prog * 100).toInt()}%',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: prog,
                      minHeight: 8,
                      backgroundColor: Colors.white12,
                      valueColor: const AlwaysStoppedAnimation(Color(0xFF7C6FFF)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Category filter chips
                  SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _filterChip(null, 'All ✨'),
                        ...Category.values.map((c) => _filterChip(c, '${c.emoji} ${c.label}')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // ─── Todo List ────────────────────────────────────────────
            Expanded(
              child: _filteredTodos.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🎉', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text('No tasks here!',
                            style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 16)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredTodos.length,
                      itemBuilder: (ctx, i) => _TodoCard(
                        todo: _filteredTodos[i],
                        onToggle: () => _toggle(_filteredTodos[i].id),
                        onDelete: () => _delete(_filteredTodos[i].id),
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: const Color(0xFF7C6FFF),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Task'),
      ),
    );
  }

  Widget _filterChip(Category? cat, String label) {
    final selected = _filterCategory == cat;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _filterCategory = cat),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF7C6FFF) : Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? const Color(0xFF7C6FFF) : Colors.transparent),
          ),
          child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.white60, fontSize: 13)),
        ),
      ),
    );
  }
}

// ─── Todo Card ─────────────────────────────────────────────────────────────────

class _TodoCard extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _TodoCard({required this.todo, required this.onToggle, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(todo.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.red),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: todo.isDone ? Colors.white.withOpacity(0.04) : const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: todo.isDone ? Colors.white12 : todo.category.color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 26, height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: todo.isDone ? const Color(0xFF7C6FFF) : Colors.transparent,
                border: Border.all(
                  color: todo.isDone ? const Color(0xFF7C6FFF) : Colors.white38,
                  width: 2,
                ),
              ),
              child: todo.isDone
                  ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                  : null,
            ),
          ),
          title: Text(
            todo.text,
            style: TextStyle(
              color: todo.isDone ? Colors.white38 : Colors.white,
              decoration: todo.isDone ? TextDecoration.lineThrough : null,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: todo.category.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${todo.category.emoji} ${todo.category.label}',
                    style: TextStyle(color: todo.category.color, fontSize: 11),
                  ),
                ),
                const SizedBox(width: 8),
                // Priority badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: todo.priority.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(todo.priority.icon, size: 11, color: todo.priority.color),
                      const SizedBox(width: 3),
                      Text(todo.priority.label, style: TextStyle(color: todo.priority.color, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.white24, size: 20),
            onPressed: onDelete,
          ),
        ),
      ),
    );
  }
}
