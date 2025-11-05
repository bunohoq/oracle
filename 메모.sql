--------------------------------------------------------
--  파일이 생성됨 - 금요일-7월-18-2025   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Table TBLMEMO
--------------------------------------------------------

  CREATE TABLE "HR"."TBLMEMO" 
   (	"SEQ" NUMBER, 
	"NAME" VARCHAR2(30 BYTE) DEFAULT '익명', 
	"MEMO" VARCHAR2(1000 BYTE), 
	"REGDATE" DATE DEFAULT sysdate
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
REM INSERTING into HR.TBLMEMO
SET DEFINE OFF;
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (1,'홍길동','메모입니다.',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (21,'홍길동','메모입니다.',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (22,'홍길동',null,to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (23,'홍길동',null,to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (24,'익명','메모입니다.',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (25,null,'메모입니다.',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (26,'익명','메모입니다.',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (27,'홍길동','메모',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (28,'아무개','메모',to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (42,'아무개',null,to_date('25/07/18','RR/MM/DD'));
Insert into HR.TBLMEMO (SEQ,NAME,MEMO,REGDATE) values (43,'익명','메모',to_date('25/07/18','RR/MM/DD'));
--------------------------------------------------------
--  DDL for Index TBLMEMO_SEQ_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "HR"."TBLMEMO_SEQ_PK" ON "HR"."TBLMEMO" ("SEQ") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  Constraints for Table TBLMEMO
--------------------------------------------------------

  ALTER TABLE "HR"."TBLMEMO" MODIFY ("REGDATE" NOT NULL ENABLE);
  ALTER TABLE "HR"."TBLMEMO" ADD CONSTRAINT "TBLMEMO_SEQ_PK" PRIMARY KEY ("SEQ")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
