// ============================================================
//  Flutter UI Lab — Task 1: ToDo List UI
//  Roll No : 20k-1069
//  Name    : Abdul Hadi Arbi
//  Widgets : Scaffold, AppBar, ListView, ListTile, Card,
//            Checkbox, FloatingActionButton, LinearProgressIndicator,
//            FilterChip, CircleAvatar, Dismissible, ModalBottomSheet,
//            TextField, ChoiceChip, Row, Column, Container, Icon
// ============================================================

import 'package:flutter/material.dart';

// ── Data Model ───────────────────────────────────────────────
class TodoItem {
  String title;
  String category;
  bool isDone;
  Color categoryColor;
  int priority; // 1=High 2=Medium 3=Low

  TodoItem({
    required this.title,
    required this.category,
    required this.isDone,
    required this.categoryColor,
    required this.priority,
  });
}

// ── Screen ───────────────────────────────────────────────────
class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final TextEditingController _taskCtrl = TextEditingController();
  String _selCategory = 'Personal';
  int _selPriority = 2;
  String _filter = 'All';

  final List<String> _categories = [
    'All', 'Work', 'Personal', 'Shopping', 'Health'
  ];
  final List<Color> _categoryColors = [
    Colors.deepPurple,
    const Color(0xFF4CAF50),
    const Color(0xFF2196F3),
    const Color(0xFFFF9800),
    const Color(0xFFE91E63),
  ];

  final List<TodoItem> _todos = [
    TodoItem(title: 'Complete Flutter lab assignment', category: 'Work', isDone: false, categoryColor: Color(0xFF4CAF50), priority: 1),
    TodoItem(title: 'Buy groceries for the week', category: 'Shopping', isDone: true, categoryColor: Color(0xFFFF9800), priority: 3),
    TodoItem(title: 'Morning jog — 5 km', category: 'Health', isDone: false, categoryColor: Color(0xFFE91E63), priority: 2),
    TodoItem(title: 'Call mom on Sunday', category: 'Personal', isDone: true, categoryColor: Color(0xFF2196F3), priority: 2),
    TodoItem(title: 'Read "Clean Code" chapter 4', category: 'Personal', isDone: false, categoryColor: Color(0xFF2196F3), priority: 3),
    TodoItem(title: 'Fix the login screen bug', category: 'Work', isDone: false, categoryColor: Color(0xFF4CAF50), priority: 1),
    TodoItem(title: 'Yoga session at 7 pm', category: 'Health', isDone: true, categoryColor: Color(0xFFE91E63), priority: 2),
  ];

  List<TodoItem> get _filtered =>
      _filter == 'All' ? _todos : _todos.where((t) => t.category == _filter).toList();

  int get _doneCount => _todos.where((t) => t.isDone).length;
  double get _progress => _todos.isEmpty ? 0 : _doneCount / _todos.length;

  String _priorityLabel(int p) => p == 1 ? 'High' : p == 2 ? 'Medium' : 'Low';
  Color _priorityColor(int p) => p == 1 ? Colors.red.shade400 : p == 2 ? Colors.orange.shade400 : Colors.green.shade400;

  IconData _categoryIcon(String cat) {
    switch (cat) {
      case 'Work': return Icons.work_outline_rounded;
      case 'Shopping': return Icons.shopping_bag_outlined;
      case 'Health': return Icons.favorite_border_rounded;
      default: return Icons.person_outline_rounded;
    }
  }

  void _showAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
            left: 24, right: 24, top: 24,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24),
        child: StatefulBuilder(
          builder: (ctx2, setModal) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 20),
              const Text('New Task',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: _taskCtrl,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'What needs to be done?',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none),
                  prefixIcon: const Icon(Icons.edit_note_rounded),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Category',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _categories.skip(1).toList().asMap().entries.map((e) {
                  final cat = e.value;
                  final color = _categoryColors[e.key + 1];
                  final sel = _selCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: sel,
                    selectedColor: color.withOpacity(0.2),
                    labelStyle: TextStyle(
                        color: sel ? color : Colors.grey.shade600,
                        fontWeight: sel ? FontWeight.bold : FontWeight.normal),
                    onSelected: (_) => setModal(() => _selCategory = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              const Text('Priority',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: [1, 2, 3].map((p) {
                  final sel = _selPriority == p;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_priorityLabel(p)),
                      selected: sel,
                      selectedColor: _priorityColor(p).withOpacity(0.2),
                      labelStyle: TextStyle(
                          color: sel ? _priorityColor(p) : Colors.grey,
                          fontWeight: sel ? FontWeight.bold : FontWeight.normal),
                      onSelected: (_) => setModal(() => _selPriority = p),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.add_task),
                  label: const Text('Add Task'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF6C4AB6),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    if (_taskCtrl.text.trim().isNotEmpty) {
                      final catIdx = _categories.skip(1).toList().indexOf(_selCategory);
                      setState(() {
                        _todos.add(TodoItem(
                          title: _taskCtrl.text.trim(),
                          category: _selCategory,
                          isDone: false,
                          categoryColor: _categoryColors[catIdx + 1],
                          priority: _selPriority,
                        ));
                      });
                      _taskCtrl.clear();
                      Navigator.pop(ctx2);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C4AB6),
        foregroundColor: Colors.white,
        title: const Text('My Tasks',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text('20k-1069',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.8), fontSize: 12)),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6C4AB6), Color(0xFF8D72E1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6C4AB6).withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Good day! 👋',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 4),
                        const Text('Abdul Hadi Arbi',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        Text('Roll No: 20k-1069',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12)),
                      ],
                    ),
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: const Text('AH',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('$_doneCount of ${_todos.length} tasks done',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13)),
                    Text('${(_progress * 100).toInt()}%',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: Colors.white.withOpacity(0.3),
                    color: Colors.white,
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),

          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _categories.asMap().entries.map((e) {
                  final cat = e.value;
                  final color = e.key == 0
                      ? const Color(0xFF6C4AB6)
                      : _categoryColors[e.key];
                  final sel = _filter == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(cat),
                      selected: sel,
                      onSelected: (_) => setState(() => _filter = cat),
                      selectedColor: color.withOpacity(0.15),
                      checkmarkColor: color,
                      labelStyle: TextStyle(
                          color: sel ? color : Colors.grey.shade600,
                          fontWeight: sel ? FontWeight.bold : FontWeight.normal),
                      side: BorderSide(
                          color: sel ? color : Colors.grey.shade300),
                      backgroundColor: Colors.white,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '$_filter Tasks  (${_filtered.length})',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF3D2C8D)),
            ),
          ),
          const SizedBox(height: 8),

          // Task list
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.task_alt,
                            size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 12),
                        Text('No tasks here!',
                            style: TextStyle(
                                color: Colors.grey.shade400, fontSize: 16)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filtered.length,
                    itemBuilder: (ctx, i) {
                      final todo = _filtered[i];
                      return Dismissible(
                        key: ValueKey(todo.title + i.toString()),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                              color: Colors.red.shade400,
                              borderRadius: BorderRadius.circular(16)),
                          alignment: Alignment.centerRight,
                          child: const Icon(Icons.delete_outline,
                              color: Colors.white, size: 28),
                        ),
                        onDismissed: (_) =>
                            setState(() => _todos.remove(todo)),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2)),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            leading: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                  color: todo.categoryColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12)),
                              child: Icon(_categoryIcon(todo.category),
                                  color: todo.categoryColor, size: 22),
                            ),
                            title: Text(
                              todo.title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                decoration: todo.isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: todo.isDone
                                    ? Colors.grey.shade400
                                    : Colors.black87,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                        color: todo.categoryColor
                                            .withOpacity(0.1),
                                        borderRadius:
                                            BorderRadius.circular(6)),
                                    child: Text(todo.category,
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: todo.categoryColor,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                        color: _priorityColor(todo.priority),
                                        shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(_priorityLabel(todo.priority),
                                      style: TextStyle(
                                          fontSize: 11,
                                          color:
                                              _priorityColor(todo.priority))),
                                ],
                              ),
                            ),
                            trailing: Transform.scale(
                              scale: 1.1,
                              child: Checkbox(
                                value: todo.isDone,
                                onChanged: (val) => setState(
                                    () => todo.isDone = val ?? false),
                                activeColor: const Color(0xFF6C4AB6),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSheet,
        backgroundColor: const Color(0xFF6C4AB6),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Task',
            style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 6,
      ),
    );
  }
}
