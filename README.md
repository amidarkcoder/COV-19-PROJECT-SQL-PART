COVID-19 Data Analysis with SQL
This repository contains a SQL script for performing a data analysis of COVID-19 using datasets from "Our World in Data". The analysis covers various aspects of the pandemic, including total cases, deaths, vaccination rates, and other key metrics.

Datasets
The analysis uses two tables, presumably imported from the "Our World in Data" platform:

TABLE 1: Contains data on COVID-19 cases, deaths, and population.

TABLE 2: Contains data on COVID-19 vaccination rates.

Analysis Sections
The SQL script is broken down into several sections, each focusing on a different aspect of the data:

Data Overview: Basic queries to view the contents of both CovidDeath and CovidVaccination tables.

Case and Death Analysis:

Calculates the death percentage (total_deaths / total_cases) for a specific location (India).

Compares total cases against the population to find the infection percentage.

Infection and Death Rates:

Identifies countries with the highest infection rates relative to their population.

Shows countries and continents with the highest total death counts.

Global Trends:

Calculates global total new cases and new deaths by date.

Population vs. Vaccination:

Joins the CovidDeath and CovidVaccination tables.

Uses a Common Table Expression (CTE) to calculate the rolling number of people vaccinated and the vaccination percentage.

Creates a temporary table (#percentpopulationvaccinated) to store and view vaccination data.

Creates a view (percentageofpeople) for easier access to the vaccination data.

Advanced Queries:

Finds the highest number of new cases for each continent.

Analyzes the relationship between vaccination rates and death counts.

Identifies locations with the highest average stringency index.

Usage
This script is designed to be run in a SQL environment that has access to the specified datasets. You can execute the queries sequentially to perform the data analysis.

Note: The script contains some commented-out lines and requires a specific table structure (TABLE 1 and TABLE 2). It also performs calculations on specific locations (e.g., India). You may need to modify the queries to suit your specific analytical needs.
