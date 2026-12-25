@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Sales'
define view entity ZC_SD_CUSTOMER_SALES
  as select from ZI_SD_REVENUE
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key CustomerID,
  @UI.lineItem: [{ position: 20 }]
  CustomerName,
  @UI.lineItem: [{ position: 30 }]
  @Semantics.amount.currencyCode: 'DisplayCurrency'
  sum( RevenueINR ) as TotalRevenue,
  DisplayCurrency
}
group by CustomerID, CustomerName, DisplayCurrency
