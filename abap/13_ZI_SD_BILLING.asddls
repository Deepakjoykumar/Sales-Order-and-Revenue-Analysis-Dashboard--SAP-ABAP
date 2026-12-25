@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing'
define view entity ZI_SD_BILLING
  as select from zsd_bill_header as H
    inner join zsd_bill_item as I on H.billing_doc = I.billing_doc
    inner join ZI_SD_SALESORDER as S on I.sales_order = S.SalesOrder
                                     and I.sales_item = S.SalesOrderItem
{
  key H.billing_doc as BillingDocument,
  key I.billing_item as BillingItem,
  H.billing_date as BillingDate,
  S.SalesOrder,
  S.SalesOrderItem,
  S.CustomerID,
  S.CustomerName,
  S.MaterialID,
  S.MaterialName,
  S.SalesOrganization,
  S.SalesOrganizationName,
  @Semantics.quantity.unitOfMeasure: 'Unit'
  I.billed_qty as BilledQuantity,
  I.unit as Unit,
  @Semantics.amount.currencyCode: 'Currency'
  I.billed_amount as BilledAmount,
  I.currency as Currency
}
where H.is_cancelled = ' '
