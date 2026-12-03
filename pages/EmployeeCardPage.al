page 50103 EmployeeCardPage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = EmployeeTable;
    
    layout
    {
        area(Content)
        {
            group(PersonalInfo)
            {
                Caption = 'Personal Information';
                field("emp code"; rec."emp code")
                {
                    
                }
                field("emp id"; rec."emp id")
                {
                    
                }
                field("emp name"; rec."emp name")
                {
                    
                }
                field("emp address"; rec."emp address")
                {
                    
                }
            }
            group(EmploymentInfo)
            {
                Caption = 'Employment Information';
                field("emp department"; rec."emp department")
                {
                    
                }
                field("emp hire date"; rec."emp hire date")
                {
                    
                }
                field("emp status"; rec."emp status")
                {
                    
                }
            }
            group(ContactInfo)
            {
                Caption = 'Contact Information';
                field("emp phone"; rec."emp phone")
                {
                    
                }
                field("emp email"; rec."emp email")
                {
                    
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