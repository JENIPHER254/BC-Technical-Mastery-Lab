page 50103 EmployeeCardPage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    DelayedInsert = true;
    layout
    {
        area(Content)
        {
            group(PersonalInfo)
            {
                Caption = 'Personal Information';
                field("emp code"; rec."emp code")
                {

                    ApplicationArea = All;
                    description = 'Employee Code';
                    editable = false;
                }
                field("emp id"; rec."emp id")
                {

                    ApplicationArea = All;
                    description = 'Employee ID';
                    editable = false;
                }
                field("emp name"; rec."emp name")
                {
                    ApplicationArea = All;
                    description = 'Employee Name';
                }
                field("emp address"; rec."emp address")
                {
                    ApplicationArea = All;
                    description = 'Employee Address';
                }
            }
            group(EmploymentInfo)
            {
                Caption = 'Employment Information';
                field("emp department"; rec."emp department")
                {
                    ApplicationArea = All;
                    description = 'Employee Department';
                }
                field("emp hire date"; rec."emp hire date")
                {
                    ApplicationArea = All;
                    description = 'Employee Hire Date';
                }
                field("emp status"; rec."emp status")
                {
                    ApplicationArea = All;
                    description = 'Employee Status';
                }
            }
            group(ContactInfo)
            {
                Caption = 'Contact Information';
                field("emp phone"; rec."emp phone")
                {
                    ApplicationArea = All;
                    description = 'Employee Phone';
                }
                field("emp email"; rec."emp email")
                {
                    ApplicationArea = All;
                    description = 'Employee Email';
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