query 50108 "Customer to Sales CrossJoin"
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

                SqlJoinType = CrossJoin; // this fetches entries/records from one table and patches to each item from the other table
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