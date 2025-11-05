-- ex21_join.sql
/*

    관계형 데이터베이스 시스템이 지양하는 것들!!
    - 테이블을 다시 수정해서 고쳐야 할 것들!! > 테이블의 구조적 문제로 인해 발생
    
    1. 테이블에 기본키(PK)가 없는 상태 > 데이터 조작 불가능(레코드 식별 불가능)
    2. null이 많은 상태의 테이블 > 공간 낭비 + SQL 작업 불편
    3. 하나의 속성값이 원자값이 아닌 상태 > 더 이상 쪼개지지 않는 값을 넣어야 한다.
    4. 데이터가 중복되는 상태 > 데이터 관리 불편(일관성 저하)

*/
create table tblNote (
    name varchar2(30) not null,             --작성자
    content varchar2(1000) not null,        --내용
    regdate date default sysdate not null   --작성시각
);

insert into tblNote values ('홍길동', '자바 정리', default);
insert into tblNote values ('아무개', '오라클 정리', default);
insert into tblNote values ('강아지', '자료구조 정리', default);
insert into tblNote values ('홍길동', '알고리즘 정리', default);
insert into tblNote values ('강아지', '알고리즘 정리', default);

select * from tblNote;

delete from tblNote where name = '강아지';
delete from tblNote where name = '홍길동';
delete from tblNote where content = '자바 정리';
delete from tblNote where name = '홍길동' and content = '자바 정리';


drop table tblUser;

create table tblUser (
    id varchar2(30) primary key,
    name varchar2(30) not null,
    hobby1 varchar2(50),
    hobby2 varchar2(50),
    hobby3 varchar2(50)
);

insert into tblUser values ('hong', '홍길동', '운동', null, null);
insert into tblUser values ('test', '테스트', '여행', null, null);
insert into tblUser values ('dog', '강아지', null, null, null);
insert into tblUser values ('cat', '고양이', '운동', '독서', '코딩');

select * from tblUser;
select * from tblUser where hobby = '운동';
select * from tblUser where hobby like '%운동%';
update tbUser set hobby = '독서하기' where id = 'cat';

-- 쇼핑몰 판매 테이블
create table tblShop (
    seq number primary key,         --PK
    id varchar2(30) not null,       --고객 아이디
    name varchar2(30) not null,     --고객명
    tel varchar2(15) not null,      --연락처
    item varchar2(50) not null,     --상품
    qty number not null,            --수량
    regdate date default sysdate not null
);

insert into tblShop 
    values (1, 'hong', '홍길동', '010-1234-5678', '마우스', 1, default);

insert into tblShop 
    values (2, 'test', '테스트', '010-3333-4444', '키보드', 1, default);

insert into tblShop 
    values (3, 'hong', '홍길동', '010-1234-5678', '모니터', 1, default);

select * from tblShop;




-- 직원 정보
-- 직원(번호(PK), 직원명, 급여, 거주지, 담당프로젝트)
create table tblStaff (
    seq number primary key,         --직원번호(PK)
    name varchar2(30) not null,     --직원명
    salary number not null,         --급여
    address varchar2(300) not null, --거주지
    project varchar2(300)           --담당프로젝트
);

insert into tblStaff (seq, name, salary, address, project)
    values (1, '홍길동', 300, '서울시', '홍콩 수출');

insert into tblStaff (seq, name, salary, address, project)
    values (2, '아무개', 250, '인천시', 'TV 광고');
    
insert into tblStaff (seq, name, salary, address, project)
    values (3, '하하하', 350, '의정부시', '매출 분석');    

-- '홍길동'에게 담당 프로젝트를 1개 추가 > '고객 관리'


--1	홍길동	300	서울시		홍콩 수출,고객 관리
--2	아무개	250	인천시		TV 광고
--3	하하하	350	의정부시		매출 분석
--
--1	홍길동	300	서울시		홍콩 수출
--1	홍길동	300	서울시		고객 관리
--2	아무개	250	인천시		TV 광고
--3	하하하	350	의정부시		매출 분석


select * from tblStaff;


drop table tblStaff;
drop table tblProject;

-- 직원 정보
-- 직원(번호(PK), 직원명, 급여, 거주지)
create table tblStaff ( --부모 테이블
    seq number primary key,         --직원번호(PK)
    name varchar2(30) not null,     --직원명
    salary number not null,         --급여
    address varchar2(300) not null  --거주지
);

create table tblProject ( --자식 테이블
    seq number primary key,         --프로젝트 번호
    project varchar2(300) not null, --담당프로젝트
    staff_seq number not null references tblStaff(seq) --담당직원번호(FK)
);

insert into tblStaff values (1, '홍길동', 300, '서울시');
insert into tblStaff values (2, '아무개', 250, '인천시');
insert into tblStaff values (3, '테스트', 350, '의정부시');

insert into tblProject values (1, '홍콩 수출', 1); --홍길동
insert into tblProject values (2, 'TV 광고', 2); --아무개
insert into tblProject values (3, '매출 분석', 3); --테스트
insert into tblProject values (4, '고객 관리', 1); --홍길동
insert into tblProject values (5, '대리점 분양', 2); --아무개

select * from tblStaff;
select * from tblProject;

-- 'TV 광고' 담당자?
-- 2	TV 광고	2
-- 2	아무개	250	인천시
select * from tblProject where project = 'TV 광고';
select * from tblStaff where seq = 2;

select * from tblStaff 
    where seq = (select staff_seq from tblProject where project = 'TV 광고');


-- A. 신입 사원 입사 > 신규 프로젝트 배정
-- A.1 신입 사원 추가(O)
insert into tblStaff values (4, '호호호', 250, '성남시');

-- A.2 신규 프로젝트 배정(O)
insert into tblProject values (6, '자재 매입', 4);

select * from tblStaff 
    where seq = (select staff_seq from tblProject where project = '자재 매입');

-- A.3 신규 프로젝트 추가(O)
-- ORA-02291: 무결성 제약조건(HR.SYS_C007694)이 위배되었습니다- 부모 키가 없습니다
insert into tblProject values (7, '고객 유치', 5);

select * from tblProject;

select * from tblStaff 
    where seq = (select staff_seq from tblProject where project = '고객 유치');




-- B. '홍길동' 퇴사
-- B.1 '홍길동' 삭제(X)
-- ORA-02292: 무결성 제약조건(HR.SYS_C007694)이 위배되었습니다
-- - 자식 레코드가 발견되었습니다
delete from tblStaff where seq = 1;

select * from tblProject;

select * from tblStaff 
    where seq = (select staff_seq from tblProject where project = '홍콩 수출');

-- B.2 '홍길동' 삭제 전 > 업무 인수 인계(위임)
update tblProject set staff_seq = 2 where staff_seq = 1;

-- B.3 '홍길동' 삭제
delete from tblStaff where seq = 1;




/*

    조인, Join
    - (서로 관계를 맺고) 2개(1개) 이상의 테이블을 대상 > select > 1개의 결과셋

    조인의 종류(p.208 *** 책 읽을 것) - 표준 SQL
    1. 크로스 조인, cross join
    2. 내부(단순) 조인, inner join ***
    3. 외부 조인, outer join ***
    4. 셀프 조인, self join
    5. 전체 외부 조인, full outer join
    
    조인 > 관계 대수 > 연산자 중 하나
    - 테이블을 대상으로 하는 연산자
    - 테이블 + 테이블
    - 테이블 - 테이블
    - 테이블 x 테이블 = 조인    
    
    
    1. 크로스 조인, cross join
    - 카티션 곱, 데카르트 곱
    - A 테이블 x B 테이블 = 1개의 테이블
    - 쓸모 없다. > 가치 있는 행과 가치 없는 행이 뒤섞여 있다.
    - 대량의 더미 데이터 생성 용
       
*/
select * from tblCustomer; -- 고객 3명
select * from tblSales;    -- 판매 9건

-- 27개
select * from tblCustomer cross join tblSales; --ANSI-SQL
select * from tblCustomer, tblSales; --Oracle

/*

    2. 내부 조인, inner join
    - 크로스 조인에서 유효한 레코드만 추출한 조인
    
    select 컬럼리스트 from 테이블A cross join 테이블B;
    
    select 컬럼리스트 from 테이블A inner join 테이블B on 테이블A.PK = 테이블B.FK;

*/
--ANSI
select * from tblCustomer inner join tblSales on tblCustomer.seq = tblSales.cseq;

--Oracle
select * from tblCustomer, tblSales where tblCustomer.seq = tblSales.cseq;


--ORA-00918: 열의 정의가 애매합니다
select 
    tblCustomer.seq,
    tblSales.seq    
from tblCustomer 
    inner join tblSales 
        on tblCustomer.seq = tblSales.cseq;

select 
    c.seq,
    s.seq,
    c.name
from tblCustomer c
    inner join tblSales s
        on c.seq = s.cseq;



-- 고객 테이블 + 판매 테이블
-- > 어떤 고객(c.name)이 어떤 물건(s.item)을 몇 개(s.qty)를 사갔습니까?
select
    c.name as 고객명,
    s.item as 상품명,
    s.qty as 수량
from tblCustomer c
    inner join tblSales s
        on c.seq = s.cseq;

select
    item as 상품명,
    qty as 수량,
    (select name from tblCustomer where seq = tblSales.cseq)
from tblSales;


--비디오 + 장르
select
    *
from tblGenre g
    inner join tblVideo v
        on g.seq = v.genre;


--비디오 + 장르 + 대여
select
    *
from tblGenre g
    inner join tblVideo v
        on g.seq = v.genre
            inner join tblRent r
                on v.seq = r.video;

--비디오 + 장르 + 대여 + 회원
select
    m.name as 회원명,
    v.name as 비디오,
    r.rentdate as 대여일,
    g.price as 대여가격
from tblGenre g
    inner join tblVideo v
        on g.seq = v.genre
            inner join tblRent r
                on v.seq = r.video
                    inner join tblMember m
                        on m.seq = r.member;


-- hr.employees
select
    *
from employees e
    inner join departments d    
        on d.department_id = e.department_id
            inner join locations l
                on l.location_id = d.location_id
                    inner join countries c
                        on c.country_id = l.country_id
                            inner join regions r
                                on r.region_id = c.region_id
                                    inner join jobs j
                                        on j.job_id = e.job_id;




/*
    
    3. 외부 조인, outer join
    - 내부 조인의 반댓말(X)
    - 내부 조인 결과 + a
    
    select 컬럼리스트 from 테이블A 
        (left|right) outer join 테이블B 
            on 테이블A.PK = 테이블B.FK;
    
*/
select * from tblCustomer; --3명 > 5명
select * from tblSales; --9건

insert into tblCustomer values (4, '강아지', '010-1234-5678', '서울시');
insert into tblCustomer values (5, '고양이', '010-1234-5678', '서울시');

select * from tblCustomer c
    inner join tblSales s
        on c.seq = s.cseq;

select * from tblCustomer c
    left outer join tblSales s
        on c.seq = s.cseq;

-- 내부 조인
-- > 물건을 한번이라도 구매한 이력이 있는 고객의 정보와 구매 내역을 가져오시오.
select * from tblCustomer c
    inner join tblSales s
        on c.seq = s.cseq;

-- 외부 조인
-- > 모든 고객의 정보를 가져오시오.
-- > 구매 이력이 있다면 구매 이력도 같이 가져오시오.
select * from tblCustomer c
    left outer join tblSales s
        on c.seq = s.cseq;

-- 내부조인 > 프로젝트를 최소 1건 이상 담당하고 있는 직원 + 프로젝트 정보
select * from tblStaff s
    inner join tblProject p
        on s.seq = p.staff_seq;

-- 외부조인 > 담당 프로젝트의 유무와 상관없이 모든 직원 + 프로젝트 정보
select * from tblStaff s
    left outer join tblProject p
        on s.seq = p.staff_seq;

-- 비디오 + 대여 > 대여가 한번이라도 발생했던 비디오 + 대여 기록
select * from tblVideo v
    inner join tblRent r
        on v.seq = r.video;

-- 비디오 + 대여 > 대여와 무관 + 비디오 + 대여 기록
select * from tblVideo v
    left outer join tblRent r
        on v.seq = r.video;

-- 회원 + 대여 > 대여를 최소 1회 이상 했던 회원 + 대여 기록
select * from tblMember m
    inner join tblRent r
        on m.seq = r.member;

-- 회원 + 대여 > 대여와 무관 + 회원 + 대여 기록
select * from tblMember m
    left outer join tblRent r
        on m.seq = r.member;


-- 대여 기록이 있는 회원 이름 + 대여 횟수?
select
    m.seq,
    (select name from tblMember where seq = m.seq),
    count(*)
from tblMember m
    inner join tblRent r
        on m.seq = r.member
            group by m.seq;

select
    m.seq,
    (select name from tblMember where seq = m.seq),
    count(r.seq)
from tblMember m
    left outer join tblRent r
        on m.seq = r.member
            group by m.seq;


select
    *
from tblMember m
    left outer join tblRent r
        on m.seq = r.member;

/*

    내부 조인 + 셀프 조인
    외부 조인 + 셀프 조인

    4. 셀프 조인, self join
    - 1개의 테이블을 사용하는 조인
    - 테이블이 자기 스스로와 관계를 맺는 경우에 사용

*/

-- 직원 테이블
create table tblSelf (
    seq number primary key,                 --직원번호(PK)
    name varchar2(30) not null,             --직원명
    deparment varchar2(50) not null,        --부서명
    boss number null references tblSelf(seq)--상사번호(FK)
);

insert into tblSelf values (1,  '홍사장', '사장실', null);
insert into tblSelf values (2,  '김부장', '영업부', 1);
insert into tblSelf values (3,  '박과장', '영업부', 2);
insert into tblSelf values (4,  '최대리', '영업부', 3);
insert into tblSelf values (5,  '정사원', '영업부', 4);
insert into tblSelf values (6,  '이부장', '개발부', 1);
insert into tblSelf values (7,  '하과장', '개발부', 6);
insert into tblSelf values (8,  '신과장', '개발부', 6);
insert into tblSelf values (9,  '황대리', '개발부', 7);
insert into tblSelf values (10, '허사원', '개발부', 9);

-- 직원 명단을 가져오시오. 단, 상사의 이름까지
-- 1. join
-- 2. sub query
-- 3. 계층형 쿼리(오라클 전용)

select
    s2.name as 직원명,
    s2.deparment as 부서명,
    s1.name as 상사명
from tblSelf s1 --상사 테이블
    inner join tblSelf s2 --직원 테이블
        on s1.seq = s2.boss;


select
    s2.name as 직원명,
    s2.deparment as 부서명,
    s1.name as 상사명
from tblSelf s1 --상사 테이블
    right outer join tblSelf s2 --직원 테이블
        on s1.seq = s2.boss;



select
    name as 직원명,
    deparment as 부서명,
    boss,
    (select name from tblSelf where seq = a.boss)
from tblSelf a; --직원(자식) 테이블

/*
    
    5. 전체 외부 조인, full outer join
    - 서로 참조하고 있는 관계에서 사용
    - 테이블A -> (참조) -> 테이블B
    - 테이블B -> (참조) -> 테이블A
*/
select * from tblMen;
select * from tblWomen;

--강아지 
--고양이

-- 커플인 남/녀를 가져오시오.
select
    m.name as 남자,
    w.name as 여자
from tblMen m
    inner join tblWomen w
        on m.name = w.couple;

-- 커플 + 남자 솔로들..
select
    m.name as 남자,
    w.name as 여자
from tblMen m
    left outer join tblWomen w
        on m.name = w.couple;


-- 커플 + 여자 솔로들..
select
    m.name as 남자,
    w.name as 여자
from tblMen m
    right outer join tblWomen w
        on m.name = w.couple;


-- 커플 + 남자 솔로들 + 여자 솔로들..
select
    m.name as 남자,
    w.name as 여자
from tblMen m
    full outer join tblWomen w
        on m.name = w.couple;






set timing on;

select * from tblCustomer c
    inner join tblSales s
        on c.seq = s.cseq; --경과 시간: 00:00:00.004
        
        
create index idxSales on tblSales(cseq);

