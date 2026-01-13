page 60012 "Employee Ledger"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee_Ledger_Entry";
    CardPageId = "Employee Master Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; }
                field("Employee No."; Rec."Employee No.") { ApplicationArea = All; }
                field("First Name"; Rec."First Name") { ApplicationArea = All; }
                field("Last Name"; Rec."Last Name") { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("Salary Month"; Rec."Salary Month") { ApplicationArea = All; }
                field("Gross Salary"; Rec."Gross Salary") { ApplicationArea = All; }
                field("Net Salary"; Rec."Net Salary") { ApplicationArea = All; }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(PrintReport)
            {
                Caption = 'Print';
                ApplicationArea = All;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Report.Run(Report::"Employee Salary Report", true, true, Rec);
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if not Confirm('Do you want to add a new ledger entry?', false) then
            Error('Creation cancelled.');
    end;
}
