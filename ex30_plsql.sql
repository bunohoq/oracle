--ex30_plsql.sql

/*

    PL/SQL
    - Oracle's Procedural Language extension to SQL
    - 기존의 ANSI-SQL + 절차 지향 언어 지능 추가(변수, 제어 흐름, 잭체 정의 등)
    
    
    프로시저, Procedure
    - 메서드, 함수, 서브 루틴 등
    - 순서가 있는 명령어들의 집합
    - 모든 PL/SQL 구분은 프로시저내에서 작성/동작이 가능하다.
    - 프로시저 영역 <-> ANSI-SQL 영역
    
    1. 익명 프로시저
        - 1회용 코드 작성
    
    2. 실명 프로시저
        - 재사용
        - 저장 > 저장 프로시저(Stored Procedure)
        - 데이터베이스 객체


    PL/SQL 프로시저 구조
    
    1. 4개의 블록으로 구성
        - DECLARE
        - BEGIN
        - EXCEPTION
        - END
        
    2. DECLARE
        - 선언부
        - 프로시저내에서 사용할 변수, 객체 등을 선언하는 영역
        - 생략 가능
        
    3. BEGIN ~ END
        - 구현부
        - 구현된 코드를 가지는 영역(메서드 body 영역)
        - 생략 불가능
        - 구현된 코드 > ANSI-SQL + PL/SQL
    
    4. EXCEPTION
        - 예외처리부
        - catch 역할
        - try 역할 > BEGIN ~ END
        - 생략 가능
    
    5. END
        -BEGIN ~ END
        
    [DECLARE
        변수 선언;
        객체 선언;]
    BEGIN
        업무 코드(ANSI-SQL);
        업무 코드(PL/SQL)
    [EXCEPTION
        예외 처리 코드;]
    END
    
    
    PL/SQL
    
    1. 자료형
    - ANSI-SQL과 동일
    
    2. 변수 선언하기
    - 변수명 자료형(길이) [NOT NULL] [DEFAULT 값]
    
    
    
*/
--ANSI-SQL
select * from dual;

begin
    --프로시저 영역
    --PL/SQL 구문 사용 가능 + ANSI-SQL 구문 사용 가능

end;

--dbms_output.put_line 출력
set serveroutput on; --현재 세션에만 유효

set serverout on;

--익명 프로시저 선언하기
begin
    --syso
    dbms_output.put_line('안녕하세요');
end;
/

declare
    --변수명 자료형(길이) [NOT NULL] [DEFAULT 값];
    num number;
    name varchar2(30);
    today date;
begin
    --PL/SQL 대입 연산자
    num := 10;
    dbms_output.put_line(num);
    
    name := '홍길동';
    dbms_output.put_line(name);
    
    today := sysdate;
    today := to_date('2025-07-25 09:30:40','yyyy-mm-dd hh24:mi:ss');
    dbms_output.put_line(today);
    
end;
/

declare
    num1 number;
    num2 number;
    num3 number := 30;
    num4 number default 40;
    num5 number not null := 50; --declare 블럭내에서 초기화를 해야한다.
begin

    num1 := 10;
    dbms_output.put_line(num1);
    
    dbms_output.put_line(num2);
    
    dbms_output.put_line('num1:' || num1);
    
    dbms_output.put_line('num2:' || num2); --null
   
    num3 := null; --null 상수 
    dbms_output.put_line('num3:' || num3);
    
    dbms_output.put_line('num4:' || num4);
    
    --num5 := 50; --- 초기화 아닌 값 수정으로 판단
    dbms_output.put_line('num5:' || num5);
end;
/

/*

    변수 > 어떤 용도로 사용?
    - 일반적인 값을 저장하는 용도
    - select 결과를 담는 용도(*****)
*/


declare
    vbuseo varchar2(15);
begin
    -- PLS-00428: 해당 SELECT 문에 INTO 절이 필요합니다.
    -- 프로시저내에서 select문을 사용할 수 없다.
    -- 표준 SQL의 select문은 결과셋을 PL/SQL에게 전달할 수 없다.
    
    --select buseo from tblInsa where name = '홍길동'; --기획부
    
    select buseo into vbuseo from tblInsa where name = '홍길동'; --기획부
    dbms_output.put_line(vbuseo);
end;
/

--tblInsa > 성과급 받는 직원
create table tblBonus(
    name varchar2(15)
);

--1. 개발부 + 부장 > select name?
--2. tblBonus > insert

insert into tblBonus (name)
    values ((select name from tblInsa where buseo = '개발부' and jikwi = '부장'));
    
declare
    vname varchar2(15);
begin
    --1.
    select name into vname from tblInsa where buseo = '개발부' and jikwi = '부장';
    dbms_output.put_line(vname);
    
    --2.
    insert into tblBonus (name) values (vname);
end;
/

select * from tblBonus;

--select into 절
-- : 레코드는 1줄
--1. 원자값(단일 컬럼)
--2. 다중값(다중 컬럼)

declare
    vname varchar2(15);
    vbuseo varchar2(15);
    vjikwi varchar2(15);
    vbasicpay number;
begin
    --select 
        --name into vname, buseo into vbuseo, jikwi into vjikwi, basicpay into vbasicpay  
    --from tblInsa where num = 1001;
    
    -- select into 주의점
    --1. 컬럼의 개수와 변수의 개수 일치
    --2. 컬럼의 순서와 변수의 순서 일치
    --3. 컬럼과 변수의 자료형 일치
    select
        name, buseo, jikwi, basicpay into vname, vbuseo, vjikwi, vbasicpay
    from tblInsa where num = 1001;
    
    dbms_output.put_line(vname);
    dbms_output.put_line(vbuseo);
    dbms_output.put_line(vjikwi);
    dbms_output.put_line(vbasicpay);
    
end;
/

/*
    타입 참조
    - 사용하는 테이블의 특정 컬럼의 자료형 + 길이를 알아내서 변수 적용
    - 적용되는 정보
        1. 자료형
        2. 길이
    
    1. %type
        - 컬럼 1개
        
    2. %rowtype
        - 레코드 1개 (컬럼모두)
*/

declare
    --vbuseo 자료형?(길이?)
    --vbuseo varchar2(5)
    vbuseo tblInsa.buseo%type;
begin
    select buseo into vbuseo from tblInsa where name = '홍길동';
    dbms_output.put_line(vbuseo);
end;
/

declare
    vname       tblInsa.name%type;
    vbuseo      tblInsa.buseo%type;
    vjikwi      tblInsa.jikwi%type;
    vbasicpay   tblInsa.basicpay%type;
begin
    select
        name, buseo, jikwi, basicpay into vname, vbuseo, vjikwi, vbasicpay
    from tblInsa where num = 1001;
    
    dbms_output.put_line(vname);
    dbms_output.put_line(vbuseo);
    dbms_output.put_line(vjikwi);
    dbms_output.put_line(vbasicpay);
    
end;
/


drop table tblBonus;

create table tblBonus(
    seq number primary key,
    --name varchar2(20) not null references tblInsa(name)
    num number not null references tblInsa(num),  --직원번호(FK)
    bonus number not null
);

--업무 프로시저
--1. 서울, 부장, 영업부
--2. 보너스 지급 > 급여 * 1.5
declare
    vnum        tblInsa.num%type;
    vbasicpay   tblInsa.basicpay%type;
begin
    --1.
    select 
        num, basicpay into vnum, vbasicpay
    from tblInsa 
        where city = '서울' and jikwi = '부장' and buseo = '영업부';
        
    --2.
    insert into tblBonus(seq, num, bonus)
        values ((select nvl(max(seq), 0) + 1 from tblBonus), vnum, vbasicpay * 1.5);
end;
/
--1023 2500000
--1023 3750000
select 
        *
from tblInsa where city = '서울' and jikwi = '부장' and buseo = '영업부';
select * from tblBonus;

select * from tblMen;   --10명
select * from tblWomen; --10명

-- 무명씨 > 성전환 수술 > tblMen > tblWomen 옮기기
-- 1. '무명씨' > tblMen > select
-- 2. tblWomen > insert //복사
-- 3. tblMen > delete //삭제

declare
    vname           tblMen.name%type;
    vage            tblMen.age%type;
    vheight         tblMen.height%type;
    vweight         tblMen.weight%type;
    vcouple         tblMen.couple%type;
begin
    --1. 
--    select 
--        name, age, height, weight, couple into vname, vage, vheight, vweight, vcouple 
--    from tblMen where name = '무명씨';
  
    select 
        * into vname, vage, vheight, vweight, vcouple
    from tblMen where name = '무명씨';
    
    dbms_output.put_line(vname);
  
    --2.
    insert into tblWomen (name, age, height, weight, couple)
        values (vname, vage, vheight, vweight, vcouple);
        
    --3.
    delete from tblMen where name = vname;
    
end;
/


declare
    vrow tblMen%rowtype; -- 레코드 전체를 복사하는 변수
begin
    --1. 
    select 
        * into vrow 
        from tblMen where name = '하하하';
    
    dbms_output.put_line(vrow.name);
    dbms_output.put_line(vrow.age);
    --2.
    insert into tblWomen (name, age, height, weight, couple)
        values (vrow.name, vrow.age, vrow.height, vrow.weight, vrow.couple);
        
    --3.
    delete from tblMen where name = vrow.name;
    
end;
/

--------------------------------------------------------------------------

/*
    제어문
    1. 조건문
    2. 반복문
    3. 분기문
    
*/

declare
    vnum number := 10;
begin
    
    if vnum > 0 then 
        dbms_output.put_line('양수');
    end if;
end;
/


declare
    vnum number := -10;
begin
    
    if vnum > 0 then 
        dbms_output.put_line('양수');
    else
        dbms_output.put_line('양수 아님');
    end if;
end;
/

    
declare
    vnum number := 0;
begin
    
    if vnum > 0 then 
        dbms_output.put_line('양수');
    elsif vnum < 0 then --else if(자바), elseif, elseif 등
        dbms_output.put_line('음수');
    else
        dbms_output.put_line('0');
    end if;
end;
/


-- tblInsa. 직원 1명 > 남자직원 or 여자직원 > 담당 업무

declare
    vgender char(1);
begin
    select substr(ssn, 8, 1) into vgender from tblInsa where num = 1035;
    
    if vgender = '1' then
        dbms_output.put_line('남자 직원 업무');
    elsif vgender = '2' then
        dbms_output.put_line('여자 직원 업무');
    end if;
    
end;
/

-- 직원 1명 선택(num) > 보너스 지급
-- 차등 지급
-- a. 과장/부장 > basicpay * 1.5
-- b. 사원/대리 > basicpay * 2

--select ...num > insert
select * from tblInsa;

declare
    vnum        tblInsa.num%type;
    vjikwi      tblInsa.jikwi%type;
    vbasicpay   tblInsa.basicpay%type;
    vbonus      tblBonus.bonus%type;
begin
    --1.
    select 
        num, jikwi, basicpay into vnum, vjikwi, vbasicpay
    from tblInsa
        where num = 1045;
    
--    if vjikwi in ('과장', '부장') then
--    if vjikwi = '과장' or vjikwi = '부장' then    
--        insert into tblBonus(seq, num, bonus)
--                values ((select nvl(max(seq), 0) + 1 from tblBonus), vnum, vbasicpay * 1.5);
----    elsif vjikwi in ('사원', '대리') then
--    elsif vjikwi = '사원' or vjikwi = '대리' the두
--        insert into tblBonus(seq, num, bonus)
--                values ((select nvl(max(seq), 0) + 1 from tblBonus), vnum, vbasicpay * 2);
--    end if;
    if vjikwi = '과장' or vjikwi = '부장' then    
        vbonus := vbasicpay * 1.5;
    elsif vjikwi = '사원' or vjikwi = '대리' then
        vbonus := vbasicpay * 2;        
    end if;
    
    insert into tblBonus(seq, num, bonus)
                values ((select nvl(max(seq), 0) + 1 from tblBonus), vnum, vbonus);
end;
/
select b.bonus, i.num, i.name, i.basicpay, b.bonus / i.basicpay
    from tblBonus b
        inner join tblInsa i
            on i.num = b.num;

select * from tblInsa where num = 1045; --960000 사원
select * from tblBonus;

delete from tblBonus;

/*
    case문
    - ANSI-SQL의 case문과 거의 동일
    - 자바: switch문 , 다중 if문
*/

select 
    case
        when gender = 'm' then '남자'
        when gender = 'f' then '여자'
    end as if, 
    case gender
        when 'm' then '남자'
        when 'f' then '여자'
    end as switch
from tblComedian;

declare
    vgender tblComedian.gender%type;
    vresult char(6);
begin
    select gender into vgender from tblComedian where last = '유' and first = '재석';
    
    if vgender = 'm' then
        vresult := '남자';
    elsif vgender = 'f' then
        vresult := '여자';
    end if;
    
    dbms_output.put_line(vresult);
    
    case
        when vgender = 'm' then vresult := '남자';
        when vgender = 'f' then vresult := '여자';
    end case;
    
    dbms_output.put_line(vresult);

    case vgender
        when 'm' then vresult := 'Male';
        when 'f' then vresult := 'Female';
   end case;
   
   dbms_output.put_line(vresult);
end;
/




/*



    반복문
    
    1. loop
        - 단순 반복
    
    2. for loop
        - loop기반
        - 횟수 반복(자바 for)    
    3. while loop
        - loop기반
        - 조건 반복(자바 while)

*/

begin

    loop
        dbms_output.put_line('구현부'); --반복구간
    end loop;
end;
/

declare
    vnum number := 1; -- 일종의 루프 변수로 사용
begin
    loop
        dbms_output.put_line(vnum);
        vnum := vnum + 1;
        
        exit when vnum > 10;
    end loop;

end;
/

create table tblLoop(
    seq number primary key,         --1,2,3
    data varchar2(100) not null     --항목001, 항목002, 항목003... 항목 100
);

declare
    vnum number := 1;
begin
    loop
        insert into tblLoop (seq,data) 
            values (vnum,'항목' || lpad(vnum, 3, '0'));
        vnum := vnum + 1;
        exit when vnum > 100;
    end loop;
end;
/

select * from tblLoop;


/*
    2. for loop
    
    for(int n : list) {}
    for(int n in list) {}
    foreach (int n : list) {}
    
*/
begin
    --IntStream.range(1,10)
    for i in 1..10 loop
        dbms_output.put_line(i);
    end loop;
end;
/

create table tblGugudan(
    dan number not null,
    num number not null,
    result number not null
);

alter table tblGugudan
    add constraint tblgugudan_pk primary key(dan,num);
    
begin
    for vdan in 2..9 loop
        for vnum in 1..9 loop
            insert into tblGugudan (dan,num, result)
                values (vdan, vnum, vdan * vnum);
        end loop;
    end loop;
end;
/

select * from tblGugudan;

--증감치: 불가능
begin
    for i in reverse 1..10 loop
        dbms_output.put_line(i);
    end loop;
end;
/

--3. while loop
declare
    vnum number := 1;
begin
    while vnum <= 10 loop -- exit when vnum > 10;
        dbms_output.put_line(vnum);
        vnum := vnum + 1;
    end loop;
end;
/

/*
    select > 결과셋 > PL/SQL 변수에 대입
    
    1. select into
        - 결과셋의 레코드가 1개일 때만 사용가능
        
    2. cursor
        - 결과셋의 레코드가 N개일때 사용가능
        - 루프를 같이 사용
        
    declare
        변수 선언;
        커서 선언;  --select 실행 후 결과셋의 참조 객체
    begin
        커서 열기;
            loop;
                데이터 접근(결과셋의 레코드)
                루프 1회전 = 레코드 1개 접근 <- 커서 사용
            end loop;
        커서 닫기;
    end;
    
*/

declare
    --cursor 커서명 is select문;
    cursor vcursor
    is
    select name from tblInsa; --선언O, 실행X
    vname tblInsa.name%type;
begin

    open vcursor; --커서 열기 > select 실행 > 결과셋을 커서가 참조
--    
--    --select name into vname
--    fetch vcursor into vname;
--    dbms_output.put_line(vname);
--    
--    fetch vcursor into vname;
--    dbms_output.put_line(vname);
--    
--    fetch vcursor into vname;
--    dbms_output.put_line(vname);
--    
--    fetch vcursor into vname;
--    dbms_output.put_line(vname);
--    
    --dbms_output.put_line(vcusor%notfound); --커서 상태값
    loop
        fetch vcursor into vname;
        exit when vcursor%notfound;
        
        dbms_output.put_line(vname);
    end loop;
    
    close vcursor;
end;
/


--

--'기획부' > 이름, 직위, 급여 > 출력
declare
    cursor vcursor
    is
    select name, jikwi, basicpay from tblInsa where buseo = '기획부';
    
    vname       tblInsa.name%type;
    vjikwi      tblInsa.jikwi%type;
    vbasicpay   tblInsa.basicpay%type;

begin

    open vcursor;
    loop
        fetch vcursor into vname, vjikwi, vbasicpay;
        exit when vcursor%notfound;
        
        --업무 코드
        dbms_output.put_line(vname || ' ' || vjikwi || ' ' || vbasicpay);
        
    end loop;
    close vcursor;

end;
/

/*
    tblBonus
    - 모든 사원에게 보너스를 지급(60명)
    - 과장/부장 > 1.5배
    - 사원/대리 > 2배
*/

delete from tblBonus;

--1. cursor > 직원 60명 select
--2. cursor + loop > 직원 1명씩 접근
--3. 직위 확인 > 보너스 계산
--4. 보너스 지급

declare
    cursor vcursor
    is
    select num,name,jikwi, basicpay from tblInsa;
    
    vnum            tblInsa.num%type;
    vname           tblInsa.name%type;
    vjikwi          tblInsa.jikwi%type;
    vbasicpay       tblInsa.basicpay%type;
    vbonus          tblBonus.bonus%type;
begin
    
    open vcursor;
    loop
        fetch vcursor into vnum, vname, vjikwi, vbasicpay;
        exit when vcursor%notfound;
    
        if vjikwi = '과장' or vjikwi = '부장' then    
             vbonus := vbasicpay * 1.5;
             dbms_output.put_line(vbonus);
        elsif vjikwi = '사원' or vjikwi = '대리' then
            vbonus := vbasicpay * 2;        
            dbms_output.put_line(vbonus);
        end if;

    
        insert into tblBonus(seq, num, bonus)
            values ((select nvl(max(seq), 0) + 1 from tblBonus), vnum, vbonus);
    end loop;
    close vcursor;

end;
/

select * from tblBonus;

/*
    (ANSI-SQL(7~8) 

    MS-SQL, Oracle  > 대기업, 관공서, 은행, 대학교 > 큰 프로젝트
    - Text SQL (ANSI-SQL)
    - 프로시저 (ANSI-SQL + PL/SQL)
    
    MySQL, MariaDB, PostreSQL > 중소기업, 스타트업,
    - Text SQL(ANSI-SQL)
    - 프로시저 성능 낮음
*/

--커서 > 결과셋 탐색 도구
--1. 커서 + loop      > 기본
--2. 커서 + for loop  > 간편

--60명 전원 직원 정보 출력
declare
    cursor vcursor is select * from tblInsa;
    vrow tblInsa%rowtype;
begin
    --open vcursor;
    for vrow in vcursor loop
        --fetch vcursor into vrow;
        --exit when vcursor%notfound;
        
        dbms_output.put_line(vrow.name || ' ' || vrow.jikwi);
    end loop;
    --close vcursor;

end;
/

declare
    cursor vcursor is select * from tblInsa;
begin
    for vrow in vcursor loop

        dbms_output.put_line(vrow.name || ' ' || vrow.jikwi);
    end loop;
end;
/


-------------------------------------------------------------

-- 예외 처리
-- 구현부(begin~end) 발생하는 예외를 처리하는 블럭 > exception 블럭

declare
    vname tblInsa.name%type;
begin
    --업무 코드
   dbms_output.put_line(111);
   select name into vname from tblInsa where num = 1234;
   dbms_output.put_line(222);
   dbms_output.put_line(vname);
   dbms_output.put_line(333);
   
exception
    --예외 처리 코드
    when others then
        dbms_output.put_line('직원이 존재하지 않습니다.');
    
end;
/   

-- 예외 발생 > 기록(log)
create table tblLog(
    seq number primary key,
    code varchar2(7) not null,
    message varchar2(1000) not null,
    regdate date default sysdate not null
);

create sequence seqLog;



declare
    vcnt number;
    vname tblInsa.name%type;
begin
    select count(*) into vcnt from tblCountry where name = '대한민국';
    dbms_output.put_line(100 / vcnt); --1. ZERO_DIVIDE
    
    select name into vname from tblInsa where num = 1000; --2. NO_DATA_FOUND
    dbms_output.put_line(vname); -- select name, jikwi, basicpay from tblInsa;

    
exception

    when ZERO_DIVIDE then
        dbms_output.put_line('0으로 나누기');
        insert into tblLog values (seqLog.nextVal, 'A001', '0으로 나누기', default);

    when NO_DATA_FOUND then
        dbms_output.put_line('직원 없음');
        insert into tblLog values (seqLog.nextVal, 'B001', '직원없음', default);
        
    when others then
        dbms_output.put_line('나머지 예외');
        insert into tblLog values (seqLog.nextVal, 'C001', '나머지 예외', default);
end;
/
select * from tblLog;

-----------------------------------------------------------------------------------------익명 프로시저


-----------------------------------------------------------------------------------------실명 프로시저

/*

    프로시저
    1. 익명 프로시저
        - 1회용
        - 개발중 사용
        
        
    2. 실명 프로시저
        - 저장 > 재사용
        - 개발중 사용
        - 운영중 사용
        
    실명 프로시저
    - 저장 프로시저(stored procedure)
    
    1. 저장 프로시저(stored procedure)
        - 매개변수 & 반환값 > 선택
    
    2. 저장 함수(stored function)
        - 매개변수 & 반환값 > 필수
        
        
    익명 프로시저 선언   
    
    [declare 
        변수 선언;
        커서 선언;]
    begin
        구현부;
    [exception
        예외처리부;]
    end;
    
    실명 프로시저 선언
    
    create [or replace] procedure 프로시저명
    is(as)
    [   변수 선언;
        커서 선언;]
    begin
        구현부;
    [exception
        예외처리부;]
    end;
*/
set serverouput on;

--즉시 실행
declare
    vnum number;
begin
    vnum := 10;
    dbms_output.put_line(vnum);
end;
/

create or replace procedure procTest
is
    vnum number;
begin
    vnum := 10;
    dbms_output.put_line(vnum);
end;
/

-- 프로시저 호출
begin
    procTest; --PL/SQL 구문
end;
/

--ANSI-SQL 영역에서 프로시저 호출
execute procTest;
exec procTest;
call procTest();

select * from tblInsa;

/*
    1. Test SQL, 익명 프로시저
        a. 접속 
        b. SQL 작성(SQL Developer)
        c. Ctrl + Enter > 실행
            - SQL Developer > (SQL 전송) > oracle database server
        d. oracle > 전송된 SQL을 수신
        e. 구문 분석 & 해석 > 파싱(parsing)
        f. 번역(인터프리터) > 기계어
        g. oracle > SQL 실행
        h. 결과셋(오라클 메모리)
        i. 클라이언트(SQL developer)에게 결과셋을 반환
        j. SQL developer가 결과셋을 수신
        k. 결과셋 출력
        
        
    2. 저장 프로시저
        a. 접속 
        b. SQL 작성(SQL Developer) > create
        c. Ctrl + Enter > 실행
            - SQL Developer > (SQL 전송) > oracle database server
        d. oracle > 전송된 SQL을 수신
        e. 구문 분석 & 해석 > 파싱(parsing)
        f. 번역(인터프리터) > 기계어
        g. oracle > SQL 실행
        h. 저장 프로시저가 오라클 서버 생성(저장) - 영구적(HDD)
        i. 저장 완료 메세지를 클라이언트에게 전달
        
        j. SQL 작성(SQL deveploper) > 호출 구문
        k. Ctrl + Enter > 실행
        l. oracle > 전송된 SQL을 수신
        m. 구문 분석 & 해석 > 파싱(parsing)
        n. 번역(인터프리터) > 기계어
        o. oracle > SQL 실행
        p. 저장된 프로시저가 호출
        r. 결과를 클라이언트에게 반환
        
*/

-- 1. 매개변수가 있는 프로시저
create or replace procedure procTest(pnum number) --매개변수
is
    vnum number; --일반변수
begin
    vnum := pnum * 2;
    dbms_output.put_line(vnum);
end procTest;
/

begin
    procTest(100);
    procTest(200);
    procTest(300);
end;
/



create or replace procedure procTest (
    pwidth number, 
    pheight number
)
is
    varea number;
begin
    varea := pwidth * pheight;
    dbms_output.put_line(varea);
end procTest;
/

begin
    procTest(100, 200);
end;
/


-- 매개변수 > 길이 표현(X), not null 표현(X), default 사용(O)
create or replace procedure procTest (
    pname varchar2,
    pwidth number, 
    pheight number default 10
)
is
    varea number;
begin
    varea := pwidth * pheight;
    dbms_output.put_line(pname || ':' || varea);
end procTest;
/

begin
    procTest('내방', 100, 200);
    procTest('강의실', 150); --매개변수 생략 > default 동작
end;
/


/*
    
    매개변수 모드(***)
    - 매개변수가 값을 전달하는 방식
    - Call by value > 값을 넘기는 동작
    - Call by reference > 주소를 넘기는 동작
    
    1. in > 기본
    2. out
    3. in out > X
        
*/
create or replace procedure procTest (
    pnum1 number,           -- in parameter
    pnum2 in number,
    pnum3 out number,       -- out paramter
    pnum4 out number,
    pnum5 out number,
    pnum6 out number
)
is
begin
    pnum3 := pnum1 + pnum2;
    pnum4 := pnum1 - pnum2;
    pnum5 := pnum1 * pnum2;
    pnum6 := pnum1 / pnum2;
end procTest;
/

declare
    vtemp number;
    vtemp2 number;
    vtemp3 number; 
    vtemp4 number;
begin
    procTest(10, 20, vtemp, vtemp2, vtemp3, vtemp4);
    dbms_output.put_line(vtemp);
    dbms_output.put_line(vtemp2);
    dbms_output.put_line(vtemp3);
    dbms_output.put_line(vtemp4);
end;
/

/*
    
    procTest1
    - 부서 전달 > in
    - 해당 부서의 직원 중 급여를 가장 많이 받는 사람의 번호를 반환 > out
    
    - procTest1 호출 + 번호 출력
    
*/
create or replace procedure procTest1 (
    pbuseo varchar2,
    pnum out number
)
is
begin
    
    select num into pnum from tblInsa
        where buseo = pbuseo
        and basicpay = (select max(basicpay) from tblInsa where buseo = pbuseo);
    
end procTest1;
/

declare
    vnum number;
begin
    procTest1('총무부', vnum);
    dbms_output.put_line(vnum); --1046
end;
/


/*
    
    procTest2
    - 직원 번호 전달 > in
    - 어느 지역(city)? 어떤 직위?, 급여?
    - 같은 지역에 사는 직원수? 같은 직위의 직원수? 
        해당 직원 급여보다 더 많이 받는 직원수? 각각 몇명? > out x 3개
    
    - procTest2 호출 + 인원수 3개 출력
    
*/
create or replace procedure procTest2 (
    pnum in number,     --직원번호
    pcnt1 out number,
    pcnt2 out number,
    pcnt3 out number
)
is
begin
    select count(*) into pcnt1 from tblInsa
        where city = (select city from tblInsa where num = pnum);
    
    select count(*) into pcnt2 from tblInsa
        where jikwi = (select jikwi from tblInsa where num = pnum);
    
    select count(*) into pcnt3 from tblInsa
        where basicpay > (select basicpay from tblInsa where num = pnum);
end procTest2;
/

declare
    vcnt1 number;
    vcnt2 number;
    vcnt3 number;
begin
    procTest2(1001, vcnt1, vcnt2, vcnt3);
    dbms_output.put_line(vcnt1);
    dbms_output.put_line(vcnt2);
    dbms_output.put_line(vcnt3);
end;
/

-- 직원 퇴사 프로시저. procDeleteStaff
-- 1. 퇴사 직원 > 담당 프로젝트 유무 확인?
-- 2. 담당 프로젝트 존재 > 위임
-- 3. 퇴사 직원 삭제
create or replace procedure procDeleteStaff (
    pnum in number,         --퇴사할 직원번호
    pstaff in number,       --위임받을 직원번호
    presult out number      --피드백 > 성공(1) or 실패(0)
)
is
    vcnt number; --퇴사 직원의 담당 프로젝트 개수
begin
    --1. 퇴사 직원 > 담당 프로젝트 유무 확인?
    select count(*) into vcnt from tblProject where staff_seq = pnum;
    
    -- 2. 담당 프로젝트 존재 > 위임
    if vcnt > 0 then
        -- 3. 위임
        update tblProject set staff_seq = pstaff where staff_seq = pnum;
    else
        -- 3. 아무것도 안함
        null; --개발자의 의도 표현
    end if;
    
    -- 4. 퇴사 직원 삭제
    delete from tblStaff where seq = pnum;
    
    -- 5. 성공
    presult := 1;

exception
    
    -- 5. 실패
    when others then
        presult := 0;
    
end procDeleteStaff;
/


select * from tblStaff; --3 > 4
select * from tblProject;

declare
    vresult number;
begin
    procDeleteStaff(3, 4, vresult);
    
    if vresult = 1 then
        dbms_output.put_line('퇴사 성공');
    else
        dbms_output.put_line('퇴사 실패');
    end if;
end;
/




-- 프로젝트를 가장 적게 하고 있는 직원에게 위임
create or replace procedure procDeleteStaff (
    pnum in number,         --퇴사할 직원번호
    presult out number      --피드백 > 성공(1) or 실패(0)
)
is
    vcnt number; --퇴사 직원의 담당 프로젝트 개수
    vnum number; --가장 적은 프로젝트 개수의 직원 번호
begin
    --1. 퇴사 직원 > 담당 프로젝트 유무 확인?
    select count(*) into vcnt from tblProject where staff_seq = pnum;
    
    -- 2. 담당 프로젝트 존재 > 위임
    if vcnt > 0 then
    
        -- 2.5 프로젝트를 가장 적게 맡고 있는 직원?
        select seq into vnum from
            (select 
                s.seq, count(p.seq) as cnt 
            from tblStaff s
                left outer join tblProject p
                    on s.seq = p.staff_seq
                        group by s.seq
                            order by cnt asc)
                                where rownum = 1;
    
        -- 3. 위임
        update tblProject set staff_seq = vnum where staff_seq = pnum;
    else
        -- 3. 아무것도 안함
        null; --개발자의 의도 표현
    end if;
    
    -- 4. 퇴사 직원 삭제
    delete from tblStaff where seq = pnum;
    
    -- 5. 성공
    presult := 1;

exception
    
    -- 5. 실패
    when others then
        presult := 0;
    
end procDeleteStaff;
/


declare
    vresult number;
begin
    procDeleteStaff(1, vresult);
    
    if vresult = 1 then
        dbms_output.put_line('퇴사 성공');
    else
        dbms_output.put_line('퇴사 실패');
    end if;
end;
/



-- SQL Client Tools
-- 1. Toad
-- 2. SQLGate
-- 3. Orange
-- 4. SQL Developer
-- 5. DBeaver
-- 6. Visual Studio Code, Cursor AI, Windsurf > 

/*

    프로젝트 환경
    - 4~5명 > 쇼핑몰
    
    1. 각자 자신의 컴퓨터 > 자신의 오라클 사용
        
            
    2. 오라클 서버 1대(강의실) > 모든 팀원이 접속해서 사용
        a. 오라클 서버가 설치된 PC
            - 방화벽 > 포트 오픈
    
    ---------------------------------------------
    
    3. 오라클 서버 1대(집) + 공유기(포트 포워딩) > 모든 팀원이 접속해서 사용

*/


/*
    저장 프로시저
    1. 저장 프로시저
    2. 저장 함수 (***)
 
    저장함수
    - 저장 프로시저와 동일
    - 반환값이 반드시 필수 !!
    - PL/SQL에서 사용이 가능하지만, 주로 ANSI-SQL에서 사용한다.
*/

--num1 + num2 > 합 반환

--프로시저
create or replace procedure procSum(
    pnum1 in number,
    pnum2 in number,
    presult out number
)
is
begin
    presult := pnum1 + pnum2;
end;
/

--함수
-- public int sum(int n1, int n2)

create or replace function fnSum(
    pnum1 in number,
    pnum2 in number
) return number
is 
begin
    return pnum1 + pnum2;
end fnSum;
/


set serveroutput on;

declare
    vresult number;
begin
    procSum(10,20, vresult);
    dbms_output.put_line(vresult);
    
    vresult := fnSum(30,40); --PL/SQL에선 잘 사용 안한다.
    dbms_output.put_line(vresult);

end;
/


select
    name,ssn,buseo,jikwi, fnGender(ssn) as gender
    --procSum(basicpay,sudang) as salary
    fnSum(basicpay,sudang) as salary
--    case 
--        when substr(ssn,8,1) = '1' then '남자'
--        when substr(ssn,8,1) = '2' then '여자'
--    end as gender
from tblInsa;

create or replace function fnGender(
    pssn varchar2
) return varchar2
is
begin
    return case
            when substr(pssn,8,1) = '1' then '남자'
            when substr(pssn,8,1) = '2' then '여자'
            end;
end fnGender;
/

begin
    dbms_output.put_line(fnGender('951212-1012345'));
end;
/


--프로시저: 연속된 흐름을 가지는 명령어의 집합 = 모듈(단위 행동)
--함수: ANSI-SQL에서 반복되는 행동

/*
    트리거 , trigger
    - 프로시저와 같이 코드의 집합
    - 호출
        - 개발자X
        - 시스템O
    - 미리 특정 사건 지정한다. > 오라클 감시 > 사건 발생 > 미리 준비한 코드 호출
    
    - 특정 테이블 선택 > 테이블을 오라클 감시
        > 테이블에서 사건 발생(insert/update/delete) > 미리 준비한 코드 실행
    트리거 구문
    
    create or replace trigger 트리거명
        before|after
        insert|update|delete
        on 테이블명
        [for each row]
    declare
        선언부;
    begin
        구현부;
    exception
        예외처리부;
    end;
*/
--트리거는 생성과 동시에 자동으로 실행된다.

-- tblInsa > 직원삭제
-- 화요일 > 퇴사 불가능
create or replace trigger trgInsa
    before      --3. 발생하기 직전에
    delete      --2. 레코드 삭제가
    on tblInsa  --1. tblInsa 테이블에서
begin
    dbms_output.put_line(to_char(sysdate, 'hh24:mi:ss') || '트리거가 실행되었습니다.');
    
    --화요일에는 퇴사 불가능
    if to_char(sysdate,'dy') = '화' then
        dbms_output.put_line('화요일에는 퇴사가 불가능합니다.');
        
        --강제로 에러 발생
        --throw new Exception() //예외 던지기
        
        -- -20000 ~ -29999 
        raise_application_error(-20001, '회요일에 퇴사 불가능');
    end if;
    
end trgInsa;
/

rollback;
delete from tblBonus;
delete from tblInsa where num = 1058;

select * from tblInsa;

--트리거 상태
select * from user_triggers where table_name = 'TBLINSA';

--트리거 동작
alter trigger trgInsa enable;

--트리거 중지
alter trigger trgInsa disable;



drop trigger trgInsa;

--로그 트리거
--tblDiary > 감시 > 사건 > 로그

select * from tblDiary;

create table tblLogDiary (
    seq number primary key,                 --PK
    message varchar2(500) not null,         --메세지
    regdate date default sysdate not null   -- 시각
);
create sequence seqLogDiary;

create or replace trigger trgDiary
    after
    insert or update or delete
    on tblDiary
declare
    vmessage tblLogDiary.message%type;
begin
    --dbms_output.put_line('trgDiary 호출됨');
    
    if inserting then
        --dbms_output.put_line('trgDiary 호출됨 - 삽입');
        vmessage := '새로운 항목이 추가되었습니다.';
    elsif updating then
        --dbms_output.put_line('trgDiary 호출됨 - 수정');
        vmessage := '기존 항목이 수정되었습니다.';
    elsif deleting then
        --dbms_output.put_line('trgDiary 호출됨 - 삭제');
        vmessage := '기존 항목이 삭제되었습니다.';

    end if;
    
    insert into tblLogDiary values (seqLogDiary.nextVal, vmessage, default);
end trgDiary;
/

insert into tblDiary values(11, '너무 더워요', '폭염', sysdate);

update tblDiary set subject = '너무 너무더워요' where seq = 11;

delete from tblDiary where seq = 11;

select * from tblLogDiary;

drop trigger trgDiary;


/*
    for each row
    
    1. 생략
        - 문장(Query) 단위 트리거
        - Table Level Trigger
        - 테이블에서 발생한 사건 그 자체가 중요한 경우
        
    2. 명시
        - 행(Record) 단위 트리거
        - 누구에게 어떤 사건이 발생했는지 구체적으로 사건의 정항이 필요한 경우
        

*/
rollback;
select * from tblMen;

create or replace trigger trgMen
    before
    --insert
    --update
    delete
    on tblMen
    for each row
declare
begin
    dbms_output.put_line('레코드가 수정되었습니다.');
    dbms_output.put_line('수정 전 나이' || :old.age); --old.name은 for each row일때만 가능
    dbms_output.put_line('수정 후 나이' || :new.age); 
    dbms_output.put_line('전여친' || :old.couple);
    dbms_output.put_line('현여친' || :new.couple);
end trgMen;
/

delete from tblMen where name = '조세호';
delete from tblMen where height >= 180;
delete from tblMen;

update tblMen set age = age + 1 where name = '홍길동';
update tblMen set couple = '김숙' where name = '홍길동';  

insert into tblMen values ('테스트', 25, 175, 70, null);
delete from tblMen where name = '테스트';

-- 퇴사 > 프로젝트 위임
select * from tblStaff;
select * from tblProject;

delete from tblStaff where seq = 2;

--1. tblStaff에서 delete가 발생하기 전
--2. 담당 프로젝트 존재 확인 > 위임
create or replace trigger trgStaff
    before          --3. 직전
    delete          --2. 퇴사
    on tblStaff     --1. 직원 테이블에서
    for each row   --4. 해당 직원의 정보
begin
    --5. 위임
    update tblProject set
        staff_seq = 3
            where staff_seq = :old.seq; --퇴사하는 직원번호
end trgStaff;
/

-- 회원 테이블, 게시판 테이블
-- 포인트 정책
-- 1. 글작성 > 포인트 +100
-- 2. 글삭제 > 포인트 -50 

drop table tblUser;

create table tblUser(
    id varchar2(30) not null,
    point number not null
);
alter table tblUser
    add constraint tbluser_pk primary key(id);
    
create table tblBoard(
    seq number not null,
    subject varchar2(2000) not null,
    id varchar2(30) not null
);

alter table tblBoard add constraint tblboard_pk primary key(seq);
alter table tblBoard 
    add constraint tblboard_fk foreign key(id) references tblUser(id);
    
create sequence seqBoard;

insert into tblUser values ('hong',1000);

--case 1. 직접 제어
--1. 글을 쓴다. (삭제한다)
--2. 포인트를 누적한다. (차감한다)

--장점 : 단순하다.
--단점 : 실수 > 일부 업무 누락;;

--1.1 글쓰기
insert into tblBoard values (seqBoard.nextVal, '게시판입니다.', 'hong');

--1.2 포인트 누적
update tblUser set point = point + 100 where id ='hong';

--1.3 글삭제
delete from tblBoard where seq = 1;

--1.4 포인트 차감
update tblUser set point = point - 50 where id = 'hong';


--case 2. 프로시저
create or replace procedure procAddBoard (
    pid varchar2,
    psubject varchar2
)
is 
begin
    insert into tblBoard values (seqBoard.nextVal, psubject, pid);
    update tblUser set point = point + 100 where id = pid;
end procAddBoard;
/

create or replace procedure procDeleteBoard (
    pseq number
)
is 
    vid tblUser.id%type;
begin
    select id into vid from tblBoard where seq = pseq;
    delete from tblBoard where seq = pseq;
    update tblUser set point = point - 50 where id = vid;
end procDeleteBoard;
/

begin
    --procAddBoard('hong', '안녕하세요.');
    procDeleteBoard(2);
end;
/


--case 3. 트리거
create or replace trigger trgBoad
    after
    insert or delete
    on tblBoard
    for each row
begin
    if inserting then
        update tblUser set point = point + 100 where id = :new.id;
    elsif deleting then
        update tblUser set point = point - 50 where id = :old.id;    
    end if;
end trgBoard;
/

insert into tblBoard values (seqBoard.nextVal, '게시판입니다.', 'hong');
delete from tblBoard where seq = 21;

select * from tblBoard;
select * from tblUser;


-- 익명 프로시저
-- 저장 프로시저
-- 함수
-- 트리거

---------------------------------------------------------PL/SQL

-- 프로시저 + out
--1. 단일 레코드 + 단일 컬럼
--2. 단일 레코드 + 다중 컬럼
--3. 다중 레코드 + 다중 컬럼 > 커서 반환

create or replace procedure procTest(
    pcnt out number,
    prow out tblInsa%rowtype,
    pcursor out sys_refcursor
)
is
begin
    --1. 1행 1열
    select count(*) into pcnt from tblInsa;
    
    --2. 1행 N열
    select * into prow from tblInsa where num = 1001;
    
    --3. N행 N열
    open pcursor -- 열린 커서
    for
    select * from tblInsa where city = '서울';
    
end procTest;
/



declare
    pcnt number;
    prow tblInsa%rowtype;
    pcursor sys_refcursor;
begin
    --procTest(pcnt);
    --dbms_output.put_line(pcnt);
    
    procTest(pcnt,prow, pcursor);
--    procTest(pcnt, prow);
--    dbms_output.put_line(pcnt);
--    dbms_output.put_line(prow.name);
--    dbms_output.put_line(prow.buseo);
--    dbms_output.put_line(prow.jikwi);
    
    loop
        fetch pcursor into prow;
        exit when pcursor%notfound;
        
        dbms_output.put_line(prow.name || ',' || prow.buseo);
    end loop;

end;
/

---------------------------------------------------------PL/SQL