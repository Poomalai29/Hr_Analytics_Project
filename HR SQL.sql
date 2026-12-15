show databases;
use project_hr_analytics;

-- checking table:
show tables;
describe HR;
select * from HR;
select * from HR limit 10;

-- checking the total records:
select count(*) as total_employees from HR;
select count(distinct id) as unique_id from HR;

-- checking missing values:
select 
sum(id is null) as missing_id,
sum(first_name is null)as missing_firstname,
sum(last_name is null)as missing_lastname,
sum(birthdate is null)as mising_birthdate,
sum(age is null)as missing_age,
sum(race is null) as missing_race,
sum(department is null)as missing_department,
sum(jobtitle is null)as missing_jobtitle,
sum(location is null)as missing_location,
sum(hire_date is null) as missing_hiredate,
sum(termdate is null)as missing_termdate,
sum(location_city is null)as missing_city,
sum(location_state is null) as missing_state
from HR;

-- checking duplicates:
select count(id) as duplicate_count from HR group by id having count(*) >1;
select count(*) as total_records,
count(distinct concat_ws('|',id,first_name,last_name,
birthdate,age,race,department,jobtitle,location,hire_date,
termdate,location_city,location_state)) as unique_records from HR;

-- checking blanks:
select * from HR where trim(first_name)='' or trim(last_name)='';
SELECT COUNT(*) AS blank_name_records
FROM HR WHERE TRIM(first_name) = '' OR TRIM(last_name) = '';
select 
sum(trim(id)="") as missing_id,
sum(trim(first_name)="")as blank_firstname,
sum(trim(last_name)="")as blank_lastname,
sum(trim(birthdate)="")as blank_birthdate,
sum(trim(age)="")as blank_age,
sum(trim(race)="") as blank_race,
sum(trim(department)="")as blank_department,
sum(trim(jobtitle)="")as blank_jobtitle,
sum(trim(location)="")as blank_location,
sum(trim(hire_date)="") as blank_hiredate,
sum(trim(termdate)="")as blank_termdate,
sum(trim(location_city)="")as blank_city,
sum(trim(location_state)="") as blank_state
from HR;

-- checing term_date and hire_date:
select count(*)as total_employees,sum(termdate is null)as missing_termmdate,sum(trim(termdate)='') from HR;
describe HR;
select termdate,count(*) as total_count from HR where termdate <> "" 
group by termdate order by termdate desc limit 10;
select count(*) as future_termdate from HR where termdate <> "" and termdate>utc_timestamp();
select id,first_name,last_name,hire_date,termdate from HR where termdate>utc_timestamp() order by termdate asc limit 10;
select year(termdate),count(*) as total from HR where termdate>utc_timestamp()
group by year(termdate) order by year(termdate);
select count(hire_date) as future_hiredate from HR where hire_date>utc_timestamp();
select count(*) from HR where termdate <> '' and termdate < hire_date;
Select id,first_name,last_name,hire_date,termdate
from HR where termdate <> '' and termdate < hire_date
order by termdate LIMIT 10;
select hire_date,str_to_date(hire_date,'%d-%m-%Y') as converted_hiredate,
termdate,str_to_date(replace(termdate,'UTC',''),'%Y-%m-%d %H:%i:%s') as converted_termdate
from HR where termdate<>'' limit 10;
select count(*) as invalid_records from HR where termdate <>''
and str_to_date(replace(termdate,' UTC',''),'%Y-%m-%d %H:%i:%s')<
str_to_date(hire_date,'%d-%m-%Y');
Select count(*) AS invalid_hire_dates from HR
where hire_date is not null
and str_to_date(hire_date, '%d-%m-%Y') is null;
select count(*) as invalid_term_dates from HR
where termdate <> ''
and str_to_date(replace(termdate, ' UTC', ''),'%Y-%m-%d %H:%i:%s') is null;
select count(*) as blank_hiredate from HR where hire_date is null 
or trim(hire_date)='';
select count(*)  as extra_space_records from HR where hire_date <> trim(hire_date);
select count(*) as extra_space_records from HR
where termdate <> trim(termdate) and termdate <> '';
select count(*) as blank_termdate from HR 
where termdate is null or trim(termdate)='';
select count(*) as total_hires,year(str_to_date(hire_date,'%d-%m-%Y')) as hire_year
from HR group by hire_year order by hire_year;
select count(*) as total_count,
sum(hire_date is null or trim(hire_date)='')as missing_hire_date
from HR;
select sum(total_hires) as total_yearly_hires
from (select year(str_to_date(hire_date, '%d-%m-%Y')) as hire_year,
count(*) as total_hires from HR group by hire_year) as yearly_summary;
select case when termdate = '' then 'No termination date'
else 'Termination date available'
end as employment_status,count(*) AS employee_count
from HR group by employment_status;
select count(*) as future_termination_dates
from HR where termdate <> ''
and str_to_date(replace(termdate, ' utc', ''),'%Y-%m-%d %H:%i:%s') > current_timestamp;
select id,first_name,last_name,termdate,
str_to_date(replace(termdate, ' utc', ''),'%Y-%m-%d %H:%i:%s') AS converted_termdate
from HR where termdate <> '' and str_to_date(replace(termdate, ' utc', ''),
'%Y-%m-%d %H:%i:%s') > current_timestamp order by converted_termdate
limit 10;
SELECT
    CASE
        WHEN termdate = '' THEN 'No termination date'
        WHEN STR_TO_DATE(
            REPLACE(termdate, ' UTC', ''),
            '%Y-%m-%d %H:%i:%s'
        ) > CURRENT_TIMESTAMP THEN 'Active - Future termination'
        ELSE 'Terminated'
    END AS employment_status,
    COUNT(*) AS employee_count
FROM HR
GROUP BY employment_status;
SELECT
    YEAR(
        STR_TO_DATE(
            REPLACE(termdate, ' UTC', ''),
            '%Y-%m-%d %H:%i:%s'
        )
    ) AS termination_year,
    COUNT(*) AS employee_count
FROM HR
WHERE termdate <> ''
AND STR_TO_DATE(
    REPLACE(termdate, ' UTC', ''),
    '%Y-%m-%d %H:%i:%s'
) > CURRENT_TIMESTAMP
GROUP BY termination_year
ORDER BY termination_year;
SELECT
    YEAR(
        STR_TO_DATE(
            REPLACE(termdate, ' UTC', ''),
            '%Y-%m-%d %H:%i:%s'
        )
    ) AS termination_year,
    COUNT(*) AS employee_count
FROM HR
WHERE termdate <> ''
AND STR_TO_DATE(
    REPLACE(termdate, ' UTC', ''),
    '%Y-%m-%d %H:%i:%s'
) > CURRENT_TIMESTAMP
GROUP BY termination_year
ORDER BY termination_year;
SELECT
    first_name,
    last_name,
    termdate
FROM HR
WHERE termdate <> ''
AND STR_TO_DATE(
    REPLACE(termdate, ' UTC', ''),
    '%Y-%m-%d %H:%i:%s'
) > CURRENT_TIMESTAMP
ORDER BY STR_TO_DATE(
    REPLACE(termdate, ' UTC', ''),
    '%Y-%m-%d %H:%i:%s'
) DESC
LIMIT 10;
SELECT
    department,
    COUNT(*) AS future_termination_count
FROM HR
WHERE termdate <> ''
AND STR_TO_DATE(
    REPLACE(termdate, ' UTC', ''),
    '%Y-%m-%d %H:%i:%s'
) > CURRENT_TIMESTAMP
GROUP BY department
ORDER BY future_termination_count DESC;
select id,first_name,last_name,birthdate,hire_date from HR 
where str_to_date(birthdate,'%d-%m-%Y')
> str_to_date(hire_date,'%d-%m-%Y');
SELECT
    id,
    first_name,
    last_name,
    hire_date,
    termdate
FROM HR
WHERE TRIM(termdate) <> ''
AND STR_TO_DATE(hire_date, '%d-%m-%Y')
    > STR_TO_DATE(termdate, '%Y-%m-%d %H:%i:%s UTC');

-- checking age:
select min(age),max(age),avg(age) from HR;
select sum(age is null) as null_age, sum(age=0) as zero_age from HR;
select count(*) from HR where age<=0;
select birthdate,age,
timestampdiff(year,str_to_date(birthdate,'%d-%m-%Y'),'2026-12-31') as calculated_age
from HR limit 10;
select count(*),sum(age<>
timestampdiff(year,str_to_date(birthdate,'%d-%m-%Y'),'2026-12-31')) as mismatched_age from HR;
select count(*) as total_employees, age - timestampdiff(year,str_to_date(birthdate,'%d-%m-%Y'),'2026-12-31') as age_diff 
from HR group by age_diff 
order by age_diff;
select avg(age) as original_average,
avg(timestampdiff(year,str_to_date(birthdate,'%d-%m-%Y'),'2026-12-31')) as calculated_avergae from HR;
select count(*) as total_employee,
max(age),
min(age),
round(avg
(age),2) from HR;
select * from HR where age <18;
select * from HR where age > 100;
select * from HR where age < 0;
select min(birthdate) as earliest,
max(birthdate) as oldest,
min(age) as minimum,
max(age) as maximum from HR;
SELECT
    MAX(STR_TO_DATE(hire_date, '%d-%m-%Y')) AS latest_hire_date
FROM HR;
SELECT
    id,
    first_name,
    last_name,
    birthdate,
    age AS recorded_age,
    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(birthdate, '%d-%m-%Y'),
        '2020-12-13'
    ) AS calculated_age
FROM HR
WHERE age <> TIMESTAMPDIFF(
    YEAR,
    STR_TO_DATE(birthdate, '%d-%m-%Y'),
    '2020-12-13'
);
SELECT COUNT(*) AS age_mismatch_count
FROM HR
WHERE age <> TIMESTAMPDIFF(
    YEAR,
    STR_TO_DATE(birthdate, '%d-%m-%Y'),
    '2020-12-13'
);
SELECT
    COUNT(*) AS total_records,
    COUNT(birthdate) AS non_null_birthdates,
    SUM(
        STR_TO_DATE(birthdate, '%d-%m-%Y') IS NULL
    ) AS invalid_birthdates
FROM HR;
SELECT
    id,
    birthdate,
    age AS recorded_age,
    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(birthdate, '%d-%m-%Y'),
        '2020-12-13'
    ) AS calculated_age
FROM HR
WHERE age <> TIMESTAMPDIFF(
    YEAR,
    STR_TO_DATE(birthdate, '%d-%m-%Y'),
    '2020-12-13'
)
LIMIT 10;


-- checking gender:
select distinct gender from HR;
select count(*) as extra_space_records from HR where gender <> trim(gender);
select count(*) as blank_gender from HR where gender is null
or trim(gender) = '';
select count(*),gender from HR group by gender order by gender;

-- checking departments:
select distinct department from HR order by department;
select count(*) as extra_space_records from HR where department <> trim(department);
select count(*) as blank_department from HR where department is null
or trim(department) = '';
select distinct department from HR where department regexp'[0-9]';
select distinct department from HR where department regexp'[A-Za-z0-9]';
select count(*) as emp_count ,department from HR 
group by department order by department;
select sum(department is null) as null_department,
sum(trim(department)='') as blank_department from HR;

-- checking race:
select count(*) as tot_count,race from HR group by race order by tot_count desc;
select count(*) as extra_space_records from HR where race <> trim(race);
select count(*) as blank_race from HR where race is null
or trim(race) = '';

-- checking location:
select distinct location from HR order by location;
select count(*) as extra_space_records from HR where location <> trim(location);
select count(*) as blank_location from HR where location is null
or trim(location) = '';
select count(*) as tot_count,location from HR group by location
order by tot_count; 

-- checking job title:
select distinct jobtitle from HR order by jobtitle;
select jobtitle, count(*) as employee_count from HR
where jobtitle in ('Data Coordiator', 'Relationshiop Manager') group by jobtitle;
select count(*) from HR where jobtitle <> trim(jobtitle);
select count(*) as blank_jobtitle from HR where jobtitle is null
or trim(jobtitle) = '';
select count(*) as total_count,jobtitle from HR 
where jobtitle like '%coordi%' or 
jobtitle like '%relationshiop%'
group by jobtitle;
select 
jobtitle,count(*) AS employee_count
from HR where jobtitle like '%Data Coordin%'
or jobtitle like '%relationship%' group by jobtitle;
select count(*),jobtitle from HR where jobtitle regexp'[0-9]'
group by jobtitle;
select count(*) as totalcount,jobtitle from HR where jobtitle regexp'[^A-Za-z0-9]'
group by jobtitle order by totalcount;
select distinct jobtitle from HR 
where jobtitle regexp'  ';
select * from HR where jobtitle in ('Data Coordiator',
    'Relationshiop Manager');
SELECT
    id,
    first_name,
    last_name,
    jobtitle,
    CASE
        WHEN jobtitle = 'Data Coordiator'
            THEN 'Verify: Data Coordinator'
        WHEN jobtitle = 'Relationshiop Manager'
            THEN 'Verify: Relationship Manager'
        ELSE 'OK'
    END AS data_quality_status
FROM HR
WHERE jobtitle IN (
    'Data Coordiator',
    'Relationshiop Manager'
);

-- checking location_city:
select distinct location_city from HR order by location_city;
select count(*) as extra_space_records from HR where location_city <> trim(location_city);
select count(*) as blank_city_records from HR where location_city is null
or trim(location_city) = '';
select count(distinct location_city) as tot_cities from HR;
select distinct location_city from HR order by location_city;
select location_city,length(location_city) as city_length,
length(trim(location_city)) as trimmed_length
from HR where location_city <> trim(location_city);
select distinct location_city, length(location_city) as city_length,
char_length(location_city) as character_length from HR order by location_city;
select count(*) AS total_records, count(location_city) as non_null_cities,
    count(distinct location_city) as distinct_cities,
    sum(location_city is null) as null_cities
from HR;
select count(*) as tot_count,location_city,
hex(location_city)as city_hex from HR group by location_city,hex(location_city)
order by location_city;

-- checking location_state:
select location_state,count(*) as employee_count
from HR group by location_state order by employee_count desc;
select count(*) as extra_space_records from HR where location_state <> trim(location_state);
select count(*) as blank_state_records from HR where location_state is null
or trim(location_state) = '';

-- checing birthdate:
select birthdate from HR limit 10;
select count(*) from HR where birthdate is not null 
and str_to_date(birthdate,'%d-%m-%Y') is null;
select count(*) as blank_birthdate from HR where
birthdate is null or trim(birthdate)='';
select count(*) as extra_space_records from HR where birthdate <> trim(birthdate);
SELECT
    MIN(STR_TO_DATE(birthdate, '%d-%m-%Y')) AS earliest_birthdate,
    MAX(STR_TO_DATE(birthdate, '%d-%m-%Y')) AS latest_birthdate
FROM HR;
SELECT
    Age AS existing_age,
    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(birthdate, '%d-%m-%Y'),
        CURRENT_DATE()
    ) AS calculated_age,
    COUNT(*) AS employee_count
FROM HR
GROUP BY existing_age, calculated_age
ORDER BY existing_age, calculated_age;
SELECT
    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(birthdate, '%d-%m-%Y'),
        CURRENT_DATE()
    ) - Age AS age_difference,
    COUNT(*) AS employee_count
FROM HR
GROUP BY age_difference
ORDER BY age_difference; 
describe HR;

-- checking first name and last name:
select count(*) from HR where first_name<>trim(first_name)
or last_name<>trim(last_name);
select sum(first_name is null or trim(first_name)='') as blank_firstname,
sum(last_name is null or trim(last_name)='') as blank_lastname from HR;
select first_name from HR where first_name regexp '[0-9]';
select last_name from HR where last_name regexp '[0-9]';
select * from HR where last_name regexp'[0-9]';
select last_name,count(*) as employee_count from HR
where last_name regexp '[0-9]' group by last_name
order by employee_count desc;
select count(*) as employee_count,last_name, jobtitle,department
from HR where last_name regexp '[0-9]'
group by last_name,jobtitle,department
order by last_name;
select first_name from HR where first_name regexp'[^A-Za-z]';
select count(*) as total_employees, first_name from HR
where first_name like '%;%'
group by first_name;
select count(*) as total_count,last_name from HR 
where last_name regexp '[^A-Za-z]' group by last_name order by total_count;
select last_name,count(*) AS employee_count
from HR where last_name regexp '[0-9]'
or last_name LIKE '%;%'
or last_name LIKE '%]%'
or last_name LIKE '%`%'
group by last_name
order by employee_count desc;
select count(*) as total_count,first_name from HR 
where first_name regexp '[0-9]' 
or first_name like '%;%'
or first_name like '%]% '
or first_name like '%`%'
group by first_name 
order by total_count;
select first_name,count(*) AS employee_count
from HR where first_name regexp '[^A-Za-z ]'
group by first_name
order by employee_count desc;
select sum(first_name <> trim(first_name)) as first_name_spaces,
sum(last_name <> trim(last_name)) as last_name_spaces,
sum(department <> trim(department)) as department_spaces,
sum(jobtitle <> trim(jobtitle)) as jobtitle_spaces,
sum(location_city <> trim(location_city)) as city_spaces,
sum(location_state <> trim(location_state)) as state_spaces
from HR;
select count(*) as total_count,first_name from HR where first_name like '%;%'
group by first_name;
select * from HR where first_name='l;urette';
select count(*) as total_count,last_name from HR where 
last_name regexp '[0-9]'or last_name like '%;%'
or last_name like '%]%' or last_name like '%`%'
group by last_name order by total_count desc;
select * from HR where 
last_name regexp '[0-9]' or last_name like '%;%'
or last_name like '%]%' or last_name like '%`%';


-- checking id:
select sum(id is null) as null_id,
sum(trim(id))='' as blank_id from HR;
select count(*) as total_records,
count(distinct id) as distinct_record from HR;
select id,first_name,last_name,location_city,
    location_state from HR where id = '00-1499371';
    
create table HR_cleaned as select * from HR;
CREATE TABLE HR_Cleaned AS
SELECT *
FROM HR;
show grants;
SELECT
    gender,
    COUNT(*) AS employee_count
FROM HR
GROUP BY gender
ORDER BY employee_count DESC;
SELECT
    location_state,
    COUNT(*) AS employee_count
FROM HR
GROUP BY location_state
ORDER BY employee_count DESC;
select count(*) from HR;