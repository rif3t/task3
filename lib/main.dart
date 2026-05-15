class Person {
  String name;
  int _age;

  Person(this.name, this._age);

  int get age => _age;

  set age(int newAge) {
    if (newAge > 0) {
      _age = newAge;
    }
  }

  static String universityName = "Sohag University";
}

class Employee extends Person {
  double salary;

  Employee(String name, int age, this.salary) : super(name, age);

  void showInfo() {
    print("Name: $name");
    print("Age: $age");
    print("Salary: $salary");
  }
}

abstract class Skills {
  void programming();
  void communication();
}

class Developer extends Employee implements Skills {
  Developer(String name, int age, double salary) : super(name, age, salary);

  @override
  void programming() {
    print("Programming skill: Dart developer");
  }

  @override
  void communication() {
    print("Communication skill: Good team");
  }
}

void main() {
  Developer dev = Developer("Ahmed", 22, 15000);

  print("University: ${Person.universityName}");
  dev.showInfo();
  dev.programming();
  dev.communication();
}