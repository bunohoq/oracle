--ex09.numeric.sql

/*
    숫자 함수
    -Math.xxx()

    round()
    - 반올림 함수
    - number round(컬럼명): 정수 반환
    - number round(컬럼명, 소수이하 자릿수): 정수/실수 반환
*/


select name, 3.14 from tblInsa;

desc dual;
select * from dual; -- 시스템 테이블 > 1행 1열짜리 테이블

select round(3.14) from dual; 
-- 특정 테이블과 무관한 어떤 계산된 값을 만들어내거나
-- 혹은 테스트용으로 많이 사용하는 테이블
-- 오라클에만 존재
select round(3.14) from dual;
select round(3.14); --다른 DB

select 
    round(3.14),
    round(3.54),
    round(3.34567,1), --3.3
    round(3.34567,2), --3.35
    round(3.34567,3), --3.346
    round(3.34567,4), --3.3457
    round(3.34567,5), --3.34567
    round(3.34567,0) --3
from dual;

select 
    avg(basicpay), --1556526.66666666666666666666666666666667
    round(avg(basicpay)) --1556527 (반올림)
from tblInsa;


/*

    floor()
    - 절삭 함수 > 소수 이하를 무조건 버린다.
    - 무조건 내림 함수
    - 자신과 인접한 가장 가까운 최저 정수를 반환
    - number floor(컬럼명): 정수 반환
*/

select
    floor(3.45),--3
    floor(3.56),--3
    floor(3.67) --3
from dual;

/*

    ceil()
    - 무조건 올림 함수
    - number ceil(컬럼명): 정수 반환

*/

select
    ceil(3.45), --4
    ceil(3.56), --4
    ceil(3.67)  --4
from dual;

select 
    floor(3.9999999999999), --3
    ceil(3.00000000000001)  --4
from dual;

/*
    mod()
    - 나머지 함수
    - number mod(피제수, 제수)
*/
select 
    floor(10/3) as 몫,
    mod(10, 3) as 나머지
from dual;

-- round(), floor(), ceil(), mod()

select
    abs(10), abs(-10),
    power(2,2), power(2,3), power(2,4), --제곱
    sqrt(4), sqrt(9), sqrt(16) --제곱근
from dual;


