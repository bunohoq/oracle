-- ex3_select.sql

-- SQL Developer > 워크시트(*sql)
-- 대부분 > 스크립트(*sql)

/*

    SELECT문
    - DML, DQL
    - SQL은 SELECT으로 시작해서 SELECT로 끝난다.
    - 데이터베이스의 특정 테이블로부처 원하는 데이터를 가져오는 명령어
    
    [WITH < Sub Query]
    SELECT column_list
    FROM table_name
    [WHERE search_condition]
    [GROUP BY group_by_expresion]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    SELECT column_list  -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라
    FROM table_name     -- 데이터 소스, 어떤 테이블로부터 데이터를 가져와라

    각 절의 순서(********************************************************)
    2. SELECT
    1. FROM

*/
select *      --2  
from tblType; --1

--hr > 샘플 데이터
select * from tabs; --tables 시스템 테이블

--EMPLOYEES > 구조?
desc employees;

select * from employees;

select first_name from employees;

select * from employees;    -- 직원 테이블
select * from departments;  -- 부서 테이블
select * from jobs;         -- 직무 테이블
select * from job_history;  -- 이력 테이블
select * from locations;    -- 부서 > 위치 테이블
select * from countries;    -- 국가 테이블
select * from regions;      -- 대륙 테이블

select * from tblCountry; --14
select * from tblComedian; --10
select * from tblDiary; -- 10
select * from tblInsa; --60
select * from tblMen; --10
select * from tblWomen; --10
select * from tblTodo; --20
select * from tblHouseKeeping; --20

select * -- 모든 컬럼
from tblCountry;

-- 관계대수 > 프로젝션(Projection)
select name -- 단일 칼럼
from tblCountry;

select name, capital -- 다중 컬럼
from tblCountry;

select capital, name -- 다중 컬럼 > select절의 컬럼 순서는 마음대로
from tblcountry;

select name, name -- 같은 컬럼 여러번 가져오기
from tblCountry;
 
select name, length(name) -- 같은 컬럼 여러번 가져오기
from tblCountry;

-- select 질의 > 결과 반환 > 항상 테이블 형태 > 결과 테이브 (Result Table), 결과셋(Resultset)

-- 에러
select * from tblCountr; --ORA-00942: 테이블 또는 뷰가 존재하지 않습니다

select nam from tblCountry; --ORA-00904: "NAM": 부적합한 식별자





