use world;
select * from city;
select * from country;
-- List all countries and their continents.--

select name,continent from country;
select distinct continent from country;
-- List all cities in Japan. --
select name from city where countrycode = 'JPN';

-- filtering Data.--

-- find all countries with a population greater than 100 millions. --
select Name, population From country Where population >100000000;
-- find all cities with a population between 1 million and 5 million.--
select name, population from city where population between 1000000 and 5000000;

-- SORTING DATA --

-- list the top 10 most populous countries --
select name, population from country order by population desc limit 10;
select name, population from city where countrycode ='CHN' order by population DESC;

-- aggregate function --

select sum(population) as totalpopulation from country where continent ='Asia';
select avg(population) as averagepopulation from city where countrycode ='USA';

-- Group by --

select continent, count(*) as numberofcountries from country group by continent;
select continent, avg(lifeexpectancy) as averageLifeExpectancy from country group by continent;

-- Joins --

select city.name as cityname, country.name as countryname from city 
join country on city. countrycode = country.code;
select country.name as countryname, countrylanguage.language from countrylanguage
join country on countrylanguage.countrycode = country.code;

-- subqueries --

select name, population from country where population = (select max(population)from country);
select name, population from country where population > (select avg(population)from city);

-- using string functions --
 
-- find all countries whose names start with 'A%'--
select name from country where name like 'A%';
select name from city where name like '%YORK%';

-- updating data --

-- increase the population of all cities in japan by 10%. --
update city set population = population * 1.10
where countrycode = 'JPN';
update country set continent = 'Oceania' where name = 'Australia';

-- Deleting data --
SET sql_safe_updates =0;
DELETE FROM city WHERE population <500;
delete from countrylanguage where countrycode in (select countrycode from
(select countrycode from countrylanguage group by countrycode
 having count(language)=1)as temp
);
