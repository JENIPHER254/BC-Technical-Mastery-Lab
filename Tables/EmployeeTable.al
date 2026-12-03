table 50104 EmployeeTable
{
    DataClassification = ToBeClassified;
    Caption = 'Employee Table';
    Description = 'This table stores employee information.';
    
    fields
    {
        field(1;"emp id"; Integer)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee ID';
            Description = 'Unique identifier for each employee.';
            notblank = true;
            TableRelation = "No. Series";
            
        }
        field(11;"emp code"; code[20])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Code';
            Description = 'Unique code for each employee.';
            notblank = true;
            TableRelation = "No. Series";
            
        }
        
        field(2;"emp name"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Name';
            Description = 'Full name of the employee.';
            notblank = true;
            
        }
        field(3;"emp address"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Address';
            Description = 'Address of the employee.';
            
        }
        field(4;"emp phone"; text[20])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Phone';
            Description = 'Phone number of the employee.';
            notblank = true;
            
        }
        field(5;"emp email"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Email';
            Description = 'Email address of the employee.';
            notblank = true;
            
        }
        field(6;"emp department"; text[50])
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Department';
            Description = 'Department to which the employee belongs.';
            notblank = true;
            
        }
        field(7;"emp salary"; Decimal)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Salary';
            Description = 'Salary of the employee.';
           
        }
        field (8;"emp hire date"; Date)
        {
            DataClassification = ToBeClassified;
            caption = 'Employee Hire Date';
            Description = 'Date when the employee was hired.';
            notblank = true;
            
        }
        // option
        field (9;"emp status"; Option )
        {
            OptionMembers = Active,Inactive,OnLeave;
            DataClassification = ToBeClassified;
            caption = 'Employee Status';
            Description = 'Current status of the employee.';
        }
        field(10;"emp gender"; Option)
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
            Clustered = false;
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
        Message('Record inserted successfully.');
    end;
    
    trigger OnModify()
    begin
        Message('Record modified successfully.');

    end;
    
    trigger OnDelete()
    begin
        Message('Record deleted successfully.');
    end;
    
    trigger OnRename()
    begin
        Message('Record renamed successfully.');
    end;
    
}