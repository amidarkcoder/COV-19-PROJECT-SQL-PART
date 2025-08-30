---HELLO EVERYONE 
---THERE IS A DATA ANALYTICS OF COV-19
---FOR THIS CASE I USED DATA FROM OUR WORLD IN DATA PLATFORM
---THIS IS A SQL DATA ANALYTICS PART OF COV-19

---FOR SHOW BOTH TABLE
select *
from SUSANTA..covidDeath
select *
from SUSANTA..covidVaccination
--- looking at total cases vs total Deaths
select Location, date, total_cases, total_deaths,((total_deaths+1)/(total_cases+1))*100 as Death_percentage
from SUSANTA..covidDeath
where location like '%india%'
order by 1,2
----looking at total cases vs Poulation
select Location, date, total_cases, Population,total_deaths,(total_cases/Population)*100 as Death_percentage
from SUSANTA..covidDeath
where location like '%india%'
order by 1,2
----looking at countries with  highest  Infection rate compared to Ppulation
select Location, date, max(total_cases) as Highestinfectioncount,max((total_cases/Population)*100) as percentofinfection
from SUSANTA..covidDeath
where location like '%india%'
group by Population,Location,date
order by percentofinfection desc
---showing countries with highest Death count per population
select Location,max(total_deaths) as totaldeathcount
from SUSANTA..covidDeath
where continent is not null
group by Location
order by totaldeathcount desc
---let's break things down by continent
select location,max(total_deaths) as totaldeathcount
from SUSANTA..covidDeath
where continent is not null
group by location
order by totaldeathcount desc
--- showing contntents with highest death count per population
select continent,max(total_deaths) as totaldeathcount
from SUSANTA..CovidDeath
where continent is not null
group by continent
order by totaldeathcount desc
---GLOBAL NUMBERS
select date,sum(new_cases)as total_newcases, sum(new_deaths)as total_newdeaths---total_cases,total_deaths,((total_deaths+0)/(total_cases+1))*100 as deathpercentage
from SUSANTA..CovidDeath
where continent is not null
group by date
order by 1,2
---new table
select *
from SUSANTA..CovidVaccination as vac
join SUSANTA..CovidDeath as dea
on dea.date=vac.date and dea.location=vac.location
----looking for Total Population vs Vaccinations
select dea.continent, dea.location,dea.date,dea.population,vac.new_vaccinations,sum(vac.new_vaccinations) over(partition by dea.location order by dea.location,dea.date)
from SUSANTA..CovidDeath as dea
join SUSANTA..CovidVaccination as vac
on dea.date=vac.date and dea.location=vac.location
where dea.continent is not null
order by 1,2,3
---USED CTE
with popvsvas (continent, location,date,population,new_vaccinations,rollingpeoplevaccinated)
as
(
select dea.continent, dea.location,dea.date,dea.population,vac.new_vaccinations,sum(vac.new_vaccinations) 
over(partition by dea.location order by dea.location,dea.date) as rollingpeoplevaccinated
from SUSANTA..CovidDeath as dea
join SUSANTA..CovidVaccination as vac
on dea.date=vac.date and dea.location=vac.location
where dea.continent is not null
)
select *,(rollingpeoplevaccinated/(population+1))*100 as vacpercentage
from popvsvas
----create viwe
drop table if exists #percentpopulationvaccinated
create table #percentpopulationvaccinated
(
Continent nvarchar(255),
location nvarchar(255),
date datetime,
Population numeric,
New_vacc numeric,
rollingpeoplevaccinated numeric
)
insert into #percentpopulationvaccinated
select dea.continent, dea.location,dea.date,dea.population,vac.new_vaccinations,sum(vac.new_vaccinations) 
over(partition by dea.location order by dea.location,dea.date) as rollingpeoplevaccinated
from SUSANTA..CovidDeath as dea
join SUSANTA..CovidVaccination as vac
on dea.date=vac.date and dea.location=vac.location
where dea.continent is not null
---from popvsvas
create view percentageofpeople as
select dea.continent, dea.location,dea.date,dea.population,vac.new_vaccinations,sum(vac.new_vaccinations) 
over(partition by dea.location order by dea.location,dea.date) as rollingpeoplevaccinated
from SUSANTA..CovidDeath as dea
join SUSANTA..CovidVaccination as vac
on dea.date=vac.date and dea.location=vac.location
where dea.continent is not null
---EVERY CONTINENT HIGHEST CASE
WITH NEW_COUNT AS(
SELECT continent, location,new_cases, row_number() over(partition by continent order by new_cases desc) as new_case_count
from SUSANTA..CovidDeath
)
select continent,location, new_cases
from NEW_COUNT
where new_case_count = 1
group by continent,location,new_cases
order by continent,location,new_cases
---Vaccination Rate vs. Case Count
with new_count as(
select continent,location,people_fully_vaccinated_per_hundred,total_deaths,row_number() over(partition by continent order by people_fully_vaccinated_per_hundred, total_deaths desc) as new_case_count
from SUSANTA..CovidDeath
)
select continent,location,people_fully_vaccinated_per_hundred,total_deaths
from new_count
where new_case_count = 1
group by continent,location,total_deaths,people_fully_vaccinated_per_hundred
order by continent,location,total_deaths,people_fully_vaccinated_per_hundred
---Highest Average Stringency Index
with allofthis as(
select continent, location,avg(stringency_index) as avg_str,row_number() over(partition by continent order by location desc) as loc_number
from SUSANTA..CovidDeath
group by continent, location
)
select continent, location,avg_str,loc_number
from allofthis
where loc_number between 1 and 3
group by continent, location,avg_str,loc_number

