/*
Project: Global Energy & Emissions Analysis
Database: ENERGYDB2

Objective:
Analyze global energy production, consumption, GDP, population,
and emissions to identify trends and answer business questions.
*/


/*====================================================
SECTION 1 : DATABASE SETUP
====================================================*/

CREATE DATABASE ENERGYDB2;
USE ENERGYDB2;
-- 1. country table
CREATE TABLE country (
    CID VARCHAR(10) PRIMARY KEY,
    Country VARCHAR(100) UNIQUE
);

-- 2. emission_3 table
CREATE TABLE emission_3 (
    country VARCHAR(100),
    energy_type VARCHAR(50),
    year INT,
    emission INT,
    per_capita_emission DOUBLE,
    FOREIGN KEY (country) REFERENCES country(Country)
);



-- 3. population table
CREATE TABLE population (
    countries VARCHAR(100),
    year INT,
    Value DOUBLE,
    FOREIGN KEY (countries) REFERENCES country(Country)
);



-- 4. production table
CREATE TABLE production (
    country VARCHAR(100),
    energy VARCHAR(50),
    year INT,
    production INT,
    FOREIGN KEY (country) REFERENCES country(Country)
);


-- 5. gdp_3 table
CREATE TABLE gdp_3 (
    Country VARCHAR(100),
    year INT,
    Value DOUBLE,
    FOREIGN KEY (Country) REFERENCES country(Country)
);


-- 6. consumption table
CREATE TABLE consumption (
    country VARCHAR(100),
    energy VARCHAR(50),
    year INT,
    consumption INT,
    FOREIGN KEY (country) REFERENCES country(Country)
);


/*====================================================
SECTION 2 : DATA CLEANING
====================================================*/

  alter table population rename column countries to country;
  
# Observation: Renamed the countries column to country in the population table to maintain consistent column naming across all tables and simplify joins.

/*====================================================
SECTION 3 : EXPLORATORY DATA ANALYSIS
====================================================*/

# Gneral & Comparative Analysis


# Business Question 
 -- 1. What is the total emission per country for the most recent year available? 
 
			select country ,sum(emission) Total_Emission from emission_3
			where year= (select max(year) from emission_3)
			group by country
			order by Total_Emission desc;
# Insight
 -- Emissions are highly concentrated, with China, the United States, and India accounting for the largest share of total global emissions.


# Business Question 
 -- 2. What are the top 5 countries by GDP in the most recent year?
 
			select country , sum(value) GDP from gdp_3
			where year=(select max(year) from gdp_3)
			group by country 
			order by gdp desc
			limit 5;
# Insight
  -- China,United States , India, japan and germany are the top 5 countries in the most recent year


# Business Question 
  -- 3. Compare energy production and consumption by country and year. 
			select p.country,p.year, sum(p.production) total_production, sum(c.consumption) total_consumption ,
			sum(production)-sum(consumption) as diff from production p join consumption c
			on p.country=c.country 
			and p.energy=c.energy
			and p.year=c.year
			group by p.country, p.year
			order by diff desc	;
# Insight
  -- Russia consistently records the largest energy surplus (production exceeding consumption).
  -- while China shows the largest energy deficit, indicating heavy reliance on domestic energy consumption.


# Business Question 
  -- 4. Which energy types contribute most to emissions across all countries?
			select energy_type,sum(emission) Total_Emission from emission_3
			group by energy_type 
			order by Total_Emission desc;
# Insight
  -- CO2 emissions (MMtonnes CO2),Coal and coke (MMtonnes CO2),Petroleum and other liquids (MMtonnes CO2) and Consumed natural gas (MMtonnes CO2) 
   -- these energy type contribute most to emission across all countries.


# Trend Analysis Over Time

# Business Question 
 -- 1. How have global emissions changed year over year?
		with cte1 as ( 
		  select year ,sum(emission) total_emission from emission_3
		   group by year)
		  select *,total_emission - lag(total_emission)
									  over(order by year) as emission_change from cte1;
# Insight 
  -- Global emissions increased consistently year over year from 2020 to 2023, 
  -- indicating a sustained upward trend despite the annual growth rate fluctuating over the period.


# Business Question 
  -- 2. What is the trend in GDP for each country over the given years?
		with cte1 as (select country, year,sum(value) Total_GDP from GDP_3
					  group by country,year
					  order by year)
		select *, Total_gdp-lag(Total_gdp)
							over(
							partition by country
							order by year) as gdp_change,
				  case when Total_gdp> lag(Total_gdp)
							over(
								partition by country
								order by year)  then 'Increasing' 
					   when  Total_gdp<lag(Total_gdp)
							over(
							partition by country
							order by year)  then 'Decreasing'
					   else 'Stable'
					   end as GDP_Trend from cte1;
                       
# Insight:
  -- Most countries exhibit a consistent upward GDP trend over the observed period, reflecting sustained economic growth,
  -- although a few countries experience temporary declines in specific years.


# Business Question 
  -- 3. How has population growth affected total emissions in each country?
		select e.country,e.year,p.value Total_population, sum(e.emission) Total_Emission from emission_3 e join  population p
		ON p.country = e.country
		AND p.year = e.year
		group by e.country,e.year,p.value
		order by total_emission desc;
# Insight:
  -- Year by year Total Population increasing in each country.
  -- When population incresing then emission also incresed.


# Business Question 
  -- 4. Has energy consumption increased or decreased over the years for major economies?
		with cte1 as ( select country, year, sum(consumption) Total_consumption from consumption
						group by country,year),
				
			 cte2 as (select *, lag(total_consumption)
										over(
										partition by country
										order by year) as Previous_Consumption from cte1 ),
										
			cte3 as (select *,Total_Consumption - Previous_Consumption Consumption_change ,
					 case when Previous_Consumption  is null then 'First Year'
						  when total_consumption>Previous_Consumption then 'Incresing'
						  when total_consumption < Previous_Consumption then 'Decresing'
						  else 'stable'
						 end as Consumption_Trend from cte2),
						
			cte4 as (select country  from gdp_3 
							 where year=(select max(year) from gdp_3)
							 order by value desc
							 limit 10)
							 
		select c.country,c.year,c.total_consumption,c.Previous_Consumption,Consumption_change, Consumption_Trend from cte3 c join cte4 c1 
		on c.country=c1.country;
# Insight:
  -- Insight: Major emerging economies such as China and India show a consistent rise in energy consumption,
  -- while several developed economies, including the United States, Germany, France, and the United Kingdom,
  -- exhibit stable or declining consumption trends in recent years.


# Business Question 
  -- 5. What is the average yearly change in emissions per capita for each country?
		with cte as ( select country ,year,sum(per_capita_emission) Total_per_capita_emission from emission_3
					  group by country,year),
			 cte1 as ( select *, Total_per_capita_emission - lag(Total_per_capita_emission) 
																 over( 
																	 partition by country
																	 order by year) as per_capita_emission_change from cte)
			 select country,avg(per_capita_emission_change) avg_per_capita_emission_change from cte1
					group by country
					order by avg_per_capita_emission_change desc;
# Insight:
  -- Insight: Per-capita emissions remained largely stable across most countries over the study period, 
  -- with only a few countries showing minor year-to-year changes.
				



# Ratio & Per Capita Analysis

# Business Question 
  -- 1. What is the emission-to-GDP ratio for each country by year?
		with cte as( select e.country,e.year,sum(e.emission) Total_Emission,max(g.value) as GDP from emission_3 e join gdp_3 g
		on e.country=g.country
		and e.year=g.year
		group by e.country,e.year )

		select *, round(Total_emission/gdp,2) as Emission_to_GDP_Ratio from cte;
# Insight:
  -- Insight: The emission-to-GDP ratio varies significantly across countries and years,
  -- indicating that some economies generate substantially more emissions per unit of economic output, 
  -- while others achieve higher economic productivity with relatively lower emissions.


# Business Question 
  -- 2. What is the energy consumption per capita for each country over the last decade?
		with cte as (select c.country,c.year, max(p.value) Population , sum( c.consumption) Total_Consumption from population p join consumption c
		 on c.country = p.country
		AND c.year = p.year
		group by c.country,c.year)

		select * , (Total_Consumption/nullif(population,0)) Consumption_per_capita from cte
		where year>=( select max(year)-9 from population)
		order by Consumption_per_capita desc;
# Insight:
  -- Energy consumption per capita is significantly higher in high-income, resource-rich countries,
  -- while densely populated developing nations generally exhibit much lower per-capita energy consumption.


# Business Question 
  -- 3. How does energy production per capita vary across countries?
		with cte as (select p.country,p.year,max(p.value) Population ,sum(pr.production) Total_Production  from population p join production pr 
		on  p.country=pr.country
		and p.year=pr.year
		group by p.country,p.year
		order by Total_Production desc)

		select * , Total_Production/nullif(population,0) Energy_Production_per_capta from cte
		order by Energy_Production_per_capta desc;
# Insight:
  -- Insight: Energy production per capita is highest in resource-rich countries such as Qatar, Norway, Kuwait, and the United Arab Emirates,
  -- while densely populated nations like India, Pakistan, and Bangladesh produce significantly less energy per person.


# Business Question 
  -- 4. Which countries have the highest energy consumption relative to GDP?
		with cte as (select g.country,g.year,max(g.value) gdp ,sum(c.consumption) Total_Consumption from gdp_3 g join consumption c
		on g.country=c.country 
		and g.year=c.year
		group by g.country,g.year)

		select *, Total_consumption/nullif(gdp,0) Consumption_to_GDP_Ratio from cte
		order by Consumption_to_GDP_Ratio desc;
# Insight:
  -- Insight: Resource-rich countries such as Trinidad and Tobago, North Korea, Turkmenistan, Qatar,
  -- and Kuwait exhibit the highest energy consumption relative to GDP, indicating a more energy-intensive economy compared to other nations.
 
 
# Business Question 
  -- 5. What is the correlation between GDP growth and energy production growth?
		with cte as (select country,year,value GDP ,value - lag(value)
								over(
									 partition by country
									 order by year) as GDP_Growth
					 from gdp_3),
			 cte1 as (select country , year ,sum(production) Total_Production ,sum(production)-lag(sum(production))
																	  over(
																		   partition by country
																		   order by year) as Production_Growth
					  from production
					  group by country,year),
						
			cte2 as (select g.country,g.year,g.gdp_growth,p.production_growth from cte g join cte1 p 
						 on g.country=p.country
						 and g.year=p.year
						 WHERE g.GDP_Growth IS NOT NULL
						 AND p.Production_Growth IS NOT NULL
						 order by g.country,g.year)
			
			select *,
					 case when gdp_growth>0 and production_growth>0 then 'Positive Relationship'
						  when gdp_growth<=0 and production_growth<=0 then 'Positive Relationship'
						  else 'Negative Relationship'
						  end as Correlation_between_GDP_growth_and_energy_production_growth from cte2
						  order by production_growth desc;
# Insight:
  -- Insight: While several major economies such as China, the United States, India,
  -- and Saudi Arabia exhibit a positive relationship between GDP growth and energy production growth,
  -- many countries show a weaker or negative relationship, indicating that economic growth does not always translate into increased energy production.
							   


# Global Comparisons

# Business Question 
  -- 1. What are the top 10 countries by population and how do their emissions compare?
		with cte as (select country,value as population from population
					  where year=(select max(year) from population)
					  order by population desc limit 10), 
			cte1 as (select country,sum(emission) Total_emission from emission_3
					 where year=(select max(year) from emission_3)
					 group by country) 
		select p.country, p.population,e.Total_emission from cte p join cte1 e on p.country=e.country
        order by Total_emission desc;
# Insight:
  -- Among the world's 10 most populous countries, China and the United States produce disproportionately higher emissions than the others, 
  -- while countries such as Ethiopia, Bangladesh, and Nigeria maintain relatively low emissions despite their large populations.


# Business Question 
  -- 2. Which countries have improved (reduced) their per capita emissions the most over the available years?
		WITH latest_year AS (
			SELECT
				country,
				SUM(per_capita_emission) AS latest_per_capita_emission
			FROM emission_3
			WHERE year = (SELECT MAX(year) FROM emission_3)
			GROUP BY country
		),

		past_year AS (
			SELECT
				country,
				SUM(per_capita_emission) AS past_per_capita_emission
			FROM emission_3
			WHERE year = (SELECT MIN(year) FROM emission_3)
			GROUP BY country
		)

		SELECT
			l.country,
			p.past_per_capita_emission,
			l.latest_per_capita_emission,
			(p.past_per_capita_emission - l.latest_per_capita_emission) AS Improvement
		FROM latest_year l
		JOIN past_year p
		ON l.country = p.country
		ORDER BY Improvement DESC;
# Insight:
  -- Per-capita emissions remained virtually unchanged across the available years for most countries,
  -- with Afghanistan showing the only noticeable reduction, suggesting limited variation in the dataset or a potential data quality issue.


# Business Question 
  -- 3.  What is the global share (%) of emissions by country?
		with cte as (select sum(emission) Global_emission from emission_3),
			 cte1 as (select country , sum(emission) Country_wise_emission from emission_3
					  group by country),
			 cte2 as (select * from cte1 cross join cte )
			 select *, round(Country_wise_emission*100/Global_emission,2) Country_Share_Percentage from cte2
			 order by Country_Share_Percentage desc;
# Insight:
   -- Global emissions are highly concentrated, with China contributing over 32% of total emissions, 
   -- followed by the United States (13.47%) and India (7.09%), while the majority of countries individually account for less than 2% of global emissions.


# Business Question
  -- 4. What is the global average GDP, emission, and population by year?
		select g.year,round(avg(g.value),2) AVG_GDP,
					 round(avg(emission),2) AVG_Emission,
					 round(avg(p.value),2) AVG_Population
					 from gdp_3 g join emission_3 e 
		on g.year=e.year
		and g.country=e.country join population p 
		on g.year=p.year
		and g.country=p.country
		group by year;
# Insight:
  -- AVG GDpP,AVG Emission and AVG Population incresed year by year.


/*====================================================
PROJECT CONCLUSION
====================================================

Key Findings:
- China is the largest contributor to global emissions.
- The United States and India are the next largest emitters.
- Energy production and GDP growth show a positive relationship in several major economies.
- Global emissions are highly concentrated among a small number of countries.
*/