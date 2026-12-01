
class Model {
  String name = '';
  double tokens = 0;
  double price = 0;
  double cost = 0;

  double calculateCost() {
    return (tokens * price) / 1000000;
  }
}
