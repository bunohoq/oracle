
-- ex01.sql

--단일 라인 주석

/*
    다중 라인 주석
/*


/*

    자바 응용 프로그햄 > 목적? > 데이터 관리
    1. 파일 시스템(입출력) 
    2. 관계형 데이터베이스(Relational Database, RDB) > 종착점
        - 데이터 > 표 저장
    3. 관계형 데이터베이스 관리 시스템 
        -(Relational Database Management, RDBMS) 
    
    -DB, RDB, DBMS, RDBMS > 오라클
    
    
    UI없이 동작하는 프로그램
    - 윈도우즈 > 서비스
    - 리눅스 > 데몬(daemon)
    
    
    오라클 제품 버전
    -Oralce 1.0 ~ 11g, 12c, 18c, 21c, 23c 
    
    오라클 제품 종류
    -Oracle Enterprise > 상업용 > 유료
    -Oracle Express Edition(XE) > 개인용, 소형기업 > 무료
    
    오라클 설치
    -setup.exe 실행
    - 설지 완료
    
    오라클 동작 중?
    1. 작업 관리자
        -OracleServiceXE > 오라클(***)
        -OracleOraDB18Home1TNSListener > 클라이언트 접속 서비스
        
        
    2. Win + R > services.msc
        -서비스 창
        
    3.터미널
        -ner start //상태 확인
        -net stop 서비스명
            -net stop OracleServiceXE
        -ner start 서비스명
            -net start OracleServiceXE
    
    관리자 계정
    - SYS, SYSTEM, PDB1ADMIN
    
    
    
    오라클 서버 접속하기
    - 준비물 > 클라이언트 프로그램
        - SQL Developer
        - SQL*Plus > 콘솔 프로그램
            - 터미널 > sqlplus
                - 사용자명 입력: system
                - 비밀번호 입력: java1234
            - 접속해제
                 - exit(연결을 끊음)
                 - disconnect(로그아웃)
                 - connect
            - 터미널 > sqplus
                - 사용자명 입력: sys(X)
                - 비밀번호 입력: java1234
                
                -C:user
                

    계정(일반 사용자) 생성하기
    -creat user 유저명 identified by 비밀번호;
 
    계정(일반 사용자) 삭제하기
    - drop user 유정명;
    
    계정(= 스키마)
    - 모든 자원(테이블, 기타)은 계정에 종속된다.
    
    학습용 계정
    - scott(tiger), hr
    
                
*/

alter session set "_oracle_script"=true;

create user hong identified by java1234;

drop user c##hong;

grant create session to hong;

show user;

select * from tabs;

/*
    관계형 데이터베이스 시스템과의 대화
    - SQL 사용
    
    SQL, Structured Query Language
    - 구조화된 질의 언어
    

    SQL 사용 계층
    1. 데이터베이스 관리자, DBA
        - 모든 것
        
    2. 데이터베이스 개발자
        - 모든 것    
    3. 응용 프로그램 개발자(= 자바 개발자)
        - 모든 것 or 일부 내용
        
        
    SQL
    - 관계형 데이터베이스 조작 언어
    
    1. SQL과 RDBMS는 서로 독립적으로 생성/관리된다.
        - 모든 데이터베이스에서 공통으로 사용하기 위해 만든 언어
        - 오라클이라는 회사에서 자신의 DB를 조작하기 위해 SQL 도입(사용)
        
    2. 표준 SQL, ANSI-SQL
        - 모든 DBMS에서 적용 가능한 SQL
    
    3. 제조사별 (DBMS) SQL
         - 특정 DB에서 적용 가능한 SQL
         - 확장된 문법
         - Oracle > PL/SQL
         - MS-SQL > T-SQL
         
    오라클 = ANSI-SQL + PL/SQL    
    오라클 수업 = ANSI-SQL(60%) + DB 설계(10%) + PL/SQL(30%)
    
    ANSI-SQL (p.29)
    
    1. DDL
        - Data Definition Language
        - 데이터 정의어(선언)
        - 구조를 생성/관리하는 명령어
        - 데이터베이스 객체(테이블, 뷰, 사용자, 인덱스 등)를
            생성/수정/삭제하는 명령어
        a. create; 생성
        b. drop; 삭제
        c. alter; 수정
        
        - 데이터베이스 관리자
        - 데이터베이스 개발자
        - 프로그래머(일부)
    
    2. DML
        - Data Manipulation Language
        - 데이터 조작어
        - 데이터를 추가/수정/삭제/조회하는 명령어
        - CRUD
        - 사용 빈도가 가장 높음
        
        a. select: 조회(읽기) > R
        b. insert: 추가 > C
        c. update: 수정 > U
        d. delete: 삭제 > D
        
        - 데이터베이스 관리자
        - 데이터베이스 개발자
        - 프로그래머(**********)
        
    3. DCL
        - Data Control Language
        - 데이터 제어어
        - 계정 관리, 보안 관리, 트랜잭션 처리 등...
        a. commit
        b. rollback
        c. grant
        d. revoke
        
        - 데이터베이스 관리자
        - 데이터베이스 개발자
        - 프로그래머(일부)
        
    4. DQL
        - Data Query Language
        - DML 중 select문을 따로 부르는 표현
        
    5. TCL
        - Transaction Control Language
        - DCL 중 commit/rollback문을 따로 부르는 표현
        
    
    오라클 인코딩
    - 1.0 ! 8 : EUR-KR
    - 9i ~ 현재: UTF-8
    
    SQL > 대소문자를 구분하지 않는다.
    - 키워드(파란색): 대문자
    - 식별자(검은색): 소문자
*/
select sysdate from dual;
SELECT sysdate FROM dual;
    
    

