import 'dart:collection';

void main() {
  Queue<String> alpha = new Queue<String>();
  print(alpha);

  alpha
    ..add("Neon")
    ..add("Oscar")
    ..add("Parrot");

  print(alpha);

  List<String> alpha_fishList = ["Angel", "Gourami", "Gold Fish"];
  Queue<String> alpha_fishList_queue = new Queue<String>.from(alpha_fishList);

  alpha_fishList_queue.addFirst("Tiger Barb");
  alpha_fishList_queue.addLast("Horn");

  print(alpha_fishList_queue.isEmpty);
  print(alpha_fishList_queue.isNotEmpty);
  print(alpha_fishList_queue.length);
  print(alpha_fishList_queue);
}
