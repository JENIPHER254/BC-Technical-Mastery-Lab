pageextension 50149 Wellness extends "Customer Card"
{
    layout
    {
        addbefore("Address & Contact")
        {
            group(Wellness)
            {
                Caption = 'Wellness';
                field("Fitness Programme"; Rec.FitnessProgramme)
                {
                    ApplicationArea = All;
                    Caption = 'Fitness Programme';
                }
                field("Wellness Participation Status"; Rec.WellnessParticipationStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Wellness Participation Status';
                }
                field("Preferred Work Environment"; Rec.PreferredWorkEnvironment)
                {
                    ApplicationArea = All;
                    Caption = 'Preferred Work Environment';
                }
                field("Employment Satisfaction Score"; Rec.EmploymentSatisfactionScore)
                {
                    ApplicationArea = All;
                    Caption = 'Employment Satisfaction Score';
                }
            }
        }
    }
}
    