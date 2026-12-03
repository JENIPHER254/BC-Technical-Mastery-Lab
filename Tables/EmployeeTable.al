table 50104 EmployeeTable
{
    DataClassification = ToBeClassified;
    Caption = 'Employee Table';
    Description = 'This table stores employee information.';
    DataCaptionFields = "emp code";

    fields
    {
        field(1; "emp id"; Integer)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee ID';
            Description = 'Unique identifier for each employee.';
            notblank = true;

        }
        field(11; "emp code"; code[20])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Code';
            Description = 'Unique code for each employee.';
            notblank = true;
        }

        field(2; "emp name"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Name';
            Description = 'Full name of the employee.';
            notblank = true;

        }
        field(3; "emp address"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Address';
            Description = 'Address of the employee.';

        }
        field(4; "emp phone"; text[20])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Phone';
            Description = 'Phone number of the employee.';
            notblank = true;
           
        }
        field(5; "emp email"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Email';
            Description = 'Email address of the employee.';
            notblank = true;
            

        }
        field(6; "emp department"; text[50])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Department';
            Description = 'Department to which the employee belongs.';
            notblank = true;

        }
        field(7; "emp salary"; Decimal)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Salary';
            Description = 'Salary of the employee.';

        }
        field(8; "emp hire date"; Date)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Hire Date';
            Description = 'Date when the employee was hired.';
            notblank = true;

        }
        // option
        field(9; "emp status"; Option)
        {
            OptionMembers = Active,Inactive,OnLeave;
            DataClassification = ToBeClassified;
            caption = 'Employee Status';
            Description = 'Current status of the employee.';
        }
        field(10; "emp gender"; Option)
        {
            OptionMembers = Male,Female,Other;
            DataClassification = ToBeClassified;
            caption = 'Employee Gender';
            Description = 'Gender of the employee.';
        }




    }

    keys
    {
        key(Key1; "emp id")
        {
            Clustered = true;
        }
        key(Key2; "emp code")
        {
            Unique = false;
        }


    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    var
        // define variables for the EmployeeSetup record and No. Series codeunit
        EmployeeSetup: Record EmployeeSetupTable;
        NoSeries: Codeunit "No. Series";

    begin

        // check if EmployeeSetup record exists, if not raise an error
        if not EmployeeSetup.Get('SETUP') then
            Error('Employee Setup record not found.');

        // check if the No.Series codes for Employee ID and Employee Code are set up, if not raise an error
        EmployeeSetup.TestField("Employee ID Nos");
        EmployeeSetup.TestField("Employee Code Nos");

        // validate mandatory fields before inserting the record
        validate("emp name");
        validate("emp address");
        validate("emp phone");
        validate("emp email");
        validate("emp department");
        validate("emp hire date");

        // generate the next employee ID and employee code using the No.Series codeunit and assign them to respective fields
        if "emp id" = 0 then
            if not Evaluate(
             "emp id", NoSeries.GetNextNo(EmployeeSetup."Employee ID Nos", WorkDate())) then
                Error('Failed to generate Employee ID from No. Series.');

        if "emp code" = '' then
            "emp code" := NoSeries.GetNextNo(EmployeeSetup."Employee Code Nos", WorkDate());


    end;

    trigger OnModify()
    begin
        Message('Record modified successfully.');

    end;

    trigger OnDelete()
    begin
        if Confirm('Are you sure you want to delete this employee record?') then
            message('Record deleted successfully.')
        else
            Error('Delete operation cancelled.');
    end;

    trigger OnRename()
    begin
        Message('Record renamed successfully.');
    end;

}