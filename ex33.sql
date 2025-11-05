--ex33.sql

/*
    지금하는 예제 테이블이 근태 관리의 일반적이 스키마가 아님.
    

    근태 관리
    - 근태 상태 관리(정상, 지각, 조퇴)
    - 2025년 6월 > 한달분 데이터(1일~30일)
    - 달력 > 출력  
    
*/
--근태 관리(출결)
create table tblDate(
    seq number primary key,         --PK
    state varchar2(30) not null,    --정상, 지각, 조퇴
    regdate date not null           --날짜
);

--06-01: 일요일
insert into tblDate (seq, state, regdate) values (1,'정상', '2025-06-02');
--06-03: 대선
insert into tblDate (seq, state, regdate) values (2,'지각', '2025-06-04');
insert into tblDate (seq, state, regdate) values (3,'정상', '2025-06-05');
--06-06: 현충일
--06-07: 토요일
--06-08: 일요일
insert into tblDate (seq, state, regdate) values (4,'지각', '2025-06-09');
insert into tblDate (seq, state, regdate) values (5,'정상', '2025-06-10');
insert into tblDate (seq, state, regdate) values (6,'정상', '2025-06-11');
insert into tblDate (seq, state, regdate) values (7,'조퇴', '2025-06-12');
insert into tblDate (seq, state, regdate) values (8,'정상', '2025-06-13');
--06-14: 토요일
--06-15: 일요일
insert into tblDate (seq, state, regdate) values (9,'정상', '2025-06-16');
insert into tblDate (seq, state, regdate) values (10,'정상', '2025-06-17');
--06-18: 결석
insert into tblDate (seq, state, regdate) values (12,'지각', '2025-06-19');
insert into tblDate (seq, state, regdate) values (13,'정상', '2025-06-20');
--06-21: 토요일
--06-22: 일요일
--06-23: 결석
insert into tblDate (seq, state, regdate) values (15,'정상', '2025-06-24');
insert into tblDate (seq, state, regdate) values (16,'지각', '2025-06-25');
insert into tblDate (seq, state, regdate) values (17,'지각', '2025-06-26');
insert into tblDate (seq, state, regdate) values (18,'정상', '2025-06-27');
--06-21: 토요일
--06-21: 일요일
insert into tblDate (seq, state, regdate) values (19,'정상', '2025-06-30');

commit;

--근태 조회
--06월 01일 ~ 06월 30일까지 모든 날짜 조회?
--***빠진 날짜 메꾸기
--1. ANSI-SQL
--2. PL/SQL
--3. Java

--2. PL/SQL
-- SQL만으로 해결(X) > 프로그래밍
declare
    vdate date;
    vcnt number;
    vstate tblDate.state%type;
begin

    --날짜(date) 생성(2025년 6월 1일 ~ 2025년 6월 30일)
    
    --seed(2025년 6월 1일)
    vdate := to_date('2025-06-01');
    
    --dbms_output.put_line(vdate);
    dbms_output.put_line(last_Day(vdate)); --25/06/30
    dbms_output.put_line(to_char(last_day(vdate),'dd'));
    
    for i in 1..to_number(to_char(last_day(vdate),'dd')) loop
        --dbms_output.put_line(i);       
        --dbms_output.put_line(vdate); --출결 날짜

        --해당 날짜(vdate)의 근태 기록을 확인?
        select count(*) into vcnt from tblDate
            where to_char(regdate, 'yyyy-mm-dd') = to_char(vdate,'yyyy-mm-dd');
            
        --dbms_output.put_line(vcnt);
        
        if vcnt > 0 then
            --정상, 지각, 조퇴
            select state into vstate from tblDate
                where to_char(regdate, 'yyyy-mm-dd') = to_char(vdate,'yyyy-mm-dd');
                dbms_output.put_line(vdate || ':' || vstate);
        else
            --주말, 공휴일, 결석
            dbms_output.put_line(vdate || ':주말, 공휴일, 결석');
            if to_char(vdate,'dy') = '토' then
                dbms_output.put_line(vdate || ':토요일');
            elsif to_char(vdate,'dy') = '일' then
                dbms_output.put_line(vdate || ':일요일');
            else
                dbms_output.put_line(vdate || ':결석 or 공휴일');

            end if;
        end if;
        
        vdate := vdate + 1;
    end loop;
end;
/

set serveroutput on;


-- 1. ANSI-SQl(*****************) = ANSI-SQL로 빠진 날짜 메꾸기
-- 계층형 쿼리
-- 루프 존재(X) > 계층형 쿼리 사용

select 
    sysdate + level
from dual
    connect by level <= 10;
    
create or replace view vwDate
as
select 
    to_date('2025-06-01') + level -1 as regdate
from dual
    connect by level <= 30;

select * from vwDate; --6월 한달 날짜
select * from tblDate; --6월 근태 기록

select 
    * 
from vwDate v
    left outer join tblDate t
        on to_char(v.regdate,'yyyy-mm-dd') = to_char(t.regdate, 'yyyy-mm-dd')
            order by v.regdate asc;
            
            
            

select 
    v.regdate,
    case
        when to_char(v.regdate, 'dy') = '토' then '토요일'
        when to_char(v.regdate, 'dy') = '일' then '일요일'
        else t.state
    end as state
from vwDate v
    left outer join tblDate t
        on to_char(v.regdate,'yyyy-mm-dd') = to_char(t.regdate, 'yyyy-mm-dd')
            order by v.regdate asc;
            
-- 공휴일 처리
create table tblHoliday(
    seq number primary key,         --PK
    regdate date not null,          --날짜
    name varchar2(30) not null      --공휴일명
);

drop table tblHoliday;

insert into tblHoliday values (1,'2025-06-03','대선');
insert into tblHoliday values (2,'2025-06-06','현충일');


select 
    v.regdate,
    case
        when to_char(v.regdate, 'dy') = '토' then '토요일'
        when to_char(v.regdate, 'dy') = '일' then '일요일'
        when h.seq is not null then h.name
        when h.seq is null and t.seq is null then '결석'
        else t.state
    end as state
from vwDate v
    left outer join tblDate t
        on to_char(v.regdate,'yyyy-mm-dd') = to_char(t.regdate, 'yyyy-mm-dd')
            left outer join tblHoliday h
                on to_char(v.regdate,'yyyy-mm-dd') = to_char(h.regdate, 'yyyy-mm-dd')
                    order by v.regdate asc;





 ----금요일 오후 2시