pageextension 50112 CustomerModification extends "Customer Card"
{
    layout
    {
        modify(Name)
        {
            ApplicationArea = All;
            Caption = 'New Customer Name';
        }
        modify("No.")
        {
            ApplicationArea = All;
            Caption = 'New Customer Number';
        }
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}