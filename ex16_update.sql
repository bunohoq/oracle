--ex16_update.sql
/*

    updtae 문
    - DML
    - 원하는 행의 원하는 컬럼값을 수정하는 명령어
    
    - update 테이블명 set 컬럼명 = 값[,컬럼명 = 값] x N [where 절]

*/
--트랜잭션 처리
commit;
rollback;

select * from tblcountry; 

--대한민국 : 서울 > 세종
update tblCountry set capital = '세종'; --데이터 손상 rollback으로 백업
update tblCountry set capital = '세종' where name = '대한민국'; --유일한 조건

update tblCountry set
            capital = '제주',
            population = 5000,
            area = 20
                where name = '대한민국';

-- AS > 인구수 10% 증가

--대한민국 5000
--일본 12461 >  13707.1
update tblCountry set
        population = population * 1.1
    where continent = 'AS';

select * from tblCountry;