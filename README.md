# IPL Data Analysis (SQL Server & Power BI)
## Project Overview
An end-to-end exploratory data analysis (EDA) and interactive business intelligence project analyzing Indian Premier League (IPL) match results, venue trends, team performance, batting/bowling milestones, and toss outcomes using **SQL Server (SSMS)** and **Power BI**.
---
## Dashboard Preview
### Page 1: Tournament KPIs, Team Wins & Top Run-Scorers
![IPL Dashboard Page 1](images/dashboard_overview_page1.png)
### Page 2: Season Run Trends, Boundary Leaders, Wickets & Toss Analysis
![IPL Dashboard Page 2](images/dashboard_player_toss_page2.png)
---
## Key Insights & Findings
* **Overall Tournament Scale:** Analyzed **1,095 matches**, **29,850 fours**, **13,051 sixes**, and **12,950 wickets** across IPL seasons up to 2024, with total runs per season reaching a peak of **26.0K in 2024**.
* **Most Successful Franchises:** **Mumbai Indians (144 wins)** and **Chennai Super Kings (138 wins)** lead all teams, followed by Kolkata Knight Riders (131), Royal Challengers Bangalore (116), and Rajasthan Royals (112).
* **Most Hosted Venues:** **Eden Gardens (77 matches)** and **Wankhede Stadium (73 matches)** hosted the highest number of fixtures.
* **Batting & Boundary Leaders:**
  * **Highest Run-Scorers:** Virat Kohli (**8.0K**), Shikhar Dhawan (**6.8K**), Rohit Sharma (**6.6K**), and David Warner (**6.6K**).
  * **Most Sixes:** Chris Gayle (**359**), Rohit Sharma (**281**), and Virat Kohli (**273**).
  * **Most Fours:** Shikhar Dhawan (**768**), Virat Kohli (**708**), and David Warner (**663**).
* **Leading Wicket-Takers:** Yuzvendra Chahal leads all bowlers with **205 wickets**, followed by Piyush Chawla (**192**) and Dwayne Bravo (**183**).
* **Toss Impact:** Chasing teams (choosing to **field** first) recorded **704 wins** compared to **391 wins** for teams batting first.
---
## Dataset & SQL Workflow
The project uses two relational tables imported into Microsoft SQL Server (`[dbo]` schema):
1. **`matches`**: Match metadata including `id`, `season`, `city`, `venue`, `team1`, `team2`, `toss_winner`, `toss_decision`, and `winner`.
2. **`deliveries`**: Ball-by-ball records linked via `match_id`, tracking `batting_team`, `batter`, `bowler`, `batsman_runs`, `total_runs`, and `is_wicket`.
The SQL script (`sql/ipl_exploratory_analysis.sql`) validates KPIs across seasons, teams, venues, and players using `GROUP BY` aggregations and `INNER JOIN` queries.
---
## Tools & Technologies
* **Database & Querying:** Microsoft SQL Server / SQL Server Management Studio (SSMS)
* **Data Visualization & DAX:** Microsoft Power BI Desktop
---
Author:-P Yashwanth Reddy
   Linkedin:- www.linkedin.com/in/p-yashwanth-reddy-12a283291
