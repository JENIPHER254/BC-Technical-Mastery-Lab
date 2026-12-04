page 50133 CodeUnitExecute
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    caption = 'Add Two Numbers';
    
    layout
    {
        area(Content)
        {
            group(Group)
            {
                Caption = 'Group';
                
            }
        }
    }
    
    actions
    {
        area(Processing)
        {
            action(Addition)
            {
                ApplicationArea = All;
                Caption = 'Additional Code Unit';
                
                trigger OnAction()
                begin
                    MyProjectCodeunit.Run();
                end;
            }
        }
    }
    
    var
        // declare the codeunit here
        MyProjectCodeunit: Codeunit "ProjectCodeunit";
}