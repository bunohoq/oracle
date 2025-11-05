--ex28_hierarchical.sql

/*
    
    계층형 쿼리, heierarchical query
    - 오라클 전용 쿼리
    - 레코드의 관계가 서로간에 상하 수직 구조인 경우에 사용한다.
    - 자기 참조를 하는 테이블에서 사용
    

*/

--직원 가져오기 + 상사명
--부품 가져오기 + 부모 부품의 정보

select 
    c2.name as 부품명,
    c1.name as 부모부품명
from tblComputer c1                 --부모부품
    inner join tblComputer c2       --자식부품
        on c1.seq = c2.pseq;
        
/*
    계층형 쿼리
    1. start with절 + connect by 절
    2. 계층형 쿼리에서만 사용 가능한 의사 컬럼
        a. prior
        b. level
*/

select
    seq as 번호,
    lpad(' ',(level -1) * 5)|| name as 부품명,
    prior name as 부모부품명,
    level, --세대수
    connect_by_root name as 루트레코드,
    connect_by_isleaf,
    sys_connect_by_path(name,'→')
from tblComputer
    start with seq = 1
        connect by prior seq = pseq
            order siblings by name asc;
            
            
select * from tblSelf;

select
    lpad(' ',(level - 1) * 2) || name as 직원명
from tblSelf
    start with boss is null
        connect by prior seq = boss;
        

--ANSI-SQL

        