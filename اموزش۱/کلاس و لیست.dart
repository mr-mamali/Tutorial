// آموزش: کلاس و لیست

class Person {
  String name;
  int age;

  Person({required this.name, required this.age});

  @override
  String toString() => 'Person(name: $name, age: $age)';
}

void main() {
  // ساخت لیستی از اشیاء Person
  List<Person> people = [
    Person(name: 'علی', age: 30),
    Person(name: 'مینا', age: 25),
    Person(name: 'سارا', age: 28),
  ];

  // اضافه کردن یک عنصر
  people.add(Person(name: 'رضا', age: 22));

  // فیلتر کردن لیست
  var olderThan25 = people.where((p) => p.age > 25).toList();

  // چاپ همه اشیاء
  print('همه افراد:');
  for (var p in people) {
    print(p);
  }

  print('\nافراد بالای 25 سال:');
  olderThan25.forEach(print);

  // تبدیل به لیستی از نام‌ها
  var names = people.map((p) => p.name).toList();
  print('\nنام‌ها: $names');
}