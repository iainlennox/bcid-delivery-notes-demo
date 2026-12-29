page 50101 "Delivery Note List"
{
    ApplicationArea = All;
    Caption = 'Delivery Notes';
    CardPageId = "Delivery Note Card";
    Editable = false;
    PageType = List;
    SourceTable = "Delivery Note";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.") { ToolTip = 'Specifies the delivery note number.'; }
                field("Customer No."; Rec."Customer No.") { ToolTip = 'Specifies the customer.'; }
                field("Delivery Date"; Rec."Delivery Date") { ToolTip = 'Specifies when the goods are delivered.'; }
            }
        }
    }
}
