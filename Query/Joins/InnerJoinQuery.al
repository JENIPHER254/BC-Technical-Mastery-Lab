query 50102 "Customer to Sales Query"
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
                SqlJoinType = InnerJoin; // this fetches entries/records that are in both tables 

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