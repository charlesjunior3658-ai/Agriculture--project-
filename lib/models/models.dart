class Crop {
  const Crop(this.name, this.field, this.status, this.profitXaf);

  final String name;
  final String field;
  final String status;
  final int profitXaf;
}

class Listing {
  const Listing(
    this.crop,
    this.farmer,
    this.village,
    this.quantityKg,
    this.priceXafPerKg,
  );

  final String crop;
  final String farmer;
  final String village;
  final int quantityKg;
  final int priceXafPerKg;
}