-- ex07_order.sql

/*

    [WITH <Sub Query>] 
    SELECT [all|distinct] column_list 
    FROM table_name 
    [WHERE search_condition]
    [GROUP BY group_by_expression]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    관계대수 > 연산자 > 프로젝션(SELECT column_list)
                      > 셀렉션(WHERE search_condition)
    
    SELECT column_list         -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라.
    FROM table_name            -- 데이터 소스. 어떤 테이블로부터 데이터를 가져와라.
    WHERE search_condition     -- 조건 지정 > 원하는 행만 가져와라
    ORDER BY order_expression  -- 레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    3. SELECT
    1. FROM
    2. WHERE
    4. ORDER BY
    
    ORDER BY 절
    - ORDER BY 컬럼명
    - ORDER BY 컬럼명 ASC
    - ORDER BY 컬럼명 DESC

    테이블에 저장된 데이터는 정렬 상태를 알 수 없다. > 오라클 맘대로..

*/
select * from tblInsa;
select * from tblInsa order by name asc;
select * from tblInsa order by name desc;
select * from tblInsa order by jikwi asc; --1차 정렬
select * from tblInsa order by jikwi asc, buseo desc; --2차 정렬
select * from tblInsa order by jikwi asc, buseo desc, basicpay asc; --3차 정렬

-- 비교 연산 > 숫자, 문자, 날짜 > 정렬 가능
select * from tblInsa order by basicpay asc; --숫자
select * from tblInsa order by name asc; --문자
select * from tblInsa order by ibsadate asc; --날짜

-- SELECT절의 컬럼 인덱스를 사용해서 정렬 가능
-- 첨자가 1부터 시작
select
    name, buseo, jikwi
from tblInsa
    order by 2 asc;


-- 가공된 값을 정렬 기준으로 사용
-- 급여순으로
select * from tblInsa order by basicpay desc;
select * from tblInsa order by basicpay + sudang desc;


-- 직위순으로 정렬: 부장(4), 과장(3), 대리(2), 사원(1)
select
    name, jikwi
from tblInsa
    order by jikwi asc;

select --2.
    name, jikwi,
    case
        when jikwi = '부장' then 4
        when jikwi = '과장' then 3
        when jikwi = '대리' then 2
        when jikwi = '사원' then 1
    end
from tblInsa --1.
    order by 3 asc; --3.

select
    name, jikwi,
    case
        when jikwi = '부장' then 4
        when jikwi = '과장' then 3
        when jikwi = '대리' then 2
        when jikwi = '사원' then 1
    end as jikwiSeq
from tblInsa
    order by jikwiSeq asc;

select
    name, jikwi    
from tblInsa
    order by case
        when jikwi = '부장' then 4
        when jikwi = '과장' then 3
        when jikwi = '대리' then 2
        when jikwi = '사원' then 1
    end asc;


-- tblInsa. 남자 > 여자순으로.. 컬럼(이름, 주민번호, 부서)
select
    name, ssn, buseo
from tblInsa
    order by case
        when ssn like '%-1%' then 1
        when ssn like '%-2%' then 2
    end asc;










