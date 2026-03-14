// Carbon 接口
package InterfaceExample api;

interface Printable {
  fn Print[self: Self]();
}

class Dog {
  fn Print[self: Self]() {
    Print("Woof!");
  }
}

impl Printable for Dog {}

fn PrintAll[T: Printable](items: slice(T)) {
  for (let item: T in items) {
    item.Print();
  }
}

fn Main() -> i32 {
  var dog: Dog = {};
  dog.Print();
  return 0;
}
