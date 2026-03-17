A sample command-line application that calculates letter grades from an Excel spreadsheet.

## Features implemented (from the provided slides)

- **Interfaces**: `Drivable`, `Flyable` + `Car` and `FlyingCar` implementations.
- **Abstract classes**: `Shape` (with concrete `Circle`) and `Vehicle` (with `CarWithWheels`).
- **Lambda collection operations**: filtering, mapping, and iterating over a list (`demoCollectionOperators`).

## Usage

### Run the grade calculator

1. Create an Excel file named `input.xlsx` in the project root.
2. Put headers in Row 1: `Student Name` and `Mark`.
3. Run:

```bash
dart run
```

This generates `output.xlsx` with the calculated letter grades.

### Run the demo (interfaces + lambdas)

```bash
dart run -- --demo
```

### Run tests

```bash
dart test
```
