class ParentClass {
  String parentName;
  ParentClass(this.parentName);
  void outputParent() {
    print("This is paretn class");
  }

  void outputParetnForChild2() {
    print("This is Out put part for child2");
  }
}

class SubChild extends ParentClass {
  SubChild(String name) : super(name);

  void outputSubChild() {
    print("This is sub child class");
  }
}

class Child1 extends SubChild {
  Child1(String name) : super(name);

  void outputChild1() {
    print("This is Child1 class");
  }

  @override
  void outputParent() {
    print("I m child one");
  }
}

class Child2 extends SubChild {
  String childName2;

  Child2(this.childName2, String fName) : super(fName);
  void outputChild2() {
    print("This is Child 2 class");
    print("Father name is $parentName , Student name is $childName2");
  }
}

void main() {
  var parent = new ParentClass("U Ba");

  var subchild = new SubChild("U Mya");
  subchild.outputParent();

  var child1 = new Child1("U Htay");
  child1.outputParent();
  child1.outputSubChild();
  child1.outputChild1();

  var child2 = new Child2("Mg Mg", "U Myint");
  child2.outputParetnForChild2();
  child2.outputChild2();
}
