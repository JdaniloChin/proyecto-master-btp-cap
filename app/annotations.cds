using { ales_orders_cap_0082Srv } from '../srv/service.cds';

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.HeaderInfo: { TypeName: 'Sales Order Header', TypeNamePlural: 'Sales Order Headers', Title: { Value: salesOrderHeader0082ID } };
annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with {
  ID @UI.Hidden @Common.Text: { $value: salesOrderHeader0082ID, ![@UI.TextArrangement]: #TextOnly }
};
annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.Identification: [{ Value: salesOrderHeader0082ID }];
annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with {
  salesOrderHeader0082ID @title: 'ID';
  Email @title: 'Email';
  FirstName @title: 'First Name';
  LastName @title: 'Last Name';
  Country @title: 'Country';
  CreateOn @title: 'Create On';
  DeliveryDate @title: 'Delivery Date';
  OrderStatus @title: 'Order Status';
  ImageURL @title: 'Image URL'
};

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: salesOrderHeader0082ID },
 { $Type: 'UI.DataField', Value: Email },
 { $Type: 'UI.DataField', Value: FirstName },
 { $Type: 'UI.DataField', Value: LastName },
 { $Type: 'UI.DataField', Value: Country },
 { $Type: 'UI.DataField', Value: CreateOn },
 { $Type: 'UI.DataField', Value: DeliveryDate },
 { $Type: 'UI.DataField', Value: OrderStatus },
 { $Type: 'UI.DataField', Value: ImageURL }
];

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: salesOrderHeader0082ID },
 { $Type: 'UI.DataField', Value: Email },
 { $Type: 'UI.DataField', Value: FirstName },
 { $Type: 'UI.DataField', Value: LastName },
 { $Type: 'UI.DataField', Value: Country },
 { $Type: 'UI.DataField', Value: CreateOn },
 { $Type: 'UI.DataField', Value: DeliveryDate },
 { $Type: 'UI.DataField', Value: OrderStatus },
 { $Type: 'UI.DataField', Value: ImageURL }
  ]
};

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with {
  Items @Common.Label: 'Items'
};

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' },
  { $Type : 'UI.ReferenceFacet', ID : 'SalesOrderItem0082', Target : 'Items/@UI.LineItem' }
];

annotate ales_orders_cap_0082Srv.SalesOrderHeader0082 with @UI.SelectionFields: [
  salesOrderHeader0082ID
];

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.HeaderInfo: { TypeName: 'Sales Order Item', TypeNamePlural: 'Sales Order Items', Title: { Value: salesOrderItem0082ID } };
annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  ID @UI.Hidden @Common.Text: { $value: salesOrderItem0082ID, ![@UI.TextArrangement]: #TextOnly }
};
annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.Identification: [{ Value: salesOrderItem0082ID }];
annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  salesOrderHeader0082 @Common.ValueList: {
    CollectionPath: 'SalesOrderHeader0082',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: salesOrderHeader0082_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'salesOrderHeader0082ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'Email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'FirstName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'LastName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'Country'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'CreateOn'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'DeliveryDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'OrderStatus'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'ImageURL'
      },
    ],
  }
};
annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  salesOrderItem0082ID @title: 'ID';
  HeaderID @title: 'Header ID';
  Name @title: 'Name';
  Description @title: 'Description';
  ReleaseDate @title: 'Release Date';
  DiscontinuedDate @title: 'Discontinued Date';
  Price @title: 'Price';
  Height @title: 'Height';
  Width @title: 'Width';
  Depth @title: 'Depth';
  Quantity @title: 'Quantity';
  UnitOfMeasure @title: 'Unit Of Measure'
};

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  Price @Measures.ISOCurrency: Currency_code
};

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: salesOrderItem0082ID },
 { $Type: 'UI.DataField', Value: HeaderID },
 { $Type: 'UI.DataField', Value: Name },
 { $Type: 'UI.DataField', Value: Description },
 { $Type: 'UI.DataField', Value: ReleaseDate },
 { $Type: 'UI.DataField', Value: DiscontinuedDate },
 { $Type: 'UI.DataField', Value: Price },
 { $Type: 'UI.DataField', Value: Height },
 { $Type: 'UI.DataField', Value: Width },
 { $Type: 'UI.DataField', Value: Depth },
 { $Type: 'UI.DataField', Value: Quantity },
 { $Type: 'UI.DataField', Value: UnitOfMeasure }
];

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: salesOrderItem0082ID },
 { $Type: 'UI.DataField', Value: HeaderID },
 { $Type: 'UI.DataField', Value: Name },
 { $Type: 'UI.DataField', Value: Description },
 { $Type: 'UI.DataField', Value: ReleaseDate },
 { $Type: 'UI.DataField', Value: DiscontinuedDate },
 { $Type: 'UI.DataField', Value: Price },
 { $Type: 'UI.DataField', Value: Height },
 { $Type: 'UI.DataField', Value: Width },
 { $Type: 'UI.DataField', Value: Depth },
 { $Type: 'UI.DataField', Value: Quantity },
 { $Type: 'UI.DataField', Value: UnitOfMeasure }
  ]
};

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  salesOrderHeader0082 @Common.Text: { $value: salesOrderHeader0082.salesOrderHeader0082ID, ![@UI.TextArrangement]: #TextOnly }
};

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with {
  salesOrderHeader0082 @Common.Label: 'Sales Order Header'
};

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate ales_orders_cap_0082Srv.SalesOrderItem0082 with @UI.SelectionFields: [
  salesOrderHeader0082_ID
];

