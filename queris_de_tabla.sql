create table hrdata
(
	emp_no int8 PRIMARY KEY,
	gender varchar(50) NOT NULL,
	marital_status varchar(50),
	age_band varchar(50),
	age int8,
	department varchar(50),
	education varchar(50),
	education_field varchar(50),
	job_role varchar(50),
	business_travel varchar(50),
	employee_count int8,
	attrition varchar (50),
	attrition_label varchar(50),
	job_satisfaction int8,
	active_employee int8
	
)

select * from hrdata

select sum(employee_count) from hrdata
where education = 'High School'
	
select sum(employee_count) from hrdata
where department = 'Sales'

select sum(employee_count) from hrdata
where department = 'R&D'

select sum(employee_count) from hrdata
where education_field = 'Medical'

select sum(employee_count) as employee_count from hrdata
where education_field = 'Medical'

select count(attrition) from hrdata
where attrition = 'Yes' and education = 'Doctoral Degree'

select count(attrition) from hrdata
where attrition = 'Yes' and department = 'R&D'

select count(attrition) from hrdata
where attrition = 'Yes' and department = 'R&D' and education_field = 'Medical'

select count(attrition) from hrdata
where attrition = 'Yes' and department = 'R&D' and education_field = 'Medical'
and education = 'High School'

select round(((select count(attrition) from hrdata where attrition = 'Yes') / 
	sum(employee_count))*100,2) from hrdata  


select sum(employee_count) -(select count(attrition) from hrdata where attrition = 'Yes')
from hrdata

select sum(employee_count) -(select count(attrition) from hrdata where attrition = 'Yes' 
	and gender = 'Male') from hrdata where gender = 'Male'
	
select sum(employee_count) -(select count(attrition) from hrdata where attrition = 'Yes')
from hrdata where gender = 'Female'

select round(avg(age),0) from hrdata

select round(avg(age),0) as Avg_age from hrdata


--attrition by gender

select gender, count(attrition) from hrdata
where attrition = 'Yes'
group by gender
order by count(attrition) desc

select gender, count(attrition) from hrdata
where attrition = 'Yes' and education = 'High School'
group by gender
order by count(attrition) desc

select department, count(attrition) from hrdata
where attrition = 'Yes'
group by department
order by count(attrition) desc

select department, count(attrition) ,
ROUND((cast (count(attrition) as numeric )
	/ (select count(attrition) from hrdata where attrition = 'Yes'))*100,2) as attri_per
from hrdata
where attrition = 'Yes'
group by department
order by count(attrition) desc


select age, sum(employee_count) from hrdata
group by age
order by age 

select age, sum(employee_count) from hrdata
where department = 'R&D'
group by age
order by age 

select education_field, count(attrition) from hrdata
where attrition = 'Yes'
group by education_field
order by count(attrition) desc

select education_field, count(attrition) from hrdata
where attrition = 'Yes' and department = 'Sales'
group by education_field
order by count(attrition) desc


select age_band, gender, count(attrition) from hrdata
where attrition = 'Yes'
group by age_band, gender
order by age_band, gender

select age_band, gender, count(attrition), 
round ((cast(count(attrition) as numeric )/ 
(select count(attrition) from hrdata where attrition = 'Yes')) *100,2) as pct	
from hrdata
where attrition = 'Yes'
group by age_band, gender
order by age_band, gender

SELECT age_band, gender, sum(employee_count) from hrdata
group by age_band, gender
order by age_band, gender desc


