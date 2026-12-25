@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer'
define view entity ZI_SD_CUSTOMER
  as select from zsd_customer
{
  key customer_id as CustomerID,
  customer_name as CustomerName,
  city as City
}
