--ex27_with.sql

/*
    [WITH <Sub Query>]  --**
    SELECT [all|distinct] column_list 
    FROM table_name 
    [WHERE search_condition]
    [JOIN]  --**   
    [GROUP BY group_by_expression]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    관계대수 > 연산자 > 프로젝션(SELECT column_list)
                      > 셀렉션(WHERE search_condition)
                      
    WITH <Sub Query>           -- 인라인뷰에 잠시 이름을 붙인다. (가독성)
    SELECT column_list         -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라.
    FROM table_name            -- 데이터 소스. 어떤 테이블로부터 데이터를 가져와라.
    WHERE search_condition     -- 조건 지정 > 원하는 행만 가져와라
    GROUP BY expression        -- 그룸을 나눈다.
    HAVING search_condition    -- 조건 지정 > 원하는 그룹만 가져와라
    ORDER BY order_expression  -- 레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    1. WITH
    6. SELECT
    2. FROM
    3. WHERE
    4. GROUP BY
    5. HAVING
    7. ORDER BY
    
*/

select * from (select name, buseo, jikwi from tblInsa where city ='서울');

with seoul as (select name, buseo, jikwi from tblInsa where city ='서울')
select * from seoul;

--tblMen.몸무게(90이하) + tblWomen.몸무게(60초과) > join

select * from(select name, age, couple from tblMen where weight <= 90) a
    inner join(select name, age, couple from tblWomen where weight > 60) b
        on a.couple = b.name;
        
with a as(select name, age, couple from tblMen where weighrt <= 90),
    b as (select name, age, couple from tblWomen where weight > 60)
    
select * from a
    inner join b
        where rnum = 1;
        
with a as(select
            name, buseo, basicpay,
            rank() over(partition by buseo order by basicpay desc)as rnum
        from tblInsa)
select * from a where rnum = 1;


