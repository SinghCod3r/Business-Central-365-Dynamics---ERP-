page 60021 "Employee Setup"
{
    PageType = Card;
    SourceTable = "Employee Setup";
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Employee Setup';

    layout
    {
        area(Content)
        {
            group(General)
            {
                // field("Primary Key"; Rec."Primary Key") { ApplicationArea = All; }
                field("Employee No. Series"; Rec."Employee No. Series") { ApplicationArea = All; }
                field("Payroll Journal Template"; Rec."Payroll Journal Template") { ApplicationArea = All; }
                field("Payroll Journal Batch"; Rec."Payroll Journal Batch") { ApplicationArea = All; }
                field("Payroll Expense Account"; Rec."Payroll Expense Account") { ApplicationArea = All; }
                field("Salary Payable Account"; Rec."Salary Payable Account") { ApplicationArea = All; }
            }
        }
    }


}
