__Display all records from the matches table__

select* from [dbo].[matches]

__Find the total number of ipl matches__

select count(*)
from [dbo].[matches]

__List all unique IPL seasons__

select distinct(season)
from [dbo].[matches]

__Find the total number of deliveries__

select sum(ball) as deliveries
from [dbo].[deliveries]

__display records from the deliveries table__

select*
from[dbo].[deliveries]

__Display all unique batting_teams__

select distinct(batting_team)
from [dbo].[deliveries]

__find the top 10 venues where matches played__

select top(10) venue
from [dbo].[matches]

__find all matches won by Chennai super kings__

select*
from [dbo].[matches]
where winner='CHENNAI SUPER KINGS'

__display matches played in mumbai__

select*
from [dbo].[matches]
where city = 'MUMBAI'
select toss_winner,winner
from [dbo].[matches]

__find the number of matches played in each season__

select count(id),season
from [dbo].[matches]
group by season

__find the top 10 batmen with the highest total runs__

select top(10) sum(batsman_runs),batter
from [dbo].[deliveries]
group by batter
ORDER BY SUM(batsman_runs) desc

__find the total sixes  hit by each batman__

select top(10) count(batsman_runs) as totalsixes,batter
from [dbo].[deliveries]
where batsman_runs=6
group by batter
order by totalsixes desc

__find the top 10 bowlers who conceded the most wickets__

select top(10) count(is_wicket) as totalwickets,bowler
from [dbo].[deliveries]
group by bowler
order by totalwickets desc

__total runs scored by each team__

select sum(total_runs) as totalruns,batting_team
from [dbo].[deliveries]
group by batting_team
order by totalruns desc

__find the total fours hit by each batman__

select top(10) count(batsman_runs) as totalsixes,batter
from [dbo].[deliveries]
where batsman_runs=4
group by batter
order by totalsixes desc

__JOINS__

__find the total runs scored by each team in every IPL season__

select matches.season,deliveries.batting_team,sum(deliveries.total_runs)
from deliveries,matches
where deliveries.match_id=matches.id
group by matches.season,deliveries.batting_team
order by matches.season,deliveries.batting_team desc

__find the highest scoring match in IPL season__

select top(10) matches.season,matches.team1,matches.team2,sum(deliveries.total_runs) as totalruns
from matches,deliveries
where matches.id=deliveries.match_id
group by matches.season,matches.team1,matches.team2
order by totalruns desc

__find the top 10 batsmen in each IPL season__

select top(10) matches.season,deliveries.batter,sum(batsman_runs) as totalruns
from matches,deliveries
where matches.id=deliveries.match_id
group by matches.season,deliveries.batter
order by totalruns desc











