--ex24_alter.sql

/*
    DDP > 객체 조작
    - 객체 생성: create
    - 객체 수정: alter
    - 객체 삭제: drop
    
    DML > 데이터 조작
    - 데이터 생성: insert
    - 데이터 수정: update
    - 데이터 삭제: delete

    데이블 수정하기
    - 테이블 수정 > 테이블 정의 수정 > 스키마 수정 > 컬럼 수정
        > 컬럼명 or 자료형(길이) or 제약사항 등...
    - 되도록 테이블을 수정하는 상황을 발생시키면 안된다!! > 설계 신중 & 설계
    
    테이블 수정해야 하는 상황 발생!!
    1. 테이블 삭제(drop) > 테이블 DDL(create) 수정 > 수정된 DDL로 다시 테이블 생성
        a. 기존 테이블에 데이터가 없는 경우 > 아무 문제 없음 
        b. 기존 테이블에 데이터가 있는 경우 > 미리 데이터 백업 > 테이블 삭제
             > 테이블 DDL(create) 수정 > 수정된 DDL로 다시 테이블 생성
             > 백업한 데이터 다시 복구
             
    2. alter 명령어 사용 > 기존 테이블의 구조 변경
        a. 기존 테이블에 데이터가 없는 경우 > 아무 문제 없음 
        b. 기존 테이블에 데이터가 있는 경우 > 상황에 따라 비용 차이 발생
        
        
    
        
*/

drop table tblEdit;

create table tblEdit(
    --seq number primary key,
    seq number,
    name varchar2(20)
);

insert into tblEdit values(1,'마우스');
insert into tblEdit values(2,'키보드');
insert into tblEdit values(3,'모니터');

--Case1. 새로운 컬럼을 추가하기
alter table tblEdit
    add(컬럼 정의);
    
alter table tblEdit
    add(price number);
    
alter table tblEdit
    add(price number not null);

alter table tblEdit
    add(price number default 0 not null);      
    
    
 --Case 2. 컬럼을 삭제하기
 alter table tblEdit
    drop column 컬럼명;
    
alter table tblEdit
    drop column price;
    
alter table tblEdit
    drop column seq; --PK 삭제!! > 절대 금지!!
    
--Case 3. 컬럼 수정하기

insert into tblEdit values (4,'맥북 M4 프로 2025 고급형');
    
--Case 3.1 컬럼 길이 수정하기(확장/축소)
alter table tblEdit
    modify (컬럼 정의);

alter table tblEdit
    modify (name varchar2(100)); -- 확장
    
alter table tblEdit
    modify (name varchar2(20)); -- 확장
    
    
select * from tblEdit;
select max(length(name)) from tblEdit;
select name from tblEdit
    where length(name) = (select max(length(name)) from tblEdit);
desc tblEdit;



--Case 3.2 컬럼의 제약사항 수정하기(not null)
desc tblEdit;

alter table tblEdit
    modify (name varchar2(100) null); -- not null > null

alter table tblEdit
    modify (name varchar2(100) not null); --null > not null
    
alter table tblEdit
    modify (name varchar2(100) unique); --사용X > 다른 구문으로 대체
    

--Case 3.3 컬럼 자료형 바꾸기
alter table tblEdit
    modify (name number);
    
delete from tblEdit;
update tblEdit set name = null;

--Case 4. 제약 사항 조작(****)

create table tblEdit(
    --seq number primary key,
    seq number,
    name varchar2(20)
);

alter table tblEdit
    add constraint tbledit_seq_pk primary key(seq);

alter table tblEdit
    add constraint tbledit_name_uq unique(name);

alter table tblEdit
    drop constraint tbledit_name_uq;
 

desc tblEdit;