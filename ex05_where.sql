-- ex05_where.sql

/*
    
    [WITH < Sub Query]
    SELECT column_list
    FROM table_name
    [WHERE search_condition]
    [GROUP BY group_by_expresion]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    관계대수 > 연산자 >프로젝션 (SELECT column_list)
                      > 셀렉션 (WHERE search_condition) 
    
    SELECT column_list      -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라
    FROM table_name         -- 데이터 소스, 어떤 테이블로부터 데이터를 가져와라
    WHERE search_condition  -- 조건 지정 > 원하는 행만 가져와라

    각 절의 순서(********************************************************)
    3. SELECT
    1. FROM
    2. WHERE
    
*/
select *
    from tblCountry -- 1
        where continent = 'AS'; --2
        
select *
    from tblCountry 
        where continent <> 'AS'; 
        
select *
    from tblCountry
        where continent != 'AS'; -- != 는 가능하지만 정식 문법이 아님
        
select *
    from tblCountry 
        where population >= 5000;

select * from tblCountry
    where continent = 'AS' or continent = 'AF';
    
--tblComedian
--1. 몸무게가 60kg이상이고, 키가 170cm 미만인 사람
select * from tblComedian
    where weight >= 60 and height < 170;
        
--2. 몸무게가 70kg 이하인 여자만
select * from tblComedian
    where weight <= 70 and gender = 'f';

--tblInsa
--3. 부서가 '개발부'이고, 급여가 150만원 이상 받은 직원
select * from tblInsa
    where buseo = '개발부' and basicpay >= 1500000;

--4. 급여 + 수당을 합한 금액이 200만원이 넘는 직원

select * from tblInsa
    where (basicpay + sudang) >= 2000000;
    
    
    
    
/*

    between (연산자)
    - where절에서 사용 > 조건으로 사용
    - 컬럼명 between 최솟값 and 최댓값
    - 범위 비교
    - 가독성 향상
    - 최솟값, 최댓값 모두 포함

*/
select * from tblInsa where basicpay >= 1000000 and basicpay <= 1200000;
select * from tblInsa where 1000000 <= basicpay and basicpay <= 1200000;
select * from tblInsa where basicpay <= 1200000 and 1000000 <= basicpay;

select * from tblInsa where basicpay between 1020000 and 1100000;


/*
    SQL에서의 비교 연산
    1. 숫자형
    2. 문자형(문자 코드)
    3. 날짜시간형
    
*/
select * from tblInsa where basicpay >= 1000000 and basicpay <= 1200000;
select * from tblInsa where basicpay between 1020000 and 1100000;

select * from tblInsa where name >= '이순신';
select * from employees where first_name <= 'F';
select * from employees where first_name >= 'J' and first_name <= 'L';
select * from employees where first_name between 'J' and 'L';

desc tblInsa;
select * from tblInsa where ibsadate < '2010-01-01';  --날짜 리터럴
select * from tblInsa where ibsadate >= '2010-01-01' and ibsadate <= '2010-12-31';  --날짜 리터럴
select * from tblInsa where ibsadate between '2010-01-01' and '2010-12-31';

/*
    in(연산자)
    - where절에서 사용 > 조건으로 사용
    - 열겨형 비교
    - 컬럼명 in (값,값,값 ...)
    - 가독석 향상
    

*/
--tblInsa 개발부 + 총무부 + 홍보부
select * from tblInsa where buseo = '개발부' or buseo = '총무부' or buseo = '홍보부';
select * from tblInsa where buseo in('개발부', '홍보부', '총무부');


-- city > 서울 + 인천
-- jikwi > 과장 + 부장
-- basicpay > 급여(250 + 300)

select * from tblInsa
    where city in ('서울', '인천')
        and jikwi in ('과장', '부장')
        and basicpay between 2500000 and 3000000;
        
/*
    like (연산자)
    - where절에서 사용 > 조건으로 사용
    - 패턴 비교
    - 컬럼명 like '패턴 문자열'
    - 정규 표현식의 초간단 버전
    
    
    패턴 문자열 구성 요소
    1. _ : 임의의 문자 1개(.)
    2. % : 임의의 문자 N개. 0~무한대(.*)
    
    
*/
-- 직원명: 김oo
select name from tblInsa;
select name from tblInsa where name like '김__';
select name from tblInsa where name like '_길_';
select name from tblInsa where name like '__수';

select * from employees where first_name like 'S%';

select name from tblInsa where name like '김%'; -- 외자도 찾아줌
select name from tblInsa where name like '%수';
select name from tblInsa where name like '%수%';

select * from employees where first_name like 'S%';

select * from tblInsa where ssn like '______-2______';
select * from tblInsa where ssn like '%-1%';

/*

    RDBMS에서의 null
    - 컬럼값이 비어있는 상태
    - null상수 제공
    - 대부분의 언어의 null은 연산의 대상이 될 수 없다.

    is null (연산자)
    - where절에서 사용
    - 컬럼명 is null
*/

select * from tblCountry;

-- 인구수가 미기재된 나라??

select * from tblCountry where population = null;
select * from tblCountry where population is null;

selent * from tblCountry where population <> null;
selent * from tblCountry where not population is null;

--tblInsa. 연락처(tel)가 없는 직원?
select * from tblInsa;
select * from tblInsa where tel is not null;

--tblTodo
select * from tblTodo;

--실행 완료
select * from tblTodo where completedate is not null;

--실행 미완료
select * from tblTodo where completedate is null;

--도서관 > 대여 테이블(컬럼: 대여날짜, 반납날짜)
-- 아직 반납을 안한 사람?
select * from 대여 where 반납날짜 is null;

--반납 완료
select * from 대여 where 반납날짜 is not null;

