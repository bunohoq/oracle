-- ### group by ###################################


-- 1. tblZoo. 종류(family)별 평균 다리의 갯수를 가져오시오.
select 
    round(avg(leg)) as "평균 다리",
    family as 종류
from tblZoo
    group by family;


-- 2. traffic_accident. 각 교통 수단 별(지하철, 철도, 항공기, 선박, 자동차) 발생한 총 교통 사고 발생 수, 총 사망자 수, 사건 당 평균 사망자 수를 가져오시오.
select * from traffic_accident;

select 
    trans_type as "교통수단",
    sum(total_acct_num) as "총 교통사고 발생 수",
    sum(death_person_num) as "총 사망자수",
    round(avg(death_person_num)) as "평균 사망자 수"
from traffic_accident
    group by trans_type;
    

    
-- 3. tblZoo. 체온이 변온인 종류 중 아가미 호흡과 폐 호흡을 하는 종들의 갯수를 가져오시오.
select * from tblZoo;
select
    breath,
    count(*)
from tblZoo
    where thermo in 'variable'
        group by breath;

        
        
-- 4. tblZoo. 사이즈와 종류별로 그룹을 나누고 각 그룹의 갯수를 가져오시오.
select
    sizeof as 사이즈,
    family as 종류,
    count(*) as 갯수
from tblZoo
    group by sizeof, family
        order by sizeof, family desc;


-- 5. tblAddressBook. 관리자의 실수로 몇몇 사람들의 이메일 주소가 중복되었다. 중복된 이메일 주소만 가져오시오.
select * from tblAddressBook;

select 
   email as 중복된이메일,
   count(*) 
from tblAddressBook
    group by email
        having count(*) = 2; 

-- 6. tblAddressBook. 성씨별 인원수가 100명 이상 되는 성씨들을 가져오시오.
select
    substr(name, 1, 1) as 성씨,
    count(*)
from tblAddressBook
    group by substr(name,1, 1)
        having count(*) >= 100;

-- 7. tblAddressBook. '건물주'와 '건물주자제분'들의 거주지가 서울과 지방의 비율이 어떻게 되느냐?
select
    job in
from tblAddressBook