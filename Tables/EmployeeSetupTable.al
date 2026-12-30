table 50105 EmployeeSetupTable
{
    DataClassification = ToBeClassified;
    Caption = 'Employee Setup Table';
    Description = 'This table stores employee setup information.';


    fields
    {
        field(1; "Primary Key"; code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Primary Key';
            Description = 'Primary key for the employee setup table.';
            NotBlank = true;
        }
        field(2; "Employee ID Nos"; code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Employee ID Nos';
            Description = 'Employee ID numbers associated with the setup.';
            TableRelation = "No. Series".Code;
        }
        field(3; "Employee Code Nos"; code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Employee Code Nos';
            Description = 'Employee code numbers associated with the setup.';
            TableRelation = "No. Series".Code;
        }
        field(4; "Department ID"; code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Department ID';
            Description = 'The Employee ID';
            TableRelation = "No. Series".code;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}