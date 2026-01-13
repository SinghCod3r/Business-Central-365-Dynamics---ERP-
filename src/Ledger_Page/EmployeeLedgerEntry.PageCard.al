page 60004 "Employee Ledger Card"
{
    Caption = 'Employee Ledger Card';
    PageType = Card;
    SourceTable = "Employee_Ledger_Entry";
    ApplicationArea = All;
    UsageCategory = Lists;
    

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; Editable = false; }
                field("Employee No."; Rec."Employee No.") { ApplicationArea = All; Editable = false; }
                field("First Name"; Rec."First Name") { ApplicationArea = All; Editable = false; }
                field("Last Name"; Rec."Last Name") { ApplicationArea = All; Editable = false; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; Editable = false; }
                field("Salary Month"; Rec."Salary Month") { ApplicationArea = All; Editable = false; }
                field("Gross Salary"; Rec."Gross Salary") { ApplicationArea = All; Editable = false; }
                field(Deductions; Rec.Deductions) { ApplicationArea = All; Editable = false; }
                field("Net Salary"; Rec."Net Salary") { ApplicationArea = All; Editable = false; }
                field(Posted; Rec.Posted) { ApplicationArea = All; Editable = false; }
                field("Document No."; Rec."Document No.") { ApplicationArea = All; Editable = false; }
            }
        }
    }
}
