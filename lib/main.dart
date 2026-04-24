import 'dart:math';
import 'dart:io';

void main() {
  print("Enter the number of shapes:");
  int numberOfShapes = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
  print("");
  List<Shape> shapes = [];
  Random random = Random();

  for (int i = 0; i < numberOfShapes; i++) {
    int shapeType = random.nextInt(4);

    switch (shapeType) {
      case 0:
        shapes.add(Circle(random.nextDouble() * 10));
        break;
      case 1:
        shapes.add(Ellipse(random.nextDouble() * 10, random.nextDouble() * 10));
        break;
      case 2:
        shapes.add(
          Rectangle(random.nextDouble() * 10, random.nextDouble() * 10),
        );
        break;
      case 3:
        shapes.add(Square(random.nextDouble() * 10));
        break;
    }
  }

  for (Shape shape in shapes) {
    shape.display();
    print("Area: ${shape.calculateArea().toStringAsFixed(2)}");
    print("Perimeter: ${shape.calculatePerimeter().toStringAsFixed(2)}\n");
  }
}

abstract class Shape {
  double calculateArea();
  double calculatePerimeter();
  void display();
}

class Circle extends Shape {
  final double radius;

  Circle(this.radius);

  @override
  double calculateArea() {
    return pi * radius * radius;
  }

  @override
  double calculatePerimeter() {
    return 2 * pi * radius;
  }

  @override
  void display() {
    print("Circle with radius: ${radius.toStringAsFixed(2)}");
  }
}

class Ellipse extends Shape {
  final double majorAxis;
  final double minorAxis;

  Ellipse(this.majorAxis, this.minorAxis);

  @override
  double calculateArea() {
    return pi * majorAxis * minorAxis;
  }

  @override
  double calculatePerimeter() {
    return 2 * pi * sqrt((majorAxis * majorAxis + minorAxis * minorAxis) / 2);
  }

  @override
  void display() {
    print(
      "Ellipse with major axis: ${majorAxis.toStringAsFixed(2)} and minor axis: ${minorAxis.toStringAsFixed(2)}",
    );
  }
}

class Rectangle extends Shape {
  final double width;
  final double height;

  Rectangle(this.width, this.height);

  @override
  double calculateArea() {
    return width * height;
  }

  @override
  double calculatePerimeter() {
    return 2 * (width + height);
  }

  @override
  void display() {
    print(
      "Rectangle with width: ${width.toStringAsFixed(2)} and height: ${height.toStringAsFixed(2)}",
    );
  }
}

class Square extends Shape {
  final double side;

  Square(this.side);

  @override
  double calculateArea() {
    return side * side;
  }

  @override
  double calculatePerimeter() {
    return 4 * side;
  }

  @override
  void display() {
    print("Square with side: ${side.toStringAsFixed(2)}");
  }
}
