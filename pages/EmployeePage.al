page 50102 EmployeePage
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    Caption = 'Employee Card Testing';
    
    layout
    {
        area(Content)
        {
            group(PersonalInfo)
            {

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
                field("emp phone"; rec."emp phone")
                {
                    ApplicationArea = All;
                }
                field("emp email"; rec."emp email")
                {
                    ApplicationArea = All;
                }
                 field("emp gender"; rec."emp gender")
                {
                    ApplicationArea = All;
                }
            }
            group(EmploymentInfo)
            {
                field("emp department"; rec."emp department")
                {
                    ApplicationArea = All;
                }
                field("emp salary"; rec."emp salary")
                {
                    ApplicationArea = All;
                }
                field("emp hire date"; rec."emp hire date")
                {
                    ApplicationArea = All;
                }
                field("emp status"; rec."emp status")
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

  
    // trigger OnOpenPage()
    // begin
    //     if CompanyName() <> 'Lakewood University' then
    //         Error('You are not authorized to access this page.');
    // end;
    var
        myInt: Integer;
}