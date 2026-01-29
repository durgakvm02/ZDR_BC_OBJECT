@EndUserText.label: 'Copy EMPLOYEE TABLE'
define abstract entity ZDR_CopyEmployeeTableP
{
  @EndUserText.label: 'New EMP ID'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: EmployeeId' )
  EmployeeId : ZDR_EMPLOYEEID;
}
