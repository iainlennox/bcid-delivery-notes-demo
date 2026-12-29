page 50100 "Delivery Note Card"
{
    Caption = 'Delivery Note';
    PageType = Card;
    SourceTable = "Delivery Note";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; ToolTip = 'Specifies the delivery note number.'; }
                field("Customer No."; Rec."Customer No.") { ApplicationArea = All; ToolTip = 'Specifies the customer.'; }
                field("Delivery Date"; Rec."Delivery Date") { ApplicationArea = All; ToolTip = 'Specifies when the goods are delivered.'; }
            }
        }
    }
}
