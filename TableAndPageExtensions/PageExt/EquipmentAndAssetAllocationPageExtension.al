pageextension 50111 EquipmentAndAssetAllocation extends "Customer Card"
{
    layout
    {
        addafter("Address & Contact")
        {
            group(EquipmentAndAssetAllocation)
            {
                Caption = 'Equipment and Asset Allocation';
                field(AssignedLaptopModel; Rec.AssignedLaptopModel)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Laptop Model';
                }
                field(AssignedLaptopSerialNumber; Rec.AssignedLaptopSerialNumber)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Laptop Serial Number';
                }
                field(AssignedPhoneModel; Rec.AssignedPhoneModel)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Phone Model';
                }
                field(AssignedPhoneSerialNumber; Rec.AssignedPhoneSerialNumber)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Phone Serial Number';
                }
                field(AssignedMonitorModel; Rec.AssignedMonitorModel)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Monitor Model';
                }
                field(AssignedMonitorSerialNumber; Rec.AssignedMonitorSerialNumber)
                {
                    ApplicationArea = All;
                    Caption = 'Assigned Monitor Serial Number';
                }
            }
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