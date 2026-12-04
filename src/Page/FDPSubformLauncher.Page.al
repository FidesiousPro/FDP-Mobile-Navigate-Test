namespace FidesiousPro.ReproMobile;

/// <summary>
/// Launcher for the Subform variants: standard, scanner and camera.
/// </summary>
page 50110 "FDP Subform Launcher"
{
    ApplicationArea = All;
    Caption = 'Mobile Navigate Test - Subform';
    PageType = NavigatePage;

    layout
    {
        area(Content)
        {
            group(Subform)
            {
                InstructionalText = 'Choose a subform variant';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenStandard)
            {
                Caption = '1a. Standard';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens the NavigatePage with the orders in a subform (ListPart with repeater). Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Subform");
                end;
            }
            action(OpenPhoneFix)
            {
                Caption = '1b. Phone-fix';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens a copy of the subform page in which the step group has exactly two children: a group and the list part. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Subform Basic 2");
                end;
            }
            action(OpenScanner)
            {
                Caption = '2. Scanner';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens a copy of the subform page with the barcode scanner add-in. A scan fills Order No. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Subform Scanner");
                end;
            }
            action(OpenCamera)
            {
                Caption = '3. Camera';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens a copy of the subform page with the camera barcode add-in. A scan fills Order No. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Subform Camera");
                end;
            }
        }
    }
}
