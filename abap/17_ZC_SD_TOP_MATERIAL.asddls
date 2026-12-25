@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Top Material'
define view entity ZC_SD_TOP_MATERIAL
  as select from ZI_SD_REVENUE
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key MaterialID,
  @UI.lineItem: [{ position: 20 }]
  MaterialName,
  @UI.lineItem: [{ position: 30 }]
  key Unit,
  @UI.lineItem: [{ position: 40 }]
  @Semantics.quantity.unitOfMeasure: 'Unit'
  sum( BilledQuantity ) as TotalQuantity,
  @UI.lineItem: [{ position: 50 }]
  @Semantics.amount.currencyCode: 'DisplayCurrency'
  sum( RevenueINR ) as TotalRevenue,
  DisplayCurrency
}
group by MaterialID, MaterialName, Unit, DisplayCurrency
