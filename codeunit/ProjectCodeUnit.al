codeunit 50128 ProjectCodeUnit
{
    SingleInstance = true;

    trigger OnRun()
    var
      
    begin
       
        if Dialog.StrMenu('yes,no', 0, 'Do you want to personalize the welcome message ?') = 1 then begin
            displayWelcomeMessageWithName(EmployeeName);
        end else
            displayWelcomeMessage();
    end;


    procedure add(a: Integer; b: Integer)
    var
        total: Integer;
    begin
        total := a + b;
        message('The sum of %1 and %2 is %3', a, b, total);
    end;

    procedure calculateAnnualSalary(monthlySalary: Decimal): Decimal
    begin
        annualSalary := (monthlySalary * 12);
        exit(annualSalary);
    end;

    Procedure checkEmployeeElegibilityForPromotion(PerformanceScore: Integer; YearsOfService: Integer): Boolean
    var
        isEligible: Boolean;
    begin
        // check if the emloyee's performance score is greater than or equal to 85 and the employee has been with the company for more than 2 years
        if (PerformanceScore >= 85) and (YearsOfService > 2) then begin
            isEligible := true;
            message('The employee is eligible for promotion.');
        end else begin
            isEligible := false;
            message('The employee is not eligible for promotion.');
        end;

        exit(isEligible);

    end;

    procedure CheckEmployeeEligibilityForPromotionDynamic()
    var
        PerformanceScore: Decimal;
        YearsOfService: Integer;
        IsEligible: Boolean;
    begin
        PerformanceScore := Dialog.StrMenu('Below 85,85 or higher', 0, 'Select performance score range:');
        if PerformanceScore = 0 then
            exit;

        YearsOfService := Dialog.StrMenu('0,1,2,3,4,5+', 1, 'Select years of service:') - 1;
        if YearsOfService < 0 then
            exit;

        if (PerformanceScore = 2) and (YearsOfService > 2) then begin
            IsEligible := true;
            Message('The employee is eligible for promotion.');
        end else begin
            IsEligible := false;
            Message('The employee is not eligible for promotion.');
        end;
    end;

    procedure displayWelcomeMessage()
    begin
        Message('Welcome to the AL management system')
    end;

    procedure displayWelcomeMessageWithName(name: text[50])
    begin
        Message('Welcome to the AL management system, %1', name)
    end;

    var
        annualSalary: Decimal;
        EmployeeName: Text[100];

    procedure setEmployeeName(name: Text[100])
    begin
        EmployeeName := name;
    end;
}