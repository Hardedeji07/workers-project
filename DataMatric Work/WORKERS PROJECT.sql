SELECT * FROM workers_data



-- What is the average age of the educational status?
SELECT education, AVG(AGE) AS Average_age FROM [workers_data]
group by education
order by Average_age DESC

-- Group each of the races by count.
SELECT race, count(race) as Total_no FROM workers_data
group by race
order by Total_no desc

-- Is it true that the Black race has the highest capital loss? If not, find out who does.
SELECT race, sum(capital_loss) as sum_as_capital_loss FROM workers_data
group by race
ORDER BY sum_as_capital_loss DESC

-- NeoColonialism is known if Blacks work fewer hours than Whites. Show if there is neocolonialism.
SELECT  race, AVG(hours_per_week ) as Total_working_hours FROM workers_data
group by race
ORDER by Total_working_hours DESC


-- Show what gender works the most hours amongst the Black race.
SELECT  gender, AVG(hours_per_week ) as Total_working_hours FROM workers_data
WHERE race = 'Black'
group by gender
ORDER by Total_working_hours DESC