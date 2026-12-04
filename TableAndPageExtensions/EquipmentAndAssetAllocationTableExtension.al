tableextension 50111 EquipmentAndAssetAllocation extends "Customer"
{
    fields
    {
        field(170; AssignedLaptopModel; Code[100])
        {
            Caption = 'Assigned Laptop Model';
            DataClassification = ToBeClassified;
        }
        field(171; AssignedLaptopSerialNumber; Code[100])
        {
            Caption = 'Assigned Laptop Serial Number';
            DataClassification = ToBeClassified;
        }
        field(172; AssignedPhoneModel; Code[100])
        {
            Caption = 'Assigned Phone Model';
            DataClassification = ToBeClassified;
        }
        field(173; AssignedPhoneSerialNumber; Code[100])
        {
            Caption = 'Assigned Phone Serial Number';
            DataClassification = ToBeClassified;
        }
        field(174; AssignedMonitorModel; Code[100])
        {
            Caption = 'Assigned Monitor Model';
            DataClassification = ToBeClassified;
        }
        field(176; AssignedMonitorSerialNumber; Code[100])
        {
            Caption = 'Assigned Monitor Serial Number';
            DataClassification = ToBeClassified;
        }
        
        // Add changes to table fields here
    }
    
    keys
    {
        // Add changes to keys here
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
}