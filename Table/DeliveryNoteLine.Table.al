table 50101 "Delivery Note Line"
{
    Caption = 'Delivery Note Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20]) { Caption = 'Document No.'; TableRelation = "Delivery Note"; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Item No."; Code[20]) { Caption = 'Item No.'; TableRelation = Item; }
        field(4; Quantity; Decimal) { Caption = 'Quantity'; }
    }

    keys
    {
        key(PK; "Document No.", "Line No.") { Clustered = true; }
    }
}
