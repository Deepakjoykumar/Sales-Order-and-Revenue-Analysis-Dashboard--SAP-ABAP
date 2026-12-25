@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Monthly Revenue'
define view entity ZC_SD_MONTHLY_REVENUE
  as select from ZI_SD_REVENUE
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key RevenueMonth,
  @UI.lineItem: [{ position: 20 }]
  @Semantics.amount.currencyCode: 'DisplayCurrency'
  sum( RevenueINR ) as MonthlyRevenue,
  DisplayCurrency
}
group by RevenueMonth, DisplayCurrency
