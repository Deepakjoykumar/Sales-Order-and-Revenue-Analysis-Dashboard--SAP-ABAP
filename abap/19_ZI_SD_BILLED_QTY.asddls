@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billed Qty'
define view entity ZI_SD_BILLED_QTY
  as select from ZI_SD_BILLING
{
  key SalesOrder,
  key SalesOrderItem,
  key Unit,
  @Semantics.quantity.unitOfMeasure: 'Unit'
  sum( BilledQuantity ) as TotalBilledQty
}
group by SalesOrder, SalesOrderItem, Unit
