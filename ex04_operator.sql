-- ex04_operator.sql

/*

    연산자, Operator
    
    1. 산술 연산자
    - +,-,*,/
    - %(없음) > 함수로 제공(mod())
    
    2. 문자열 연산자(concat)
    -+(X), ||(O)
    
    3. 비교 연산자
    - >, >=, <, <=
    - =(==), <>(!=) 오라클(자바)
    - 논리값 반환 > boolean 없음 > 명시적 결과 표현 불가능 > 조건으로만 사용
    - 컬럼 리스트에서 사용 불가
    - 조건절에서 사용
    
    4. 논리 연산자
    - and(&&), or(||), not(!)
    - 컬럼 리스트에서 사용불가
    - 조건절에서 사용
    
    5. 대입 연산자
    - =
    - 컬럼 = 값
    - update 문
    - 복합 대입 연산자(+=, -=...) > 없음
    
    6. 3항 연산자
    - 없음 
    - 제어문 없음
    
    7. 증감 연산자
    - 없음
    
    8. SQL 연산자
    - 자바 > instanceof
    - SQL > in, between, like, is 등...
    
    
    
*/

select
    population,
    area,
    population + area,
    population - area,
    population * area,
    population / area
from tblCountry;


select name + capital from tblCountry; --ORA-01722: 수치가 부적합합니다
select name || capital from tblCountry;

select 
    population > area
from tblCountry;

select *
from tblCountry
where population > area;

select *
from tblCountry
where area > 100;

select *
from tblCountry
where area > 500;

select *
from tblCountry
where area > 100 and area < 500;

/*

    컬럼의 별칭(Alias)
    - 되도록 가공된 컬럼에 사용
    - *** 결과셋의 컬럼명이 식별자로 적합하지 않을때 > 적합한 식별자로 수정
    - *** 별칭을 생성 후 > 별칭이 컬럼명이 된다. (원래 컬럼명은 사용 불가)

*/

select 
    name as 이름,
    age -1 as kage,
    height,
    weight as "select",
    couple as 여자친구 -- "여자 친구" 완전 비추
from tblMen;


/*
    테이블  별칭
    - 편하게 코드 작성
    - 가독성 향상

*/
select name, age, height from tblMen;  --ORA-00942: 테이블 또는 뷰가 존재하지 않습니다

select hr.tblMen.name, hr.tblMen.age, hr.tblMen.height from hr.tblMen; -- 시스템에서 해당 스키마 소유자를 써줘야지 오류가 발생하지 않음 (정석)

select m.name, m.age, m.height 
from hr.tblMen m; --테이블 별칭에는 as를 안 사용함



