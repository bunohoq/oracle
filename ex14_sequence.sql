--ex14_sequence.sql

/*
    시퀀스, sequence
    - DB Object(계정, 테이블, 제약사항, 시퀀스 등...)
    - DDL 사용
    - 오라클 전용 객체
    - 일련 번호를 생성하는 객체(***)
    - 주로 식별자를 만드는데 사용한다.
    
    시퀀스 객체 생성하기
    - create sequence 시퀀스명;
    
    시퀀스 객체 생성하기
    - drop sequence 시퀀스명;
    
    시퀀스 객체 사용하기
    - 시퀀스명.nextVal > 호출 시 일련 번호 반환 (pop())
    - 시퀀스명.currVal > 마지막에 가져온 숫자(peek())
*/

create sequence seqNum;

select seqNum.nextVal from dual;

select * from tblMemo;

create sequence seqMemo;

drop sequence seqMemo;

insert into tblMemo (seq, name, memo, regdate)
            values(seqMemo.nextVal, '홍길동', '메모', sysdate);
            
select seqMemo.currVal from dual;
select seqMemo.nextVal from dual;

delete from tblMemo;


-- 쇼핑몰 > 상품번호 > ABC001, BDF785, D934BD32

select 'ABC' || seqNum.nextVal from dual; --ABC12

select 'ABC' || lpad(seqNum.nextVal, 3,'0') from dual; --ABC018

select seqNum.nextVal || ':' || seqMemo.nextVal from dual; --19:24 20:25

--ORA-08002: 시퀀스 SEQNUM.CURRVAL은 이 세션에서는 정의 되어 있지 않습니다
-- 로그인 후 > 최소 한번 이상 nextVal 호출해야만 currVal를 사용가능
select seqNum.currVal from dual; --20

/*
    시퀀스 객체 생성하기
    - create sequence 시퀀스명;
    
    - create sequence 시퀀스명
                    increment by n  --증감치
                    strat with n    --시작값
                    maxvalue n      --최댓값
                    minvalue n      --최솟값
                    cycle           --순환유무
                    cache n;        --임시저장

*/

drop sequence seqTest;

create sequence seqTest
                --increment by 1
                --start with 10
                --maxvalue 10
                --cycle
                cache 20
                ;
                
select seqTest.nextVal from dual; --5 > 21