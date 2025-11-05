--ex15_insert.sql
/*

    insert 문
    - DML
    - 테이블에 데이터를 추가하는 명령어
    
    - insert into 테이블명(컬럼 리스트) values (값 리스트);
    - *** 컬럼의 개수와 값의 개수는 일치해야 한다.
    - *** 컬럼의 순서와 값의 순서는 일치해야 한다.

*/

drop table tblMemo;
create table tblMemo (
    seq number constraint tblmemo_seq_pk primary key,
    name varchar2(30) default '익명',
    memo varchar2(1000),
    regdate date default sysdate not null
);

drop sequence seqMemo;
create sequence seqMemo;

--1. 표준
--: 원본 테이블의 정의된 컬럼 순서대로 컬럼리스트와 값리스트를 작성
--: 대부분 이 방식을 사용
insert into tblMemo (seq, name, memo, regdate)
            values (seqMemo.nextVal, '홍길동', '메모입니다.', sysdate);
            
            
--2. 컬럼 리스트의 순서는 원본 테이블과 무관하다.
--: 컬럼 리스트와 값 리스트의 순서만 동일하면 된다.
insert into tblMemo (regdate, seq, name, memo)
            values (sysdate, seqMemo.nextVal, '홍길동', '메모입니다.');
                    
                    
--3. ORA-00913: 값의 수가 너무 많습니다
insert into tblMemo (seq, memo, regdate)
            values (seqMemo.nextVal, '홍길동', '메모입니다.', sysdate);
                    
                    
--4. ORA-00947: 값의 수가 충분하지 않습니다
insert into tblMemo (seq, name, memo, regdate)
            values (seqMemo.nextVal, '메모입니다.', sysdate);
                    
--5. null 컬럼 조작 (nmae, memo) > null을 넣는 방법                    
--5.a null 상수 사용 (명시)
insert into tblMemo (seq, name, memo, regdate)
            values (seqMemo.nextVal, '홍길동', null, sysdate);
            
--5.b 컬럼 생략 (암시)
insert into tblMemo (seq, name, regdate)
            values (seqMemo.nextVal, '홍길동', sysdate);
                    
                    
--6. default 조작 > 기본값을 넣는 방법
--6.a 컬럼 생략 > null 대입 > default 호출
insert into tblMemo (seq, memo, regdate)
            values (seqMemo.nextVal, '메모입니다.', sysdate);

--6.b null 상수 > default 동작 안함
insert into tblMemo (seq, name, memo, regdate)
            values (seqMemo.nextVal, null, '메모입니다.', sysdate);
            
--6.c default 상수
insert into tblMemo (seq, name, memo, regdate)
            values (seqMemo.nextVal, default, '메모입니다.', sysdate);
    
----------------------------------------------------------------------

--7. 단축
--7.a 컬럼 리스트를 생략할 수 있다.
insert into tblMemo values (seqMemo.nextVal,'아무개','메모', default); 

--7.b 컬럼 리스트를 생략하면, 테이블 원본 컬럼 순서대로 값 리스트를 생성해야한다.
insert into tblMemo values (default, seqMemo.nextVal, '아무개', '메모'); 

--7.c null 컬럼 생략 불가능
insert into tblMemo values (seqMemo.nextVal,'아무개', default); 
insert into tblMemo values (seqMemo.nextVal,'아무개', null, default);          

--7.d default 
insert into tblMemo values (seqMemo.nextVal,'메모', default); 
insert into tblMemo values (seqMemo.nextVal, default, '메모', default); 

--8.
--tblMemo 테이블 > 복사 > 새 테이블 생성(tblMemoCopy)
create table tblMemoCopy(
    seq number constraint tblmemocopy_seq_pk primary key,
    name varchar2(30) default '익명',
    memo varchar2(1000),
    regdate date default sysdate not null
);

select * from tblMemo;
select * from tblMemoCopy;
delete from tblMemoCopy;

insert into tblMemoCopy select * from tblMemo; --sub query

insert into tblMemoCopy select * from tblMemo where name = '홍길동';

--9.
--tblMemo 테이블 > 복사 > 새 테이블 생성(tblMemoCopy)
--데이터만 복사(O), 구조도 복사(O)
--제약사항은 복사가 안된다.(****)
--더미 데이터용 > 임시용 + 테스트용
drop table tblMemoCopy;

create table tblMemoCopy
as
select * from tblMemo;

select * from tblMemoCopy;

insert into tblMemoCopy values (1, '하하하', '메모', sysdate);