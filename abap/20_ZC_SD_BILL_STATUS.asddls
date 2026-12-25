@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bill Status'
define view entity ZC_SD_BILL_STATUS
  as select from ZI_SD_SALESORDER as S
    left outer join ZI_SD_BILLED_QTY as B on S.SalesOrder = B.SalesOrder
      and S.SalesOrderItem = B.SalesOrderItem and S.Unit = B.Unit
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key S.SalesOrder,
  @UI.lineItem: [{ position: 20 }]
  key S.SalesOrderItem,
  @UI.lineItem: [{ position: 30 }]
  S.CustomerName,
  @UI.lineItem: [{ position: 40 }]
  S.MaterialName,
  @UI.lineItem: [{ position: 50 }]
  @Semantics.quantity.unitOfMeasure: 'Unit'
  S.OrderQuantity,
  @UI.lineItem: [{ position: 60 }]
  @Semantics.quantity.unitOfMeasure: 'Unit'
  coalesce( B.TotalBilledQty, cast( 0 as abap.quan(13,3) ) ) as BilledQuantity,
  @UI.lineItem: [{ position: 70 }]
  S.Unit,
  @UI.lineItem: [{ position: 80 }]
  case
    when B.TotalBilledQty is null or B.TotalBilledQty = 0 then 'Not Billed'
    when B.TotalBilledQty < S.OrderQuantity then 'Partially Billed'
    when B.TotalBilledQty = S.OrderQuantity then 'Fully Billed'
    else 'Overbilled'
  end as BillingStatus
}
