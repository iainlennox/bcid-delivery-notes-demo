table 50100 "Delivery Note"
{
    Caption = 'Delivery Note';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20]) { Caption = 'No.'; }
        field(2; "Customer No."; Code[20]) { Caption = 'Customer No.'; TableRelation = Customer; }
        field(3; "Delivery Date"; Date) { Caption = 'Delivery Date'; }
        field(4; Posted; Boolean) { Caption = 'Posted'; Editable = false; }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
    }
}
