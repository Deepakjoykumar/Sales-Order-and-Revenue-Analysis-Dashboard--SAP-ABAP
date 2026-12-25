@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Revenue'
define view entity ZI_SD_REVENUE
  as select from ZI_SD_BILLING
{
  key BillingDocument,
  key BillingItem,
  BillingDate,
  substring( cast( BillingDate as abap.char(8) ), 1, 6 ) as RevenueMonth,
  CustomerID,
  CustomerName,
  MaterialID,
  MaterialName,
  SalesOrganization,
  SalesOrganizationName,
  @Semantics.quantity.unitOfMeasure: 'Unit'
  BilledQuantity,
  Unit,
  @Semantics.amount.currencyCode: 'DisplayCurrency'
  currency_conversion(
    amount => BilledAmount,
    source_currency => Currency,
    target_currency => cast( 'INR' as abap.cuky ),
    exchange_rate_date => BillingDate,
    exchange_rate_type => 'M',
    error_handling => 'FAIL_ON_ERROR'
  ) as RevenueINR,
  cast( 'INR' as abap.cuky ) as DisplayCurrency
}
