
// Car class to store car details
class Car {
  String name;
  double price;

  Car(this.name, this.price);

  // Change the price of the car
  void changePrice(double newPrice) {
    price = newPrice;
    print("Price of $name changed to \$$price");
  }
}

// Person class to manage a person's cars and money
class Person {
  String name;
  double moneyLeft;
  List<Car> ownedCars = [];

  Person(this.name, this.moneyLeft);

  // Buy a car if the person has enough money
  void buyCar(Car car) {
    if (moneyLeft >= car.price) {
      ownedCars.add(car);
      moneyLeft -= car.price;
      print("$name bought a ${car.name} for \$${
          car.price
      }. Money left: \$$moneyLeft");
    } else {
      print("$name doesn't have enough money to buy ${car.name}.");
    }
  }

  // Sell a car if the person owns it
  void sellCar(Car car) {
    if (ownedCars.contains(car)) {
      ownedCars.remove(car);
      moneyLeft += car.price;
      print("$name sold a ${car.name} for \$${
          car.price
      }. Money left: \$$moneyLeft");
    } else {
      print("$name doesn't own ${car.name}.");
    }
  }

  // Display all cars owned
  void showOwnedCars() {
    if (ownedCars.isEmpty) {
      print("$name owns no cars.");
    } else {
      print("$name owns:");
      for (var car in ownedCars) {
        print("- ${car.name} (\$${car.price})");
      }
    }
  }
}

void main() {
  // Create some cars
  Car car1 = Car("Toyota Corolla", 15000);
  Car car2 = Car("Tesla Model 3", 35000);
  Car car3 = Car("Honda Civic", 18000);

  // Create a person
  Person person = Person("Akhilesh", 50000);

  // Buying cars
  person.buyCar(car1);
  person.buyCar(car2);

  // Display owned cars
  person.showOwnedCars();

  // Changing a car price
  car1.changePrice(16000);

  // Selling a car
  person.sellCar(car1);

  // Display owned cars after selling
  person.showOwnedCars();
}
