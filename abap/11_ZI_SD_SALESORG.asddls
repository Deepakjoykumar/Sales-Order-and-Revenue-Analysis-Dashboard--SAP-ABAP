@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Salesorg'
define view entity ZI_SD_SALESORG
  as select from zsd_salesorg
{
  key sales_org as SalesOrganization,
  sales_org_name as SalesOrganizationName,
  region as Region
}
