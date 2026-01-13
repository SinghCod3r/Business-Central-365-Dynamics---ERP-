table 60000 "Employee Master"
{
    DataClassification = CustomerContent;

    fields
    {
        field(60001; "Employee No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(60002; "First Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(60003; "Last Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(60004; Department; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(60005; Designation; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(60006; "Basic Salary"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60007; HRA; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60008; "Other Allowance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60009; "Travelling Allowance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60010; Incentive; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60011; "PF Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(60012; "Net Salary"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }

        field(60013; "Bank Account No."; Code[20])
        {
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(60023; "Bank Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(60014; "IFSC Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(60015; Address; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(60016; "Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(60017; City; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(60018; State; Text[50])
        {
            TableRelation = State;
            // OptionMembers = "Andhra Pradesh","Arunachal Pradesh","Assam","Bihar","Chhattisgarh","Goa","Gujarat","Haryana","Himachal Pradesh","Jammu and Kashmir","Jharkhand","Karnataka","Kerala","Madhya Pradesh","Maharashtra","Manipur","Meghalaya","Mizoram","Nagaland","Odisha","Punjab","Rajasthan","Sikkim","Tamil Nadu","Telangana","Tripura","Uttar Pradesh","Uttarakhand","West Bengal","Andaman Nicobar";
            DataClassification = ToBeClassified;
        }

        field(60019; "Post Code"; Code[20])
        {
            TableRelation = "Post Code";
            DataClassification = CustomerContent;
        }

        field(60020; "Country/Region Code"; Code[20])
        {
            TableRelation = "Country/Region";
            DataClassification = CustomerContent;
        }

        field(60021; "PAN No."; Code[20])
        {
            DataClassification = CustomerContent;
            trigger OnValidate()

            var
                i: Integer;
                ch: Text[1];
            begin
                if StrLen("PAN No.") <> 10 then
                    Error('PAN No. must be exactly 10 characters.');

                // First 5 must be letters
                for i := 1 to 5 do begin
                    ch := CopyStr("PAN No.", i, 1);
                    if not (ch in ['A' .. 'Z']) then
                        Error('First 5 characters of PAN must be letters (A-Z).');
                end;

                // Next 4 must be digits
                for i := 6 to 9 do begin
                    ch := CopyStr("PAN No.", i, 1);
                    if not (ch in ['0' .. '9']) then
                        Error('Characters 6 to 9 of PAN must be digits (0-9).');
                end;
                // Last must be letter
                ch := CopyStr("PAN No.", 10, 1);
                if not (ch in ['A' .. 'Z']) then
                    Error('Last character of PAN must be a letter (A-Z).');


            end;
        }

        field(60022; "Aadhaar No."; Code[20])
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                // Add Aadhaar validation logic here
                // if "Aadhaar No." <> '' then begin

                //     Error('Invalid Aadhaar Number format.');
                // end;
                if StrLen("Aadhaar No.") < 12 then begin
                    Error('Aadhaar Number must be 12 digits long.');
                end;
                if StrLen("Aadhaar No.") > 12 then begin
                    Error('Aadhaar Number cannot exceed 12 digits.');
                end;

            end;
        }
    }

    keys
    {
        key(PK; "Employee No.")
        {
            Clustered = true;
        }
    }

    // local procedure ValidateAadhaar(AadhaarNo: Code[20]): Boolean
    // begin
    //     Error('Procedure ValidateAadhaar not implemented.');
    // end;


    procedure AssignEmployeeNo()
    var
        EmpSetup: Record "Employee Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        if "Employee No." <> '' then
            exit;

        if not EmpSetup.FindFirst() then
            Error('Employee Setup is not configured.');

        EmpSetup.TestField("Employee No. Series");

        "Employee No." := NoSeriesMgt.GetNextNo(EmpSetup."Employee No. Series", Today, true);

        if "Employee No." = '' then
            Error('Failed to assign Employee No.');
    end;


    trigger OnInsert()
    begin
        if "Employee No." = '' then
            AssignEmployeeNo();

        if "Employee No." = '' then
            Error('Employee No. must be assigned before saving.');
    end;





}
