table 60020 "Employee Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Employee Setup';

    fields
    {
        // field(1; "Primary Key"; Code[10])
        // {
        //     DataClassification = CustomerContent;
        // }

        field(2; "Employee No. Series"; Code[20])
        {
            // TableRelation = "No. Series";
            TableRelation = "No. Series";
        }

        field(3; "Payroll Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template";
        }

        field(4; "Payroll Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name
                where("Journal Template Name" = field("Payroll Journal Template"));
        }

        field(5; "Payroll Expense Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }

        field(6; "Salary Payable Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
    }

    keys
    {
        key(PK; "Employee No. Series") { Clustered = true; }
    }
}
