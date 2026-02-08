
CREATE TABLE tbl_abc_bank_branches
(
abc_bank_branch_id NUMBER,
abc_bank_branch_code VARCHAR(50),
abc_bank_branch_location VARCHAR2(50),
abc_bank_branch_ifsc VARCHAR2(50),
CONSTRAINT bank_branch_pk PRIMARY KEY(abc_bank_branch_id )
);

CREATE table tbl_abc_bank_accounts
(
bank_acc_id NUMBER,
bank_acc_type VARCHAR2(50)NOT NULL,
bank_acc_code VARCHAR2(50)NOT NULL,
CONSTRAINT acc_id_pk PRIMARY key(bank_acc_id )
);

INSERT INTO tbl_abc_bank_accounts VALUES(100,'saving','svng');
INSERT INTO tbl_abc_bank_accounts VALUES(101,'current','cur');
INSERT INTO tbl_abc_bank_accounts VALUES(102,'salary','slry');

CREATE SEQUENCE sqbranch INCREMENT by 1 START WITH 200 NOMAXVALUE;

CREATE OR replace procedure sp_branches as
BEGIN
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC001', 'Chennai',    'ABC0000001');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval,'ABC002', 'Bangalore', 'ABC0000002');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC003', 'Mumbai',    'ABC0000003');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC004', 'Delhi',     'ABC0000004');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC005', 'Hyderabad', 'ABC0000005');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC006', 'Pune',      'ABC0000006');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC007', 'Kolkata',   'ABC0000007');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC008', 'Coimbatore','ABC0000008');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC009', 'Madurai',   'ABC0000009');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval,'ABC010', 'Trichy',    'ABC0000010');
COMMIT;
end;
/

SELECT * FROM tbl_abc_bank_branches;
SELECT * FROM tbl_abc_bank_accounts;

CREATE table 
(
    abc_bank_customer_id NUMBER,
    abc_bank_customer_name VARCHAR2(50),
    abc_bank_customer_address VARCHAR2(100),
    abc_bank_customer_
CREATE TABLE tbl_abc_bank_branches
(
abc_bank_branch_id NUMBER,
abc_bank_branch_code VARCHAR(50),
abc_bank_branch_location VARCHAR2(50),
abc_bank_branch_ifsc VARCHAR2(50),
CONSTRAINT bank_branch_pk PRIMARY KEY(abc_bank_branch_id )
);

CREATE table tbl_abc_bank_accounts
(
bank_acc_id NUMBER,
bank_acc_type VARCHAR2(50)NOT NULL,
bank_acc_code VARCHAR2(50)NOT NULL,
CONSTRAINT acc_id_pk PRIMARY key(bank_acc_id )
);

INSERT INTO tbl_abc_bank_accounts VALUES(100,'saving','svng');
INSERT INTO tbl_abc_bank_accounts VALUES(101,'current','cur');
INSERT INTO tbl_abc_bank_accounts VALUES(102,'salary','slry');

CREATE SEQUENCE sqbranch INCREMENT by 1 START WITH 200 NOMAXVALUE;

CREATE OR replace procedure sp_branches as
BEGIN
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC001', 'Chennai',    'ABC0000001');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval,'ABC002', 'Bangalore', 'ABC0000002');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC003', 'Mumbai',    'ABC0000003');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC004', 'Delhi',     'ABC0000004');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC005', 'Hyderabad', 'ABC0000005');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC006', 'Pune',      'ABC0000006');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC007', 'Kolkata',   'ABC0000007');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC008', 'Coimbatore','ABC0000008');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval, 'ABC009', 'Madurai',   'ABC0000009');
INSERT INTO tbl_abc_bank_branches VALUES (SQBRANCH.nextval,'ABC010', 'Trichy',    'ABC0000010');
COMMIT;
end;
/

SELECT * FROM tbl_abc_bank_branches;
SELECT * FROM tbl_abc_bank_accounts;

CREATE table abc_bank_customers
(
    abc_bank_customer_id NUMBER,
    abc_bank_customer_name VARCHAR2(50),
    abc_bank_customer_address VARCHAR2(100),
    abc_bank_customer_father VARCHAR2(50),
    abc_bank_customer_mother VARCHAR2(50),
    abc_bank_customer_nomine VARCHAR2(50),
    abc_bank_customer_acctype_id NUMBER,
    abc_bank_customer_accno VARCHAR2(20),
    abc_bank_customer_custype VARCHAR2(50),
    abc_bank_cust_acc_open_date DATE,
    abc_bank_customer_sign BLOB,
    abc_bank_customer_dob DATE,
    abc_bank_home_branchid NUMBER,
    abc_bank_customer_pan VARCHAR2(30),
    abc_bank_customer_aadhar VARCHAR2(12),
    abc_bank_customer_photo BLOB,
    abc_bank_customer_email VARCHAR2(50),
    abc_bank_customer_phno VARCHAR2(15),
    abc_bank_customer_gender CHAR(1),
    abc_bank_customer_balance NUMBER,
    abc_bank_customer_user NUMBER,
    abc_bank_customer_pwd VARCHAR2(10),
    abc_bank_customer_debit_no VARCHAR2(20),
    abc_bank_customer_credit_no VARCHAR2(20),
    abc_bank_customer_cheque_no VARCHAR2(20),
CONSTRAINT  bank_cusid_pk PRIMARY KEY(abc_bank_customer_id),
CONSTRAINT  home_branch_fk FOREIGN KEY(abc_bank_home_branchid ) REFERENCES tbl_abc_bank_branches(abc_bank_branch_id ),
CONSTRAINT  cus_acc_typ_fk FOREIGN key(abc_bank_customer_acctype_id) REFERENCES tbl_abc_bank_accounts(bank_acc_id)
);


CREATE SEQUENCE sqcusid INCREMENT by 1 START WITH 300 NOMAXVALUE;

CREATE SEQUENCE sqaccno INCREMENT by 1 START WITH 1234567891 NOMAXVALUE;

CREATE OR REPLACE PROCEDURE sp_new_account_opening (
    p_abc_bank_customer_name     IN VARCHAR2,
    p_abc_bank_customer_acctype_id IN NUMBER,
    p_abc_bank_customer_dob      IN DATE,
    p_abc_bank_home_branchid     IN NUMBER,
    p_abc_bank_customer_user     IN NUMBER,
    p_abc_bank_customer_pwd      IN VARCHAR2,
    p_abc_bank_customer_aadhar   IN VARCHAR2,
    p_msg                        OUT VARCHAR2
) AS
    l_cus_accno NUMBER;
BEGIN
    INSERT INTO abc_bank_customers (
        abc_bank_customer_id,
        abc_bank_customer_name,
        abc_bank_customer_acctype_id,
        abc_bank_customer_custype,
        abc_bank_customer_accno,
        abc_bank_customer_dob,
        abc_bank_home_branchid,
        abc_bank_customer_balance,
        abc_bank_customer_user,
        abc_bank_customer_pwd,
        abc_bank_customer_aadhar
    )
    VALUES (
        sqcusid.NEXTVAL,
        p_abc_bank_customer_name,
        p_abc_bank_customer_acctype_id,
        'silver',
        sqaccno.NEXTVAL,
        p_abc_bank_customer_dob,
        p_abc_bank_home_branchid,
       p_abc_bank_customer_user,
        p_abc_bank_customer_pwd,
        p_abc_bank_customer_aadhar
    )
    RETURNING abc_bank_customer_accno INTO l_cus_accno;

    COMMIT;

    p_msg :=
        'Account created successfully. Your A/C No is ' ||
        SUBSTR(TO_CHAR(l_cus_accno), 1, 3) ||
        'xxxxxx' ||
        SUBSTR(TO_CHAR(l_cus_accno),6);
        
        
end;
/

DECLARE
  a VARCHAR2(100);
BEGIN
  SP_NEW_ACCOUNT_OPENING(
    'mageshwaran',
    100,
    SYSDATE,
    201,
    123,
    123,
    1234567891,
    a
  );

  DBMS_OUTPUT.PUT_LINE('Output value: ' || a);
END;
/





