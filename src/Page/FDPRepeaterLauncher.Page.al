namespace FidesiousPro.ReproMobile;

/// <summary>
/// Launcher for the Repeater variants: standard, scanner and camera.
/// </summary>
page 50109 "FDP Repeater Launcher"
{
    ApplicationArea = All;
    Caption = 'Mobile Navigate Test - Repeater';
    PageType = NavigatePage;

    layout
    {
        area(Content)
        {
            group(Repeater)
            {
                InstructionalText = 'Choose a repeater variant';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenStandard)
            {
                Caption = '1. Standard';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens the NavigatePage with the orders in a repeater on the page. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Repeater");
                end;
            }
            action(OpenScanner)
            {
                Caption = '2. Scanner';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens a copy of the repeater page with the barcode scanner add-in. A scan fills Order No. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Scanner");
                end;
            }
            action(OpenCamera)
            {
                Caption = '3. Camera';
                Image = Navigate;
                InFooterBar = true;
                ToolTip = 'Opens a copy of the repeater page with the camera barcode add-in. A scan fills Order No. Use Create test orders first if the test orders do not exist.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"FDP Navigate Camera");
                end;
            }
        }
    }
}
