@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Org Performance'
define view entity ZC_SD_ORG_PERFORMANCE
  as select from ZI_SD_REVENUE
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key SalesOrganization,
  @UI.lineItem: [{ position: 20 }]
  SalesOrganizationName,
  @UI.lineItem: [{ position: 30 }]
  @Semantics.amount.currencyCode: 'DisplayCurrency'
  sum( RevenueINR ) as TotalRevenue,
  DisplayCurrency
}
group by SalesOrganization, SalesOrganizationName, DisplayCurrency
