page 50119 EmployeeDetailsPage
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    caption = 'Employee Details';

    layout
    {

        area(Content)
        {
            group("Employee Personal Information")
            {
                Caption = 'Employee Information';
                field("emp code"; rec."emp code")
                {
                    ApplicationArea = All;
                    description = 'Employee Code';
                    Style = Strong;
                }
                field("emp id"; rec."emp id")
                {
                    ApplicationArea = All;
                    description = 'Employee ID';
                    Style = Strong;
                }
                field("emp name"; rec."emp name")
                {
                    ApplicationArea = All;
                    description = 'Employee Name';
                    Style = Strong;
                }
                field("emp address"; rec."emp address")
                {
                    ApplicationArea = All;
                    description = 'Employee Address';
                    Style = Strong;
                }


            }
            group("Employee Contact Information")
            {
                Caption = 'Employee Contact Information';
                field("emp phone"; rec."emp phone")

                {
                    ApplicationArea = All;
                    description = 'Employee Phone';
                    Style = Strong;
                }
                field("emp email"; rec."emp email")
                {
                    ApplicationArea = All;
                    description = 'Employee Email';
                    Style = Strong;
                }
            }
            group("Employee Salary Information")
            {
                Caption = 'Employee Salary Information';
                field("emp salary"; rec."emp salary")
                {
                    ApplicationArea = All;
                    description = 'Employee Salary';
                    Style = Strong;
                }
            }
            group("Employee Additional Information")
            {
                Caption = 'Employee Additional Information';
                field("emp hire date"; rec."emp hire date")
                {
                    ApplicationArea = All;
                    description = 'Employee Hire Date';
                }
                field("emp department"; rec."emp department")
                {
                    ApplicationArea = All;
                    description = 'Employee Department';
                }

                field("emp status"; rec."emp status")
                {
                    ApplicationArea = All;
                    description = 'Employee Status';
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

                end;
            }
        }
    }

    var
        myInt: Integer;
}