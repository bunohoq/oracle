--ex22_view.sql

/*
    View 뷰
    - 데이터베이스 오브젝트 > DB 저장
    - 가상 테이블, 뷰 테이블 등
    - select의 결과를 저장한 복사본
    - SQL(select)을 저장하는 객체(*****)
    
    create [or replace] view 뷰이름
    as  --연결부(as, is)
    select 문;
    
    사용 목적
    1. 자주 쓰는 쿼리를 저장
    2. 복잡하고 긴 쿼리를 저장
    3. 저장 객체 > 같이 데이터베이스 사용자끼리 공유 가능 > 재사용 or 협업
    4. 권한 통제 > 보안
*/

create or replace view vwInsa
as
select * from tblInsa;

select * from vwInsa; --tblInsa 테이블의 복사본

select * from (select * from tblInsa);

--자주 사용하는 쿼리 축약
create or replace view 영업부
as
select num, name, jikwi, basicpay from tblInsa where buseo = '영업부';

select * from 영업부;



--비디오 대여점 사장님 > 날마다 업무
--회원, 비디오, 대여, 반납유무, 반납예정일, 연체일, 연체료
create or replace view vwCheck
as
select 
    m.name as 회원명,
    v.name as 비디오,
    r.rentdate as 대여일,
    r.retdate as 반납일,
    g.period as 대여기간,
    r.rentdate + g.period as 반납예정일,
    round(sysdate - (r.rentdate + g.period)) as 연체일,
    round((sysdate - (r.rentdate + g.period))* g.price * 0.1) as 연체료
from tblMember m
    inner join tblRent r
        on m.seq = r.member
            inner join tblVideo v
                on v.seq = r.video
                    inner join tblGenre g 
                        on g.seq = v.genre
                        

select * from vwCheck;


create table tblTemp
as
select * from tblInsa;

--서울 직원 뷰
create or replace view vwSeoul
as
select * from tblTemp where city = '서울'; --뷰 생성 시점 > 20명

select * from vwSeoul;

--원본 테이블 조작(tblTemp)
update tblTemp set city = '제주' where num in (1001, 1005, 1008);

select * from tblTemp;

select * from vwSeoul; --20명 > 17명




--신입 사원 > 업무 > 연락처 확인 > 문자 발송!
select * from tblInsa;

create table tblMessage
as
select name, buseo, jikwi, tel from tblInsa;

select * from tblMessage;

create or replace view vwMessage
as
select name, buseo, jikwi, tel from tblInsa;

select * from vwMessage;


--뷰 사용 주의점!!
--1. select > 실행O > 뷰는 읽기 전용 테이블 역할
--2. insert > 실행O > 절대 사용 금지!
--3. update > 실행O > 절대 사용 금지!
--4. delete > 실행O > 절대 사용 금지!

--단순 뷰 > 뷰의 select가 1개의 테이블로 구성
create or replace view vwTodo
as
select * from tblTodo;


select * from vwTodo;
insert into vwTodo values (21, '뷰 만들기', sysdate, null);
update vwTodo set completedate = sysdate where seq = 21;
delete from vwTodo where seq = 21;

--복합 뷰 > 뷰의 select가 2개 이상의 테이블로 구성
select * from vwCheck;
--insert into vwCheck(tblMember.번호)
