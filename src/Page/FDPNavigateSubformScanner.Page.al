namespace FidesiousPro.ReproMobile;

using System.Device;

/// <summary>
/// Navigate-subform-scanner: copy of the Subform variant with the hardware barcode scanner add-in (BarcodeScannerProviderAddIn). A scan fills Order No.
/// </summary>
page 50111 "FDP Navigate Subform Scanner"
{
    ApplicationArea = All;
    Caption = 'Navigate - Subform Scanner';
    PageType = NavigatePage;

    layout
    {
        area(Content)
        {
            usercontrol(Scanner; BarcodeScannerProviderAddIn)
            {
                trigger ControlAddInReady(IsSupported: Boolean)
                begin
                    ScannerSupported := IsSupported;
                    if IsSupported then
                        CurrPage.Scanner.RequestBarcodeScannerAsync()
                    else
                        Message(NotSupportedMsg);
                end;

                trigger BarcodeReceived(Barcode: Text; Format: Text)
                begin
                    OrderNo := CopyStr(Barcode, 1, MaxStrLen(OrderNo));
                    SelectOrder();
                end;
            }
            group(Selection)
            {
                ShowCaption = false;
                group(Header)
                {
                    Visible = not Dummy;
                    field(OrderNo; OrderNo)
                    {
                        AssistEdit = true;
                        Caption = 'Order No.';
                        ToolTip = 'Type a sales order number, or choose the assist edit button to scan one with the scanner, to move to that order in the list.';

                        trigger OnAssistEdit()
                        begin
                            if ScannerSupported then
                                CurrPage.Scanner.RequestBarcodeScannerAsync()
                            else
                                Message(NotSupportedMsg);
                        end;

                        trigger OnValidate()
                        begin
                            SelectOrder();
                        end;
                    }
                    field(OnlyFiveRows; OnlyFiveRowsTxt)
                    {
                        Editable = false;
                        ShowCaption = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                        ToolTip = 'The part shows at most five rows in the BC mobile app.';
                    }
                }
                part(Lines; "FDP Order Overview Part")
                {
                    Caption = 'Orders';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Close)
            {
                Caption = 'Close';
                InFooterBar = true;
                ToolTip = 'Closes the page.';

                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }
    }

    var
        OrderNo: Code[20];
        Dummy: Boolean;
        ScannerSupported: Boolean;
        OnlyFiveRowsTxt: Text;
        OnlyFiveRowsLbl: Label 'Only five rows';
        SelectedMsg: Label 'Selected order %1.', Comment = '%1 = order number';
        NotInListMsg: Label 'Order %1 is not in the list.', Comment = '%1 = order number';
        NotSupportedMsg: Label 'Barcode scanning is not supported on this device.';

    trigger OnOpenPage()
    begin
        OnlyFiveRowsTxt := OnlyFiveRowsLbl;
    end;

    local procedure SelectOrder()
    begin
        if OrderNo = '' then
            exit;
        if CurrPage.Lines.Page.SelectOrder(OrderNo) then
            Message(SelectedMsg, OrderNo)
        else
            Message(NotInListMsg, OrderNo);
        OrderNo := '';
    end;
}
