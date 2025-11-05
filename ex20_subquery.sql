--ex20_subquery.sql

/*
    SQL
    1. Main Query, 쿼리
    - 하나의 문장안에 하나의 select(insert, update, delete)문으로 되어 있는 쿼리
    
    2. Sub Query, 서브 쿼리, 부속 질의
    - 하나의 문장안에 또 다른 문장에 들어있는 쿼리  
    - 메인   <- 서브
    - select <- select
    - insert <- select
    - update <- select
    - delete <- select
    - 삽입 위치> 거의 대부분의 절에서 사용 가능
    - 값이 필요한 곳에 서브 쿼리가 들어갈 수 있다.

*/ 
--tblCountry. 인구수가 가장 많은 나라의 이름 ? 중국
select max(population) from tblCountry; --120660
select name from tblCountry where population = 120660;

select name from tblCountry
    where population = (select max(population) from tblCountry);
    
--tblComedian. 몸무게가 가장 많이 나가는 사람의 정보
select * from tblComedian
    where weight = (select max(weight) from tblComedian);
    
--tblInsa. 평균 급여보다 많이 받는 직원들?
select  * from tblInsa
    where basicpay >= (select avg(basicpay) from tblInsa);
    
--남자(166cm)의 여자 친구 키?
select * from tblMen;
select * from tblWomen;

select * from tblWomen
    where couple = (select name from tblMen where height = 166);
    
--남자 친구 나이가 22살인 여자친구?
select * from tblWomen
    where couple = (select name from tblMen where age = 22);
    

/*
    서브 쿼리 삽입 위치
    1. 조건절 > 비교값으로 사용
        a. 반환값이 1행 1열 > 단일값 반환 > 상수 취급 = 값 1개
        b. 반환값이 N행 1열 > 다중값 반환 > 열거형 비교 > in 연산자
        c. 반환값이 1행 N열 > 다중값 반환 > 그룹 비교 > N : N 비교
        d. 반환값이 N행 N열 > 다중값 반환 > b + c > in 연산자 + N : N 비교
        
*/
--ORA-01427: 단일 행 하위 질의에 2개 이상의 행이 리턴되었습니다.
--single-row subquery returns more than one row
select * from tblWomen
    where couple = (select name from tblMen where age = 22);
    
select * from tblWomen
    where couple = '아무개' or couple = '양세형';

select * from tblWomen
    where couple in (select name from tblMen where age = 22);

-- 급여가 260만원 이상 받는 직원 > 소속된 부서의 사원들?
select * from tblInsa
    where buseo in (select buseo from tblInsa where basicpay >= 2600000)
            and jikwi ='사원';
            
            
--'홍길동'과 같은 지역 + 같은 부서 > 직원?
select city, buseo from tblInsa where name = '홍길동'

select * from tblInsa
    where city = '서울' and buseo = '기획부';

select * from tblInsa
    where (city, buseo) = (select city, buseo from tblInsa where name = '홍길동');
    

--급여가 260만원 이상 받는 직원과 같은 부서 + 같은 지역?
select * from tblInsa
    where (buseo, city) in (select buseo, city from tblInsa where basicpay >= 2600000)