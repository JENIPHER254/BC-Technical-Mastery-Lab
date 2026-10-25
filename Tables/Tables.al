table 50100 Emp
{
    Caption = 'Employee Table';
    Description = 'My Table Description';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1;"emp code"; code[20])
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

    // help indexing to increase performance of the table
    
    keys
    {
        // this is the primary key of the table
        key(Key1; "emp code", "emp name")
        {
            // cluster the primary key to increase performance. It is recommended to cluster the primary key of the table. This means that the data in the table will be physically stored in the order of the primary key. This can improve performance for queries that filter or sort by the primary key. Using a cluster key Helps to speed up the retrieval of data from the table, especially for large tables. It can also improve the performance of joins and aggregations that involve the clustered key.
            Clustered = true;
        }
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    // triggers are used to perform actions when certain events occur in the table. For example, you can use triggers to validate data before it is inserted into the table, or to perform calculations when data is modified.
    var
        myInt: Integer;
    
    trigger OnInsert()
    begin
        message('Record inserted successfully');
    end;
    
    trigger OnModify()
    begin
        message('Record modified successfully');
    end;
    
    trigger OnDelete()
    begin
        message('Record deleted successfully');
    end;
    
    trigger OnRename()
    begin
        message('Record renamed successfully');
    end;
    
}