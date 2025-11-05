--ex25_pseudo.sql
/*

    의사 컬럼, pseudo column
    - 실제 컬럼이 아닌데 컬럼처럼 행동하는 객체
    
    rownum
    - 행번호
    - 시퀀스 객체 상관(X)
    - 테이블내의 레코드의 번호를 가져오는 컬럼 역학
    - 오라클 전용
    
*/
select 
    name, buseo, -- 일반 컬럼(속성) > 레코드(객체)에 따라 서로 다른 값을 가진다.
    100, --상수 > 모든 레코드가 동일한 값을 가진다.
    length(name), --함수 > 레코드(객체)에 따라 서로 다른 값을 가진다.
    rownum --의사컬럼
from tblInsa;

select name, buseo, jikwi from tblInsa where rownum = 1;
select name, buseo, jikwi from tblInsa where rownum <= 5;

select name, buseo, jikwi from tblInsa where rownum = 5; --?
select name, buseo, jikwi from tblInsa where rownum >=6 and rownum <= 10;

--*** 1. rownum은 from절이 호출될 때 계산되는 값이다.
--*** 2. where절에 의해서 결과셋이 변화가 발생할 때마다 (****) rownum의 다시 계산된다.

select name, buseo, rownum     -- 2.이미 만들어진 rownum 읽기 > 여기서 생성(계산) X 
from tblInsa;                   --  1.호출 > rownum 계산 + 각 레코드에 할당

select name, buseo, rownum    -- 3. 소비
from tblInsa                   -- 1.할당
where rownum = 1;              -- 2.조건

select name, buseo, rownum    -- 3. 소비
from tblInsa                   -- 1.할당
where rownum <= 3;              -- 2.조건

select name, buseo, rownum    -- 3. 소비
from tblInsa                   -- 1.할당
where rownum >= 3;              -- 2.조건


--서브쿼리 + rownum

--급여가 5~10등까지 가져오시오.
select name, basicpay, rownum, rnum2, rnum1 from
    (select name, basicpay, rownum as rnum2, rnum1 from 
        (select name, basicpay, rownum as rnum1     
            from tblInsa
                order by basicpay desc))
                   where rnum2 = 3 ;  
                   
--()를 추가하기 전에 where rnum2 = 어쩌구 라고 썼을경우 where이 rnum2를 아직 모르기때문에 오류 발생
--from절이 생길때마다 계산이 되기때문에 rnum1과 rownum이 다름

--순서를 따지는 쿼리를 작성!!
--1. 가장 안쪽의 서브쿼리를 작성한다. > 원하는 정렬을 한다.(***)
select * from tblInsa order by sudang desc;

--2. 원하는 정렬 상태가 된 테이블 > 행번호를 할당한다.(***)
select a.*, rownum as rnum from
    (select * from tblInsa order by sudang desc) a;
    
--3. 업무에 맏는 쿼리 작성 > 메인 쿼리
select * from
    (select a.*, rownum as rnum from
        (select * from tblInsa order by sudang desc) a)
            --where rnum = 1
            --where rnum = 5
            where rnum between 6 and 8;
    
    
--페이징 > 10명씩
select * from
    (select a.*, rownum as rnum from
        (select * from tblInsa order by sudang desc) a)
            where rnum between 1 and 10;

create or replace view vwSudang
as
select * from
    (select a.*, rownum as rnum from
        (select * from tblInsa order by sudang desc) a);
        
select * from vwSudang where rnum between 1 and 10;