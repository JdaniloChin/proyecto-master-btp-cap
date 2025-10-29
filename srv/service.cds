using { ales_orders_cap_0082 as my } from '../db/schema.cds';

@path: '/service/ales_orders_cap_0082'
@requires: 'authenticated-user'
service ales_orders_cap_0082Srv {
  @odata.draft.enabled
  entity SalesOrderHeader0082 as projection on my.SalesOrderHeader0082;
  entity SalesOrderItem0082 as projection on my.SalesOrderItem0082;
}