page 50107 EmployeeSetupCardPAGE
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeSetupTable;
    caption = 'Employee Setup Card';
    
    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                caption = 'No Series Setup';
                field("Primary Key"; Rec."Primary Key")
                {
                    ApplicationArea = All;
                    description = 'Primary Key';
                    visible = false;
                }
                field("Employee ID Nos"; Rec."Employee ID Nos")
                {
                    ApplicationArea = All;
                    description = 'Employee ID Nos';
                }
                field("Employee Code Nos"; Rec."Employee Code Nos")
                {
                    ApplicationArea = All;
                    description = 'Employee Code Nos';
                }
                field ("Department ID" ; Rec."Department ID")
                {
                    ApplicationArea = All;
                    Description = 'Employee Department Id';
                }
                }
            }
        }
    
    trigger OnOpenPage()
    begin
        if not Rec.Get('SETUP') then begin
            Rec.Init();
            Rec."Primary Key" := 'SETUP';
            Rec.Insert();
        end
    end;
    
    var
        myInt: Integer;
}