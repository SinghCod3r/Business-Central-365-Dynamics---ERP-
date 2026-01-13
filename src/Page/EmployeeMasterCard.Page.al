page 60000 "Employee Master Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Employee Master";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Employee No."; Rec."Employee No.") { ApplicationArea = All; Importance = Promoted; Editable = false; }
                field("First Name"; Rec."First Name") { ApplicationArea = All; }
                field("Last Name"; Rec."Last Name") { ApplicationArea = All; }
                field(Department; Rec.Department) { ApplicationArea = All; }
                field(Designation; Rec.Designation) { ApplicationArea = All; }
            }

            group(Salary)
            {
                field("Basic Salary"; Rec."Basic Salary")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field(HRA; Rec.HRA)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field("Other Allowance"; Rec."Other Allowance")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field("Travelling Allowance"; Rec."Travelling Allowance")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field(Incentive; Rec.Incentive)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field("PF Amount"; Rec."PF Amount")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CalculateNetSalary();
                    end;
                }
                field("Net Salary"; Rec."Net Salary")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Strong;
                }
            }

            group("Bank Details")
            {
                field("Bank Account No."; Rec."Bank Account No.") { ApplicationArea = All; }
                field("IFSC Code"; Rec."IFSC Code") { ApplicationArea = All; }
            }

            group("Address Detail")
            {
                field(Address; Rec.Address) { ApplicationArea = All; }
                field("Address 2"; Rec."Address 2") { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
                field(State; Rec.State) { ApplicationArea = All; }
                field("Post Code"; Rec."Post Code") { ApplicationArea = All; }
                field("Country/Region Code"; Rec."Country/Region Code") { ApplicationArea = All; }
            }
            group("Additional Info")
            {
                field("Pan No."; Rec."Pan No.") { ApplicationArea = All; }
                field("Aadhaar No."; Rec."Aadhaar No.")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        if StrLen(Rec."Aadhaar No.") <> 12 then
                            Error('Aadhaar No. must be 12 digits long.');   
                    end;
                    
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(PostEntry)
            {
                ApplicationArea = All;
                Caption = 'Post Entry';
                Image = PostOrder;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Post the employee salary details to the ledger.';

                trigger OnAction()
                var
                    EmpLedger: Record "Employee_Ledger_Entry";
                    ExistingEntry: Record "Employee_Ledger_Entry";
                    NextEntryNo: Integer;
                    SalaryMonthTxt: Code[10];
                begin
                    SalaryMonthTxt := Format(Today, 0, '<Month,3>-<Year4>');

                    ExistingEntry.Reset();
                    ExistingEntry.SetRange("Employee No.", Rec."Employee No.");
                    ExistingEntry.SetRange("Salary Month", SalaryMonthTxt);
                    ExistingEntry.SetRange(Posted, true);

                    if ExistingEntry.FindFirst() then
                        Error('Salary is already posted for this employee for this month.');

                    if not Confirm(
                        'Do you want to post the salary entry for Employee %1?',
                        true,
                        Rec."Employee No.")
                    then
                        exit;

                    EmpLedger.Reset();
                    if EmpLedger.FindLast() then
                        NextEntryNo := EmpLedger."Entry No." + 1
                    else
                        NextEntryNo := 1;

                    EmpLedger.Init();
                    EmpLedger."Entry No." := NextEntryNo;
                    EmpLedger."Employee No." := Rec."Employee No.";
                    EmpLedger."First Name" := Rec."First Name";
                    EmpLedger."Last Name" := Rec."Last Name";
                    EmpLedger."Posting Date" := Today;
                    EmpLedger."Salary Month" := SalaryMonthTxt;
                    EmpLedger."Gross Salary" :=
                        Rec."Basic Salary" + Rec.HRA +
                        Rec."Other Allowance" + Rec."Travelling Allowance" +
                        Rec.Incentive;
                    EmpLedger.Deductions := Rec."PF Amount";
                    EmpLedger."Net Salary" := Rec."Net Salary";
                    EmpLedger.Posted := true;
                    EmpLedger."Document No." := 'SAL-' + Rec."Employee No." + '-' + CopyStr(SalaryMonthTxt, 1, 3);

                    EmpLedger.Insert(true);

                    Message('Salary entry successfully posted.');
                end;
            }


            action(OpenLedger)
            {
                ApplicationArea = All;
                Caption = 'View Ledger';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open the employee ledger entries page.';

                trigger OnAction()
                var
                    EmpLedger: Record "Employee_Ledger_Entry";
                begin
                    EmpLedger.Reset();
                    EmpLedger.SetRange("Employee No.", Rec."Employee No.");
                    Page.Run(Page::"Employee_Ledger_Entries", EmpLedger);
                end;
            }
        }
    }

    local procedure CalculateNetSalary()
    begin
        Rec."Net Salary" :=
            Rec."Basic Salary" +
            Rec.HRA +
            Rec.Incentive +
            Rec."Other Allowance" +
            Rec."Travelling Allowance" -
            Rec."PF Amount";
    end;
}
