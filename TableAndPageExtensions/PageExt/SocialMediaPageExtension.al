pageextension 50144 "Social Media" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            group(SocialMedia)
            {
                Caption = 'Social Media';
                field(Facebook; Rec.Facebook)
                {
                    ApplicationArea = All;
                    Caption = 'Facebook';
                }
                field(Twitter; Rec.Twitter)
                {
                    ApplicationArea = All;
                    Caption = 'Twitter';
                }
                field(Instagram; Rec.Instagram)
                {
                    ApplicationArea = All;
                    Caption = 'Instagram';
                }
                field(LinkedIn; Rec.LinkedIn)
                {
                    ApplicationArea = All;
                    Caption = 'LinkedIn';
                }
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            // action(OpenSocialMedia)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Open Social Media';
            //     Image = OpenInNewWindow;
            //     trigger OnAction()
            //     var
            //         SocialMediaHandler: Codeunit "Social Media Handler";
            //     begin
            //         SocialMediaHandler.OpenSocialMedia(Rec);
            //     end;
            // }
        }
    }
}
