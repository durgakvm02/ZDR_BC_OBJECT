@EndUserText.label: 'EMPLOYEE TABLE'
@AccessControl.authorizationCheck: #NOT_ALLOWED
@Metadata.allowExtensions: true
define view entity ZDR_I_EmployeeTable
  as select from zdr_bc_employee
  association to parent ZDR_I_EmployeeTable_S as _EmployeeTableAll on $projection.SingletonID = _EmployeeTableAll.SingletonID
{
  key employee_id as EmployeeId,
  first_name as FirstName,
  last_name as LastName,
  department as Department,
  joining_date as JoiningDate,
  is_active as IsActive,
  changes_by as ChangesBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  changed_at as ChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _EmployeeTableAll
}
