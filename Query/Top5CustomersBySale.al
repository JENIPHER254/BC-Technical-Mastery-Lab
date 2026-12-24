query 50106 "Top 10 Customers By Sale"
{
    QueryType = Normal;
    QueryCategory = 'Customer List';
    TopNumberOfRows = 10;
    OrderBy = descending("Posting_Date");
    Caption = 'Top 10 Customers By Sale';

    elements
    {
        dataitem(Customer_Ledger_Entries; "Cust. Ledger Entry")
        {
            column(Posting_Date; "Posting Date") { }
            column(Customer_No_; "Customer No.")
            {

            }
            column(Customer_Name; "Customer Name")
            {

            }
            filter(Credit_Amount; "Credit Amount")
            {

            }
            column(Description; Description)
            {

            }
        }
    }

    var
        myInt: Integer;

    trigger OnBeforeOpen()
    begin

    end;
}