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
        area(FactBoxes)
        {
            part(EmployeeDetailsPage; EmployeeDetailsPage)
            {
                ApplicationArea = All;
                SubPageLink = "emp code" = field("emp code");
            }
        }
    }

    
    actions
    {
        area(Processing)
        {
            action(SaveEmployee)
            {
                Caption = 'Save Employee';
                ApplicationArea = All;
                Image = Save;

                trigger OnAction()
                begin
                    CurrPage.SaveRecord();
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        EmployeeSetup: Record EmployeeSetupTable;
        NoSeries: Codeunit "No. Series";
        EmployeeIDNo: Code[20];
    begin
        if not EmployeeSetup.Get('SETUP') then
            Error('Employee Setup record not found.');

        EmployeeSetup.TestField("Employee ID Nos");
        EmployeeSetup.TestField("Employee Code Nos");

        if Rec."emp id" = 0 then begin
            EmployeeIDNo := NoSeries.GetNextNo(EmployeeSetup."Employee ID Nos", WorkDate());
            if not Evaluate(Rec."emp id", EmployeeIDNo) then
                Error('Employee ID No. Series must generate a numeric value. Generated value: %1', EmployeeIDNo);
        end;

        if Rec."emp code" = '' then
            Rec."emp code" := NoSeries.GetNextNo(EmployeeSetup."Employee Code Nos", WorkDate());
    end;

    var
        myInt: Integer;
}