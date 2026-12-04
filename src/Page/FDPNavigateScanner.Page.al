namespace FidesiousPro.ReproMobile;

using Microsoft.Sales.Document;
using System.Device;

/// <summary>
/// Navigate-scanner: copy of the Repeater variant with the hardware barcode scanner add-in (BarcodeScannerProviderAddIn). A scan fills Order No.
/// </summary>
page 50107 "FDP Navigate Scanner"
{
    ApplicationArea = All;
    Caption = 'Navigate - Scanner';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = NavigatePage;
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const(Order));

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
            }
            repeater(Orders)
            {
                Caption = 'Orders';
                Editable = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the sales order.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the name of the customer.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the posting date.';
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
        SelectedMsg: Label 'Selected order %1.', Comment = '%1 = order number';
        NotInListMsg: Label 'Order %1 is not in the list.', Comment = '%1 = order number';
        NotSupportedMsg: Label 'Barcode scanning is not supported on this device.';

    local procedure SelectOrder()
    begin
        if OrderNo = '' then
            exit;
        if Rec.Get(Rec."Document Type"::Order, OrderNo) then
            Message(SelectedMsg, OrderNo)
        else
            Message(NotInListMsg, OrderNo);
        OrderNo := '';
    end;
}
