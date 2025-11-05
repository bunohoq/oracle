--ex19_having.sql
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
    HAVING search_condition    -- 조건 지정 > 원하는 그룹만 가져와라
    ORDER BY order_expression  -- 레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    5. SELECT
    1. FROM
    2. WHERE
    3. GROUP BY
    4. HAVING
    6. ORDER BY

    having 절
    - 그룹에 대한 조건
    
*/

select                          --3. 그룹별 통계값을 구한다.
    buseo,
    count(*),
    round(avg(basicpay))
from tblInsa                    --1. 60명의 데이터를 가져온다.
    group by buseo;             --2. 60명을 대상으로 부서별 그룹을 나눈다.
    
    
select                          --4. 그룹별 통계값을 구한다.
    buseo,
    count(*),
    round(avg(basicpay))
from tblInsa                    --1. 60명의 데이터를 가져온다.
    where basicpay >= 1500000   --2. 150만원 이상 사원
    group by buseo;             --3. 3X명을 대상으로 부서별 그룹을 나눈다.
    
    
select                          --4. 그룹별 통계값을 구한다.
    buseo,
    count(*),
    round(avg(basicpay))
from tblInsa                    --1. 60명의 데이터를 가져온다.
    group by buseo              --2. 60명을 대상으로 부서별 그룹을 나눈다.
        having avg(basicpay) >= 1500000; --3. 각 그룹별 평균급여가 150만원이상
        
        
select                       
    buseo,
    count(*),
    round(avg(basicpay))
from tblInsa                    
    where basicpay >= 1500000              --개인에 대한 질문
    group by buseo              
        having avg(basicpay) >= 2200000;   --집단에 대한 질문
        
        
--각 부서별(group by) 과장 + 부장(where)의 인워수(count)가 3명 이상(having)인 부서들?
select
    buseo,
    count(*)
from tblInsa
    where jikwi in ('과장', '부장')
        group by buseo
            having count(*) >=3;
            

--------------------------------------------------------------------------------

/*
    rollup()
    - group by의 집계 결과를 좀 더 자세하게 반환

*/
select 
    buseo,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblInsa
    group by rollup(buseo);
    
    
select 
    buseo, jikwi,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblInsa
    group by rollup(buseo, jikwi);
    
/*
    cube()
    - group by의 집계 결과를 좀 더 자세하게 반환

*/

select 
    buseo,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblInsa
    group by cube(buseo);
    
    
select 
    buseo, jikwi,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblInsa
    group by cube(buseo, jikwi);


select * from tblZoo;           --동물
select * from traffic_accident; -- 사고
select * from tblAddressBook;   -- 주소록                     