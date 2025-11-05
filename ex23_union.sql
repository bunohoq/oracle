--ex23_union.sql

/*
    관계 대수 연산
    1. 셀렉션 > 원하는 행을 추출 > select .. where
    2. 프로젝션 > 원하는 컬럼을 추출 > select column_list
    3. 조인 > 테이블 X 테이블
    4. 합집합(union), 차집합(minus), 교집합(intersect)

    합집합(union)
    - 테이블 + 테이블
*/

select * from tblMen;
select * from tblWomen;

select * from tblMen m full outer join tblWomen w on m.name = w.couple;

select * from tblWomen union select * from tblWomen;


select * from tblInsa --컬럼이 10개
union
select * from tblTodo;--컬럼이 5개

select name, ibsadate from tblInsa --컬럼이 10개
union
select title, adddate from tblTodo;--컬럼이 5개

--쇼핑몰 > 구매이력
select * from 구매2025;
select * from 구매2024;
select * from 구매2023;


select * from 구매2025
union
select * from 구매2024
union
select * from 구매2023;

--회사 > 게시판 > 부서별 게시판
select * from 영업부게시판;
select * from 총무부게시판;
select * from 개발부게시판;

--사장님 > 모든 게시판
select * from 영업부게시판
union
select * from 총무부게시판
union
select * from 개발부게시판;

--야구선수 > 공격수, 수비수
select * from 공격수;
select * from 수비수;

select 컬럼리스트 from 공격수
union
select 컬럼리스트 from 수비수;


create table tblAAA(
    name varchar2(30) not null,
    color varchar2(30) not null
);

create table tblBBB(
    name varchar2(30) not null,
    color varchar2(30) not null
);

-- union > 수학의 집합 > 중복 제거
select * from tblAAA  --5개
union
select * from tblBBB; --5개

-- union all > 중복 허용
select * from tblAAA --5개
union all
select * from tblBBB;

--차집합
select * from tblAAA
minus
select * from tblBBB;


select * from tblBBB
minus
select * from tblAAA;

--교집합
select * from tblAAA
intersect
select * from tblBBB;