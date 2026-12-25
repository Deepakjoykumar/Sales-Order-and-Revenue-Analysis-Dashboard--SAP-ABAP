@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material'
define view entity ZI_SD_MATERIAL
  as select from zsd_material
{
  key material_id as MaterialID,
  material_name as MaterialName,
  category as Category
}
