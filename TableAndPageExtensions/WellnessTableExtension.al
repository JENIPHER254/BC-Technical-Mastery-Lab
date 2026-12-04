tableextension 50143 Wellness extends "Customer"
{

    fields
    {
        field(101; FitnessProgramme; Code[100])
        {
            Caption = 'Fitness Programme';
            DataClassification = ToBeClassified;
        }
        field(198; WellnessParticipationStatus; Code[100])
        {
            Caption = 'Wellness Participation Status';
            DataClassification = ToBeClassified;
        }
        field(81; PreferredWorkEnvironment; Code[100])
        {
            Caption = 'Preferred Work Environment';
            DataClassification = ToBeClassified;
        }
        field(68; EmploymentSatisfactionScore; Code[100])
        {
            Caption = 'Employment Satisfaction Score';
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