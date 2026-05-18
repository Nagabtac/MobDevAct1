Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 1 of 16

GUIDED ACTIVITY

Dart Fundamentals
Building the Todo Data Layer from Scratch
Module 1 · 40 Points · 60 – 90 Minutes

Student Name:
___________________________________ Date: ____________________________________
Section / Class:
______________________________ Score: _____ / 40

📋 Activity Overview
In this activity you will build the data layer of a real Flutter todo app — entirely in Dart, with no Flutter
widgets. You will work in DartPad (dartpad.dev), which runs Dart in the browser with no installation
required.

🎯 Learning Goal
By the end of this activity you will be able to:
• Declare variables using correct types and null safety
• Define enums and add behaviour to them using extensions
• Create a class with fields, a constructor, and a copyWith method
• Manipulate a List<Todo> using functional methods
• Write functions that add, remove, and toggle todo items
When you finish, you will have a working Dart program that models a fully functioning todo list — the
exact same foundation used in the Flutter app built in class.

⚙ Setup Instructions
1. dartpad.dev
2. Delete all the default code in the editor.
3. You will type your code here, section by section.
4. Run ▶ button to test your code at any time.
5. Read each step carefully before writing code.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 2 of 16

01 Variables & Types
Learn how Dart stores data — 10 Points

Every piece of data in Dart lives in a variable. Before we build the Todo class, you need to understand
the building blocks: the types of data Dart can hold, how to declare them, and how null safety keeps
your code from crashing.

Background Reading
In Dart, every variable has a type. String stores text, int stores whole numbers, bool stores true/false. The
final keyword means "set once, never change." The const keyword means "set at compile time — always
the same." Adding a ? after any type (e.g. String?) makes it nullable — the variable can hold null
(nothing).

Step 1: Declare a task description
Create a variable called taskText of type String and assign it the value "Buy groceries". Then print it.
Write this code in DartPad:
void main() {
String taskText = "Buy groceries";
print(taskText);
}

💡 Hint: String is the type, taskText is the name, = assigns the value. Every Dart statement ends with a
semicolon.

Step 2: Add a bool for completion status
Add a second variable isDone of type bool set to false. Print both variables on separate lines.
Write this code in DartPad:
bool isDone = false;
print(isDone);

💡 Hint: bool only has two values: true or false — perfect for "is this task done?"

Step 3: Make the ID final
Add a final String variable called id. Assign it any text like "todo-001". Try changing it after assignment —
notice the error.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 3 of 16

Write this code in DartPad:
final String id = "todo-001";

💡 Hint: final means you can only set it once. After that, Dart will not let you reassign it.

Step 4: Add a nullable field
Add a variable called dueDate of type String? (nullable String) and set it to null. This represents an
optional due date that the user may not have set yet.
Write this code in DartPad:
String? dueDate = null;
print(dueDate); // prints: null

💡 Hint: The ? after String tells Dart this variable is allowed to be null. Without the ?, assigning null
would be a compile error.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 4 of 16

02 Enums & Extensions
Fixed choices and added behaviour — 10 Points

An enum is a type with a fixed set of named values. Instead of using magic strings like "high",
"medium", "low" (which are easy to mistype), we define Priority.high, Priority.mid, Priority.low. An
extension adds new methods or properties to an existing type without changing it.

Background Reading
enum Priority { low, mid, high } defines three valid values. You access them with Priority.high. An
extension on Priority lets you add a label getter that returns a human-readable string — without modifying
the original enum. A getter is like a property that calculates its value. Inside the getter, switch(this) checks
which enum value we have.

Step 5: Define the Priority enum
Outside of main(), define an enum called Priority with three values: low, mid, and high. Inside main(),
create a variable of type Priority and assign it Priority.high.
Write this code in DartPad:
enum Priority { low, mid, high }
void main() {
Priority myPriority = Priority.high;
print(myPriority); // Priority.high
}

💡 Hint: Enums live outside of functions, at the top level of your file — just like classes.

Step 6: Add a label extension on Priority
Write an extension called PriorityExtension on Priority. Add a String getter called label that uses a switch
to return "Low", "Mid", or "High".
Write this code in DartPad:
extension PriorityExtension on Priority {
String get label {
switch (this) {
case Priority.low: return "Low";
case Priority.mid: return "Mid";
case Priority.high: return "High";
}
}
}

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 5 of 16

💡 Hint: "get" makes this a getter — no parentheses needed. Use it like: myPriority.label

Step 7: Define the Category enum
Define a second enum called Category with values: personal, work, health, creative. Then write an
extension called CategoryExtension on Category with an emoji getter that returns a relevant emoji for
each.
Write this code in DartPad:
enum Category { personal, work, health, creative }
extension CategoryExtension on Category {
String get emoji {
switch (this) {
case Category.personal: return "🌿";
case Category.work: return "⚡";
// ... complete the rest
}
}
}

💡 Hint: Pick any emoji you like for health and creative. The logic is the same — one case per enum
value.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 6 of 16

03 Classes & Constructors
Building the Todo blueprint — 10 Points

A class is a blueprint. It defines what data an object holds (fields) and how it is created (constructor).
Our Todo class is the heart of the app — every task in the list will be a Todo object created from this
blueprint.

Background Reading
class Todo { ... } defines the blueprint. Inside, final fields are set once in the constructor. A named
constructor uses curly braces: Todo({ required this.id, ... }). The required keyword means the caller must
always provide that value. copyWith() creates a new Todo based on an existing one, replacing only the
fields you specify. The ?? operator means: "use the new value if provided, otherwise keep the existing
one."

Step 8: Create the Todo class with fields
Define a Todo class with these final fields: String id, String text, bool isDone, Category category, Priority
priority.
Write this code in DartPad:
class Todo {
final String id;
final String text;
final bool isDone;
final Category category;
final Priority priority;
}

💡 Hint: All fields are final — a Todo object's data does not change after it is created. We make a new
one instead.

Step 9: Add a named constructor
Inside the Todo class, add a constructor that uses named parameters (curly braces) with required for
each field.
Write this code in DartPad:
const Todo({
required this.id,
required this.text,
required this.isDone,
required this.category,
required this.priority,

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 7 of 16

});

💡 Hint: The const keyword makes this a constant constructor. "this.id" is shorthand for "set my id field
to the id parameter."

Step 10: Implement copyWith()
Add a copyWith() method that accepts optional versions of each field (with ?) and returns a new Todo
using ?? to fall back to the current values.
Write this code in DartPad:
Todo copyWith({
String? id,
String? text,
bool? isDone,
}) {
return Todo(
id: id ?? this.id,
text: text ?? this.text,
isDone: isDone ?? this.isDone,
// ... add the remaining fields
);
}

💡 Hint: id ?? this.id means: "use the new id if the caller provided one; otherwise use the current id."

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 8 of 16

04 Collections & Functional Style
Working with lists of todos — 10 Points

Most apps work with lists of data. Dart's List type comes with powerful built-in methods like .where() to
filter, .map() to transform, and .any() to check a condition. Learning to chain these methods is one of
the most useful Dart skills you can develop.

Background Reading
List<Todo> todos = [...] creates a list of Todo objects. .where((t) => condition) returns only items where
condition is true. .map((t) => expression) transforms each item into something else. .any((t) => condition)
returns true if at least one item matches. .toList() converts the result back into a concrete List. The spread
operator ... copies all items from one list into another.

Step 11: Create a List of Todos
In main(), create a List<Todo> called todos with at least 3 sample Todo objects — mix of different
categories, priorities, and isDone values.
Write this code in DartPad:
List<Todo> todos = [
Todo(id: "1", text: "Morning run", isDone: false,
category: Category.health, priority: Priority.mid),
Todo(id: "2", text: "Design review", isDone: false,
category: Category.work, priority: Priority.high),
Todo(id: "3", text: "Read 30 pages", isDone: true,
category: Category.personal, priority: Priority.low),
];

💡 Hint: List<Todo> means "a list that only holds Todo objects." The square brackets [...] define the
initial items.

Step 12: Filter with .where()
Use .where() to get only todos where isDone is true. Store the result in a variable and print how many
done items there are.
Write this code in DartPad:
final doneTodos = todos.where((t) => t.isDone).toList();
print("Done: ${doneTodos.length}");

💡 Hint: (t) => t.isDone is an arrow function. It receives each todo "t" and returns true if isDone is true.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 9 of 16

Step 13: Transform with .map()
Use .map() to create a list of Strings — each being just the text of each todo. Print the resulting list.
Write this code in DartPad:
final textList = todos.map((t) => t.text).toList();
print(textList);

💡 Hint: .map() transforms every item. Here we take a Todo and return just its text String.

Step 14: Check with .any() and use the spread operator
Use .any() to check if any todo has Priority.high. Then create a new list that contains all existing todos
plus one new todo, using the spread operator (...).
Write this code in DartPad:
bool hasUrgent = todos.any((t) => t.priority == Priority.high);
print("Has urgent task: $hasUrgent");
final updatedTodos = [
...todos,
Todo(id: "4", text: "Sketch logos", isDone: false,
category: Category.creative, priority: Priority.mid),
];
print("Total todos: ${updatedTodos.length}");

💡 Hint: The ... spread copies all items from todos into the new list. Then we add the new Todo after
them.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 10 of 16

05 Functions & Logic
Making the todo list interactive — 10 Points

Functions are reusable blocks of code. In this section you will write the three core actions of every todo
app: adding a task, deleting a task, and toggling a task as done or not done. These are the exact same
functions used inside the Flutter app.

Background Reading
A function is declared with its return type, name, and parameters. void means "returns nothing." A
function with named parameters uses curly braces: void add({ required String text }). The ! operator flips
a bool: !true == false. The ?? operator provides a fallback: value ?? "default". A ternary expression picks
between two values: condition ? valueIfTrue : valueIfFalse.

Step 15: Write addTodo()
Write a function called addTodo that accepts a List<Todo>, a String text, a Category, and a Priority. It
should return a new list with the new todo appended.
Write this code in DartPad:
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

💡 Hint: We return a brand new list instead of modifying the original. This is the "immutable" pattern —
safer and easier to reason about.

Step 16: Write deleteTodo()
Write a function called deleteTodo that accepts a List<Todo> and a String id. It returns a new list with the
matching todo removed.
Write this code in DartPad:

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 11 of 16

List<Todo> deleteTodo(List<Todo> todos, String id) {
return todos.where((t) => t.id != id).toList();
}

💡 Hint: .where() keeps everything where the condition is true. t.id != id means "keep todos whose id is
NOT the one we want to delete."

Step 17: Write toggleTodo()
Write a function called toggleTodo that accepts a List<Todo> and a String id. It returns a new list where
the matching todo has its isDone value flipped.
Write this code in DartPad:
List<Todo> toggleTodo(List<Todo> todos, String id) {
return todos.map((t) {
if (t.id == id) {
return t.copyWith(isDone: !t.isDone);
}
return t;
}).toList();
}

💡 Hint: !t.isDone flips the bool. copyWith(isDone: ...) creates a new Todo with only isDone changed —
all other fields stay the same.

Step 18: Wire it all together in main()
In main(), start with your sample todos list, then call all three functions in sequence. Print the list after
each operation to see it change.
Write this code in DartPad:
void main() {
var todos = [ /* your 3 sample todos */ ];
// Add a new todo
todos = addTodo(todos, "Buy coffee", Category.personal, Priority.low);
print("After add: ${todos.length} todos");
// Toggle the first todo
todos = toggleTodo(todos, todos.first.id);
print("First todo done: ${todos.first.isDone}");
// Delete the last todo
todos = deleteTodo(todos, todos.last.id);
print("After delete: ${todos.length} todos");
}

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 12 of 16
💡 Hint: todos = addTodo(todos, ...) reassigns todos to the new list returned by the function. We use
var (not final) so we can reassign it.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 13 of 16

✅ Submission Checklist
Before submitting, read through each item and confirm your code satisfies it. Check every box.

☐ My code runs in DartPad with no red errors
☐ I have a String variable for task text
☐ I have a bool variable for isDone
☐ I have a final String variable for the id
☐ I have a String? nullable variable
☐ I defined the Priority enum with low, mid, high
☐ I defined the Category enum with at least 3 values
☐ I wrote a PriorityExtension with a label getter
☐ I wrote a CategoryExtension with an emoji getter
☐ My Todo class has at least 5 final fields
☐ My Todo class has a named constructor with required parameters
☐ My Todo class has a copyWith() method
☐ I create a List<Todo> with at least 3 sample todos
☐ I use .where() to filter the list
☐ I use .map() to transform the list
☐ I use .any() to check a condition on the list
☐ I use the spread operator (...) to build a new list
☐ I have a working addTodo() function
☐ I have a working deleteTodo() function
☐ I have a working toggleTodo() function

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 14 of 16

📊 Scoring Rubric — 40 Points
Each criterion is worth 2 points: full credit (2) if correct, partial (1) if attempted with minor errors, zero (0)
if missing.

# Criterion Points Score
Section 1 — Variables & Types / 10
1.1 Declares todo text as a String variable 2
1.2 Declares isDone as a bool, initialized to false 2
1.3 Uses final correctly for the todo ID 2
1.4 Uses const for a compile-time constant value 2
1.5 Applies null safety — uses String? for an optional field 2
Section 2 — Enums & Extensions / 10
2.1 Defines Priority enum with low, mid, high values 2
2.2 Defines Category enum with at least 3 values 2
2.3 Writes an extension on Priority with a label getter 2
2.4 Writes an extension on Category with an emoji getter 2
2.5 Correctly uses switch inside the extension getter 2
Section 3 — Classes & Constructors / 10
3.1 Defines a Todo class with at least 5 fields 2
3.2 Uses a named constructor with required parameters 2
3.3 Marks immutable fields with final 2
3.4 Implements copyWith() correctly 2
3.5 Uses const constructor where appropriate 2
Section 4 — Collections & Functional Style / 10
4.1 Creates a List<Todo> and initializes it with sample data 2
4.2 Uses .where() to filter todos by category 2
4.3 Uses .map() to transform a list of todos 2
4.4 Uses .any() or .every() on the list 2
4.5 Uses spread operator (...) to build a new list 2

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 15 of 16
Section 5 — Functions & Logic / 10
5.1 Writes a toggleTodo(String id) function 2
5.2 Writes a deleteTodo(String id) function 2
5.3 Writes an addTodo() function with named parameters 2
5.4 Uses ?? (null coalescing) operator at least once 2
5.5 Uses a ternary expression (condition ? a : b) correctly 2
TOTAL SCORE 40 / 40

🏅 Grade Scale
Points Grade Level What It Means
36 – 40 A Excellent All Dart basics mastered. Ready for

Flutter widgets.

30 – 35 B Proficient Strong grasp. Minor gaps in one or

two areas.

24 – 29 C Developing Understands concepts but needs

more practice.

Below 24 D / F Needs Improvement Core concepts not yet solidified.
Review and resubmit.

📝 Scoring Guide for Instructors
2 points: Code is correct, runs without errors, and demonstrates clear understanding.
1 point: Attempted with the right idea but has syntax errors, incomplete logic, or minor conceptual
misunderstanding.
0 points: Not attempted, or so incorrect that the concept is not demonstrated.

Flutter Bootcamp · Module 1 · Dart Fundamentals Activity

My Focus Todo App · Guided Activity · Page 16 of 16

🚀 Challenge Extensions (Optional, No Grade Impact)
Finished early? Push your understanding further with these bonus challenges. These are not graded
but prepare you for Module 2.

⭐ Bonus A — Sort the List
Sort todos by priority so that high priority tasks appear first. Use .sort() with a custom comparator.
todos.sort((a, b) => b.priority.index.compareTo(a.priority.index));

⭐ Bonus B — Count by Category
Write a function that accepts a List<Todo> and a Category, and returns a count of how many todos
belong to that category.
int countByCategory(List<Todo> todos, Category cat) {
return todos.where((t) => t.category == cat).length;
}

⭐ Bonus C — Progress Percentage
Write a function that returns the completion percentage as a double between 0.0 and 1.0. Handle the
case where the list is empty.
double progress(List<Todo> todos) {
if (todos.isEmpty) return 0.0;
final done = todos.where((t) => t.isDone).length;
return done / todos.length;
}

🔗 What This Connects To in Flutter
Every piece of code you wrote today maps directly to something in the Flutter app:
• Todo class → becomes the model file lib/models/todo.dart
• enums + extensions → are used in every widget that shows category or priority
• List<Todo> + .where() → powers the filter chips on the home screen
• addTodo / deleteTodo / toggleTodo → become the methods inside HomeScreen's setState()
In Module 2, you will wrap all of this in Flutter widgets and see it rendered on a real mobile screen.