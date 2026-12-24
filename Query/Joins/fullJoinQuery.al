query 50105 "Customer to Sales FullJoin"
{
    QueryType = Normal;
    QueryCategory = 'Customer List';

    elements
    {
        dataitem(CustTable; Customer)
        {
            column(Cust_No_; "No.")
            {

            }
            column(Cust_Name; Name)
            {

            }
            dataitem(Sales_Line; "Sales Line")
            {


                DataItemLink = "Sell-to Customer No." = CustTable."No.";
                SqlJoinType = FullOuterJoin; // this fetches entries/records that are in both tables and the table on the left and right

                column(Quantity; Quantity)
                {

                }


            }
        }
    }

    var
        myInt: Integer;

    trigger OnBeforeOpen()
    begin

    end;
}