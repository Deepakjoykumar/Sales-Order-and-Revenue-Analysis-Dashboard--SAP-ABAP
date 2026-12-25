@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Salesorder'
define view entity ZI_SD_SALESORDER
  as select from zsd_so_header as H
    inner join zsd_so_item as I on H.sales_order = I.sales_order
    association [0..1] to ZI_SD_CUSTOMER as _Customer on H.customer_id = _Customer.CustomerID
    association [0..1] to ZI_SD_MATERIAL as _Material on I.material_id = _Material.MaterialID
    association [0..1] to ZI_SD_SALESORG as _Org on H.sales_org = _Org.SalesOrganization
{
  key H.sales_order as SalesOrder,
  key I.item_no as SalesOrderItem,
  H.order_date as OrderDate,
  H.customer_id as CustomerID,
  _Customer.CustomerName,
  I.material_id as MaterialID,
  _Material.MaterialName,
  H.sales_org as SalesOrganization,
  _Org.SalesOrganizationName,
  @Semantics.quantity.unitOfMeasure: 'Unit'
  I.quantity as OrderQuantity,
  I.unit as Unit,
  @Semantics.amount.currencyCode: 'Currency'
  I.net_amount as NetAmount,
  I.currency as Currency,
  _Customer,
  _Material,
  _Org
}
