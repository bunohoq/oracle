--ex18_groupby.sql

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
    GROUP BY expression        -- 그룸을 나눈다.
    ORDER BY order_expression  -- 레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    4. SELECT
    1. FROM
    2. WHERE
    3. GROUP BY
    5. ORDER BY

    group by 절
    - 특정 기준으로 레코드들을 그룹을 나눈다. (수단)
        > 각각으 그룹을 대상으로 집계함수를 실행한다. (목적)
*/
--tblInsa. 부서별 평균 급여?
select round(avg(basicpay)) from tblInsa; -- 전체 평균 급여 .1556527

select distinct buseo from tblInsa; --7개

select round(avg(basicpay)) from tblInsa where buseo = '총무부'; --1714857
select round(avg(basicpay)) from tblInsa where buseo = '개발부'; --1387857
select round(avg(basicpay)) from tblInsa where buseo = '영업부'; --1601513
select round(avg(basicpay)) from tblInsa where buseo = '자재부'; --1416733
select round(avg(basicpay)) from tblInsa where buseo = '기획부'; --1855714
select round(avg(basicpay)) from tblInsa where buseo = '홍보부'; --1451833
select round(avg(basicpay)) from tblInsa where buseo = '인사부'; --1533000

select 
    buseo,
    round(avg(basicpay)) as "부서별 평균 급여",
    count(*) as "부서별 인원 수",
    sum(basicpay) as "부서별 총지급액",
    max(basicpay) as "부서별 최고 급액",
    min(basicpay) as "부서별 최저 급여"
from tblInsa
    group by buseo;
    

select * from tblComedian;

--남자수? 여자수? (최종 정리)
select count (*) from tblComedian where gender = 'm';
select count (*) from tblComedian where gender = 'f';

select 
    count(case
        when gender = 'm' then 1
    end) as m,
    count(case
        when gender = 'f' then 1
    end) as g
from tblComedian;

select 
    count(decode(gender, 'm', 1)) as m,
    count(decode(gender, 'f', 1)) as f
from tblComedian;

select
    gender,
    count(*)
from tblComedian
    group by gender;
    

select
    jikwi, count(*)
from tblInsa
    group by jikwi;
    
select
    city, count(*)
from tblInsa
    group by city
        order by count(*) desc;
        
-- 다중 그룹
select 
    jikwi, buseo, count(*)
from tblInsa
    group by jikwi,buseo
        order by jikwi, buseo desc;
        

--tblInsa
--급여별 그룹
--100만원 미만
--100만원 ~ 200만원
--200만원 이상

select  
    (floor(basicpay / 1000000)+1) * 100 || '만원 이하' as money,
    count(*)
from tblInsa
    group by floor(basicpay / 1000000);
    
    
    
--tblInsa. 남자수? 여자수?
select 
    count(case
        when ssn like '%-1%' then 1
    end) as 남자,
    count(case
        when ssn like '%-2%' then 1
    end) as 여자
from tblInsa;

select 
    case
        when ssn like '%-1%' then '남자'
        when ssn like '%-2%' then '여자'
    end as 성별,
    count(*) as 인원수
from tblInsa
    group by 
        case
            when ssn like '%-1%' then '남자'
            when ssn like '%-2%' then '여자'
        end;

--정답.
select
    substr(ssn, 8,1),
    count(*)
from tblInsa
    group by substr(ssn, 8, 1);

--tblTodo. 완료? 미완료?
select
    case
        when completedate is
    end as 완료,
    count(*) as 
from tblTodo;

--정답
select
    case
        when completedate is not null then 1
        else 2
    end,
    count(*)
from tblTodo
    group by case
        when completedate is not null then 1
        else 2
    end ;

--tblInsa. 과장 + 부장 몇명?, 사원 + 대리 몇명?

select 
    case
        when (jikwi = ''
    end as 간부,
    case
    end as 사원,
    count(*) as 인원수
from tblInsa;

--정답
select
    case
        when jikwi in ('과장', '부장') then 1
        else 2
    end,
    count(*)
from tblInsa
    group by case
        when jikwi in ('과장', '부장') then 1
        else 2
    end;