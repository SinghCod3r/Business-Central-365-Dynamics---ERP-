table 60003 "Employee_Ledger_Entry"

{
    DataClassification = CustomerContent;
    Caption = 'Employee Ledger Entry';

    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }
        field(2; "Employee No."; Code[20]) { }
        field(3; "Posting Date"; Date) { }
        field(4; "Salary Month"; Code[10]) { }
        field(5; "Gross Salary"; Decimal) { }
        field(6; Deductions; Decimal) { }
        field(7; "Net Salary"; Decimal) { }
        field(8; Posted; Boolean) { }
        field(9; "Document No."; Code[20]) { }
        field(10; "First Name"; Text[50]) { }
        field(11; "Last Name"; Text[50]) { }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(Employee; "Employee No.") { }
    }
}
