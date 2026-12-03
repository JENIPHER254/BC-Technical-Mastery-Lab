page 50102 EmployeePage
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    Caption = 'Employee Learning List';
    CardPageId = EmployeeCardPage;
    
    layout
    {
        area(Content)
        {
            
            repeater(EmployeeList)
            {

                field("emp code"; rec."emp code")
                {
                    ApplicationArea = All;
                }
                field("emp id"; rec."emp id")
                {
                    ApplicationArea = All;
                }
                field("emp name"; rec."emp name")
                {
                    ApplicationArea = All;
                }
                field("emp address"; rec."emp address")
                {
                    ApplicationArea = All;
                }
                field("emp status"; rec."emp status")
                {
                    ApplicationArea = All;
                }
               field("emp department"; rec."emp department")
                {
                    ApplicationArea = All;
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