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
                field("EmployeeName"; EmployeeName)
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';
                    
                }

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
                    MyProjectCodeunit.add(1, 2);
                end;
            }
            action(employeeAnnualSalary)
            {
                ApplicationArea = All;
                Caption = 'Employee Annual Salary';

                trigger OnAction()
                begin
                    MyProjectCodeunit.calculateAnnualSalary(23000.90);
                end;
            }
            action(checkEmployeeEligibility)
            {
                ApplicationArea = All;
                Caption = 'Check Employee Eligibility';

                trigger OnAction()
                begin
                    MyProjectCodeunit.checkEmployeeElegibilityForPromotion(89, 3);
                end;
            }
            action(checkEmployeeEligibilityDynamic)
            {
                ApplicationArea = All;
                Caption = 'Check Employee Eligibility Dynamic';

                trigger OnAction()
                begin
                    MyProjectCodeunit.CheckEmployeeEligibilityForPromotionDynamic();
                end;
            }
            action(welcomeMessageDiplay)
            {
                applicationArea = All;
                caption = 'Display Welcome Message';

                trigger OnAction()
                var
                    welcomeDialog: Codeunit ProjectCodeunit;
                begin
                    welcomeDialog.setEmployeeName(EmployeeName);
                    welcomeDialog.run();

                end;
            }
        }
    }

    var
        // declare the codeunit here
        MyProjectCodeunit: Codeunit "ProjectCodeunit";
        EmployeeName: Text[100];
 
}