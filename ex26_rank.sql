--ex26_rank.sql

/*
    
    순위 함수
    1. rownum
    2. 순위 함수
    4. offset fetch > 12c버전 이후 도입
    
    순위 함수
    - rownum을 기반으로 만들어진 함수
    
    1.rank() over(order by 컬럼명 [asx|desc])
        - 동일값 = 동일순위
        - 누적O
    2. dense_rank() over(order by 컬럼명 [asx|desc])
        - 동일값 = 동일순위
        - 누적X
    3. row_number() over(order by 컬럼명 [asx|desc])
        - rownum 동일

*/

--tblInsa. 급여순으로 가져오시오. + 순위 표시
select a.*, rownum from
    (select name, buseo, basicpay from tblInsa order by basicpay desc) a;
    
select 
    name, buseo, basicpay,
    rank() over(order by basicpay desc) as rnum
from tblInsa;


select 
    name, buseo, basicpay,
    dense_rank() over(order by basicpay desc) as rnum
from tblInsa;

select 
    name, buseo, basicpay,
    row_number() over(order by basicpay desc) as rnum
from tblInsa;

--5위
select 
    name, buseo, basicpay,
    row_number() over(order by basicpay desc) as rnum
from tblInsa
    where (row_number() over(order by basicpay desc))=1;
    
select  * from
    (select 
        name, buseo, basicpay,
        row_number() over(order by basicpay desc) as rnum
    from tblInsa)
        where rnum = 5;
        
-------------------------------------------------------------------
-- partition by = group by
select 
    name, buseo, basicpay,
    rank() over(partition by buseo order by basicpay desc) as rnum
from tblInsa;


select 
    name, buseo, basicpay,
    rank() over(order by basicpay desc) as rnum
from tblInsa
    where buseo = '개발부';
    
select * from
    (select 
        name, buseo, basicpay,
        rank() over(partition by buseo order by basicpay desc) as rnum
    from tblInsa)
        where rnum = 1;
        
        