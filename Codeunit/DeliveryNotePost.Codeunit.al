codeunit 50100 "Delivery Note Post"
{
    TableNo = "Delivery Note";

    trigger OnRun()
    begin
        Rec.TestField("Customer No.");
        Rec.TestField("Delivery Date");
        Rec.Posted := true;
        Rec.Modify(true);
    end;
}
