class Product {
  String? orderID;
  String? orderDate;
  String? customerID;
  String? customerName;
  String? productID;
  String? productName;
  String? category;
  String? brand;
  String? quantity;
  String? unitPrice;
  String? discount;
  String? tax;
  String? shippingCost;
  String? totalAmount;
  String? paymentMethod;
  String? orderStatus;
  String? city;
  String? state;
  String? country;
  String? sellerID;

  Product(
      {this.orderID,
        this.orderDate,
        this.customerID,
        this.customerName,
        this.productID,
        this.productName,
        this.category,
        this.brand,
        this.quantity,
        this.unitPrice,
        this.discount,
        this.tax,
        this.shippingCost,
        this.totalAmount,
        this.paymentMethod,
        this.orderStatus,
        this.city,
        this.state,
        this.country,
        this.sellerID});

  Product.fromJson(Map<String, dynamic> json) {
    orderID = json['OrderID'];
    orderDate = json['OrderDate'];
    customerID = json['CustomerID'];
    customerName = json['CustomerName'];
    productID = json['ProductID'];
    productName = json['ProductName'];
    category = json['Category'];
    brand = json['Brand'];
    quantity = json['Quantity'];
    unitPrice = json['UnitPrice'];
    discount = json['Discount'];
    tax = json['Tax'];
    shippingCost = json['ShippingCost'];
    totalAmount = json['TotalAmount'];
    paymentMethod = json['PaymentMethod'];
    orderStatus = json['OrderStatus'];
    city = json['City'];
    state = json['State'];
    country = json['Country'];
    sellerID = json['SellerID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['OrderID'] = this.orderID;
    data['OrderDate'] = this.orderDate;
    data['CustomerID'] = this.customerID;
    data['CustomerName'] = this.customerName;
    data['ProductID'] = this.productID;
    data['ProductName'] = this.productName;
    data['Category'] = this.category;
    data['Brand'] = this.brand;
    data['Quantity'] = this.quantity;
    data['UnitPrice'] = this.unitPrice;
    data['Discount'] = this.discount;
    data['Tax'] = this.tax;
    data['ShippingCost'] = this.shippingCost;
    data['TotalAmount'] = this.totalAmount;
    data['PaymentMethod'] = this.paymentMethod;
    data['OrderStatus'] = this.orderStatus;
    data['City'] = this.city;
    data['State'] = this.state;
    data['Country'] = this.country;
    data['SellerID'] = this.sellerID;
    return data;
  }
}