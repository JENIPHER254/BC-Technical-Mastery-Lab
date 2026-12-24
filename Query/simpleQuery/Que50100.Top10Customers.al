query 50100 "Top 10 Customers"
{
    Caption = 'Top 10 Customers';
    QueryType = Normal;
    TopNumberOfRows = 10;
    OrderBy = ascending(Balance);
    QueryCategory = 'Customer List';

    elements
    {
        dataitem(Customer; Customer)
        {
            column(Name; Name)
            {
            }
            column(BalanceLCY; "Balance (LCY)")
            {
            }
            column(Contact; Contact)
            {
            }
            column(EMail; "E-Mail")
            {
            }
            column(PhoneNo; "Phone No.")
            {
            }
            column(VATBusPostingGroup; "VAT Bus. Posting Group")
            {
            }
            column(Balance; Balance)
            {
            }
            column(Amount; Amount)
            {
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
