page 50102 EmployeePage
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    Caption = 'Employee Learning List';
    CardPageId = EmployeeCardPage;
    Editable = false;
    layout
    {
        area(Content)
        {
            
            repeater(EmployeeList)
            {

                field("emp code"; rec."emp code")
                {
                    ApplicationArea = All;
                    description = 'Employee Code';
                }
                field("emp id"; rec."emp id")
                {
                    ApplicationArea = All;
                    description = 'Employee ID';
                }
                field("emp name"; rec."emp name")
                {
                    ApplicationArea = All;
                    description = 'Employee FullName';
                }
                field("emp address"; rec."emp address")
                {
                    ApplicationArea = All;
                    description = 'Employee PrimaryAddress';
                }
                field("emp status"; rec."emp status")
                {
                    ApplicationArea = All;
                    description = 'Employee Status (Active, Inactive, On Leave)';
                }
               field("emp department"; rec."emp department")
                {
                    ApplicationArea = All;
                    description = 'Employee Department';
                }
                
            } 
        }
    }
    
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                
                trigger OnAction()
                begin
                    Message('Action executed successfully. TESTING');
                end;
            }
        }
    }


    var
        myInt: Integer;
}