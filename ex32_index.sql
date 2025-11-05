--ex32_index.sql

/*

    인덱스, index
    - 검색을 빠른 속도로 하기 위해 사용하는 도구
    
    데이터베이스 데이터 검색
    - 실제 DB(HDD) > 레코드의 순서가 사용자가 예상 순서가 아니다.
        > DBMA가 자체적으로 정력 + 저장
        
    - 어떤 데이터를 검색 > 처음 ~ 끝까지 차례대로 검색 > table full scan
    - 특정 컬럼 선택  > 별도의 테이블 복사 > 미리 정렬 >> 인덱스
    - 검색 > 인덱스 대상 > 결과 참조 > 실제 테이블

    자동으로 인덱스가 걸리는 컬럼
    1. Primary key
    2. Unique

*/

-- name으로 검색 > name 인덱스 > 
select * from tblInsa;
select * from tblAddressBook; -- 2000

create table tblIndex
as
select * from tblAddressBook;

insert into tblIndex select * from tblIndex;

select count(*) from tblIndex; --16384000

--시간 확인
set timing on;

-- 인덱스 없이 검색 -- 경과 시간: 00:00:07.551
select count(*) from tblIndex where name = '최민기'; --F5

--인덱스 생성
create index idxName
    on tblIndex(name);
    
drop index idxName;

-- 인덱스 사용해서 검색
select count(*) from tblIndex where name = '최민기'; --F5

select /*+ index(tblIndex idxName) */
    count(*) from tblIndex where name = '최민기'; --F5
    
select * from tblInsa where num = 1010;--경과 시간: 00:00:00.002
select * from tblInsa where name = '김종서';

select * from tblAddressBook where seq = 1250; --경과 시간: 00:00:00.002
select * from tblAddressBook where name = '조윤호'; --경과 시간: 00:00:00.006


-----------------------------------------------------------------

/*
    인덱스 종류
    1. 고유 인덱스
        - PK,UQ
        - 색인의 값이 중복 불가능
        
    2. 비고유 인덱스
        - 일반 컬럼
        - 색인의 값이 중복 가능
        
    3. 단일 인덱스
        - 컬럼 1개를 대상으로 만드는 인덱스
        - idxHometown, idxJob
        
        
    4. 복합 인덱스
        - 컬럼 N개를 대상으로 만드는 인덱스
        - idxHometownJob
        
    5. 함수 기반 인덱스
    
*/
create index idxHometown on tblIndex(hometown);

select count(*) from tblIndex where hometown = '서울'; --경과 시간: 00:00:05.749

select /*+ index(tblIndex idxHometown) */ 
    count(*) from tblIndex where hometown = '서울'; --경과 시간: 00:00:00.302
    
select /*+ index(tblIndex idxHometown) */ 
    count(*) from tblIndex where hometown = '서울' and job = '학생'; --경과 시간: 00:00:16.821
    
create index idxJob on tblIndex(job);

select /*+ index_combine(tblIndex idxHometown idxJob) */ 
    count(*) from tblIndex where hometown = '서울' and job = '학생'; --경과 시간: 00:00:02.551
    
create index idxHometownJob on tblIndex(hometown, job); 

select /*+ index(tblIndex idxHometownJob) */ 
    count(*) from tblIndex where hometown = '서울' and job = '학생'; --경과 시간: 00:00:00.034
    

-- 함수 기반 인덱스
select /*+ index(tblIndex idxEmail) */ 
    count(*) from tblIndex 
        where substr(email, instr(email,'@')) = '@naver.com';
        
create index idxEmail on tblIndex(email);
drop index idxEamil;
create index idxEmail on tblIndex(substr(email, instr(email,'@')));

/*
    인덱스를 사용해야 하는 상황
    1. 테이블에 레코드가 많을 때
    2. where절에서 사용하는 횟수가 많은 컬럼에 적용(****)
    3. 인덱스 손익분기점 > 검색 결과가 원본테이블의 10 ~ 15% 이하인 경우
    4. null을 포함한 컬럼 > 인덱스에는 null 제외
     
    인덱스를 사용하지 말아야 하는 상황
    1. 테이블에 레코드가 적을 때(풀 스캔과 차이 거의 없음)
    2. 인덱스 손익분기점 > 검색 결과가 원본테이블의 15% 이상인 경우
    3. 해당 테이블이 삽입, 수정, 삭제가 빈번할 경우(****)

    프로젝트 맨 마지막 ~ > 부하가 걸리는 작업 선별 > 
*/



