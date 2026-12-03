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
            
        }
        field(11;"emp code"; code[20])
        {
            DataClassification = ToBeClassified;
            
        }
        
        field(2;"emp name"; text[100])
        {
            DataClassification = ToBeClassified;
            
        }
        field(3;"emp address"; text[100])
        {
            DataClassification = ToBeClassified;
            
        }
        field(4;"emp phone"; text[20])
        {
            DataClassification = ToBeClassified;
            
        }
        field(5;"emp email"; text[100])
        {
            DataClassification = ToBeClassified;
            
        }
        field(6;"emp department"; text[50])
        {
            DataClassification = ToBeClassified;
            
        }
        field(7;"emp salary"; Decimal)
        {
            DataClassification = ToBeClassified;
           
        }
        field (8;"emp hire date"; Date)
        {
            DataClassification = ToBeClassified;
            
        }
        // option
        field (9;"emp status"; Option )
        {
            optionmembers = Active,Inactive,OnLeave;
            DataClassification = ToBeClassified;
            
        }
        field(10;"emp gender"; Option)
        {
            OptionMembers = Male,Female,Other;
            DataClassification = ToBeClassified;
            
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