namespace ales_orders_cap_0082;
using { cuid, Currency } from '@sap/cds/common';

@assert.unique: { salesOrderHeader0082ID: [salesOrderHeader0082ID] }
entity SalesOrderHeader0082 : cuid {
  salesOrderHeader0082ID: String(36) @mandatory;
  Email: String(30);
  FirstName: String(30);
  LastName: String(30);
  Country: String(30);
  CreateOn: Date;
  DeliveryDate: DateTime;
  OrderStatus: Integer;
  ImageURL: String(255);
  Items: Composition of many SalesOrderItem0082 on Items.salesOrderHeader0082 = $self;
}

@assert.unique: { salesOrderItem0082ID: [salesOrderItem0082ID] }
entity SalesOrderItem0082 : cuid {
  salesOrderItem0082ID: String(36) @mandatory;
  HeaderID: String(36);
  Name: String(40);
  Description: String(40);
  ReleaseDate: Date;
  DiscontinuedDate: Date;
  Price: Decimal(12,2);
  Currency: Currency;
  Height: Decimal(15,3);
  Width: Decimal(13,3);
  Depth: Decimal(12,2);
  Quantity: Decimal(16,2);
  UnitOfMeasure: String(10);
  salesOrderHeader0082: Association to SalesOrderHeader0082;
}

