--ex31_transanction.sql

/*
    트랜잭션, transaction
    - 데이터를 조작하는 업무들의 시간적 단위
    - 1개 이상의 DML을 묶어 놓은 단위
     ex) 은행
     
     트랜잭션 명령어(DCL > TCL)
     1. commit
        - 현재 트랜잭션의 상태를 실제 DB에 적용
     2. rollback
        - 현재 트랜잭션의 상채를 취소 처리
     3. savepoint
     

*/
create table tblTrans
as
select name, buseo, jikwi from tblInsa where city = '서울';

select * from tblTrans;

-- 우리가 하는 행동(SQL) > 반드시 시간순으로 기억(******)

-- 로그인 직후(접속) > 트랜잭션이 시작됨.
-- 트랜잭션이 관리하는 명령어(SQL) > insert, update, delete > 오라클 반영(X) > 현재 접속자 + 메모리상 적용 = 임시 적용

select * from tblTrans;

delete from tblTrans where name = '김말숙';

select * from tblTrans;

--김말숙 되살리기 (로그인한 직후로 돌아간 것)
rollback; 

select * from tblTrans;

delete from tblTrans where name = '김말숙'; --트랜잭션 추가

select * from tblTrans;

commit;

insert into tblTrans values ('호호호','기획부', '사원');

update tblTrans set jikwi = '상무' where name = '홍길동';

delete from tblTrans where name = '박문수';

select * from tblTrans;

commit;

select * from tblTrans;

delete from tblTrans where name = '김미나';

select * from tblTrans;

/*
    트랜잭션이 언제 시작해서 ~ 언제 끝나는지?
    
    새로운 트랜잭션이 시작하는 시점
    1. 클라이언트 접속 직후
    2. commit 실행 직후
    3. rollback 실행 직후
    4. DDL 실행 직후
    
    현재 트랜잭션이 종료되는 시점
    1.클라이언트 접속 종료
        a. 정상 종료
            - 현재 트랜잭션이 반영이 안된 작업이 남아있으면 > 질문? 
            - 현재 트랜잭션이 반영이 모두 완료 > 아무일도 안일어남
            
        b. 비정상 종료
            - rollback
            
    2. commit 실행 직후
    3. rollback 실행 직후
    4. DDL 실행 직후 > commit
        -create, alter, drop
*/

delete from tblTrans where name = '이재영';

select * from tblTrans;

commit;

delete from tblTrans where name = '이재영';

select * from tblTrans;

create sequence seqInsa; -- 자동 commit 실행

rollback;

select * from tblTrans;

-----------------------------------------------------

-- 클라이언트 룰 > 자동 커밋 기능(Auto commit)
-- SQL Developer > off
-- DBeaver > on

select * from tblTrans;

delete from tblTrans where name = '김인수';

select * from tblTrans;

-- savepoint
rollback;

select * from tblTrans;

insert into tblTrans values ( '후후후', '기획부', '사원');

savepoint a;

delete from tblTrans where name = '김인수';

savepoint b;

update tblTrans set jikwi = '이사' where name = '홍길동';

--현재
select * from tblTrans;

rollback to b;

select * from tblTrans;

rollback to a;

select * from tblTrans;

rollback;
