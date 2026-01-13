report 60001 "Employee Salary Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Employee Salary Report';
    DefaultLayout = RDLC;
    RDLCLayout = 'Employee_Salary_Report1.rdl';

    dataset
    {
        dataitem(EmployeeLedger; "Employee_Ledger_Entry")
        {
            RequestFilterFields = "Employee No.", "Posting Date", "Salary Month", Posted;

            column(EntryNo; "Entry No.") { }
            column(EmployeeNo; "Employee No.") { }
            column(PostingDate; "Posting Date") { }
            column(SalaryMonth; "Salary Month") { }
            column(GrossSalary; "Gross Salary") { }
            column(Deductions; Deductions) { }
            column(NetSalary; "Net Salary") { }
            column(Posted; Posted) { }
            column(DocumentNo; "Document No.") { }

            // From Employee Master (variables)
            column(FirstName; FirstName) { }
            column(LastName; LastName) { }
            column(Department; Department) { }
            column(Designation; Designation) { }
            column(BankAccountNo; BankAccountNo) { }
            column(BankName; BankName) { }
            column(IFSCCode; IFSCCode) { }

            trigger OnAfterGetRecord()
            var
                Emp: Record "Employee Master";
            begin
                Clear(FirstName);
                Clear(LastName);
                Clear(Department);
                Clear(Designation);
                Clear(BankAccountNo);
                Clear(BankName);
                Clear(IFSCCode);

                if Emp.Get("Employee No.") then begin
                    FirstName := Emp."First Name";
                    LastName := Emp."Last Name";
                    Department := Emp.Department;
                    Designation := Emp.Designation;
                    BankAccountNo := Emp."Bank Account No.";
                    BankName := Emp."Bank Name";
                    IFSCCode := Emp."IFSC Code";
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange(Posted, true);
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Employee Salary Report';
        AboutText = 'This report prints employee salary ledger and master details.';
    }

    var
        FirstName: Text[50];
        LastName: Text[50];
        Department: Code[50];
        Designation: Text[50];
        BankAccountNo: Code[20];
        BankName: Text[100];
        IFSCCode: Code[20];
}
