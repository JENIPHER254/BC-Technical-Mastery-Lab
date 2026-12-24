query 50103 "Customer to Sales LeftJoin"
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
                SqlJoinType = LeftOuterJoin; // this fetches entries/records that are in both tables and the table on the left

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