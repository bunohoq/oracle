--ex12_datetime_function.sql

/*
    날짜시간 함수
    sysdate
    - 시스템의 시각을 반환
    - date sysdate

*/
select sysdate from dual;

/*
    날짜 연산 (일, 시, 분, 초)
    1. 시각 - 시각 = 시간
    2. 시각 + 시간 = 시간
    3. 시각 - 시간 = 시간
*/

--1. 시각 - 시각 = 시간
-- 현재 - 입사일 = 근무시간
select 
    name, to_char(ibsadate,'yyyy-mm-dd') as 입사일,
    round(sysdate - ibsadate) as 근무일수, --6123(단위:? > 일)
    round((sysdate - ibsadate) * 24 )as 근무시수,
    round((sysdate - ibsadate) * 24 * 60 )as 근무분수,
    round((sysdate - ibsadate) * 24 * 60 * 60)as 근무초수,
    round((sysdate - ibsadate) / 30.4) as 근무개월, -- 사용금지 (정확하지 않음)
    round((sysdate - ibsadate) /365 ) as 근무년수 -- 사용금지 (정확하지 않음)
from tblInsa;

select
    title, adddate, completedate,
    round((completedate - adddate) * 24) as "실행하기 까지 걸린 시간"
from tblTodo
    order by "실행하기 까지 걸린 시간" desc;
    
--2. 시각 + 시간 = 시간
--3. 시각 - 시간 = 시간
select 
    sysdate,
    sysdate + 100 as "100일 후", --25/10/25
    sysdate - 100 as "100일 전", --25/04/08
    to_char(sysdate + 3 / 24, 'hh24:mi:ss') as "3시간 뒤",
    to_char(sysdate - (30/ 60/ 24), 'hh24:mi:ss') as "30분 전" 
from dual;

/*
    날짜 연산(월,년)
    - 시각 - 시각 = 시간(월)
    - number months_between(date, date)

*/
select 
    name, to_char(ibsadate,'yyyy-mm-dd') as 입사일,
    round(sysdate - ibsadate) as 근무일수, 
    round(months_between(sysdate, ibsadate)) as 근무개월, 
    round(months_between(sysdate, ibsadate)) as 근무년수
from tblInsa;

/*
    add_month()
    - 시각 + 시간(월) = 시각
    - 시각 - 시간(월) = 시각
    - date add_months(date, 월)
*/
select
    sysdate,
    add_months(sysdate, 3), --25/10/17
    add_months(sysdate, -2), --25/05/17
    add_months(sysdate, 3 * 12) --28/07/17
from dual;

/*
    시각 - 시각 = 결과의 단위
    1. 일, 시, 분, 초 > 연산자(-)
    2. 월, 년 > months_between()
    
    시각 + 시간, 시각 - 시간 = 추가 단위
    1. 일, 시, 분, 초 > 연산자(+)
    2. 월, 년 > add_months()
*/

select last_day(sysdate) from dual; --25/07/31 (윤년계산)

--null 처리 함수 > null value
--1. nvl
--2. nvl2
select 
    name, population,
    case
        when population is not null then population
        when population is null then 0
    end,
    nvl(population, 0),
    nvl2(population, 1, 2) --값이 있으면 1, null이면 2
from tblCountry;
