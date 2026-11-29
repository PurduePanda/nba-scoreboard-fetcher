# nba-scoreboard-fetcher
Fetches NBA scores from last night and sends them to a report you can read every morning at 8:00AM.
## The Problem
As a passionate NBA fan and fan of the Indiana Pacers, I find it very tedious trying to figure out the top players in the league statistically at any given moment of the season and also getting a daily breakdown of scores around the league from the previous day, top performances, and the current standings across both conferences. While tools like nba.com and ESPN exist for attending to these needs, I still find it inefficient to have to dig through these websites to try and find what I am looking for in the world of NBA basketball. Thus, I am trying to solve this problem through an automated and personalized daily breakdown of what is going on around the league. For this project's initial stage including the MVP and the first schedule feature implementation, I focused on automating the scoreboard and conference standings parts. Individual player performances and league leaders are planned as future additions.
## How It Works
This workflow involves a cron job at the center of the automation, a python script parsing the data and exporting it into a report.txt file, and a bash script that is running the python script to output the report.txt file to the computer. The workflow starts with the cron job running automatically at 8:00AM in the morning every day of the week. This triggers the bash script that will execute the python script that outputs the report.txt file to the computer. In order to get there, we go up to the python script that actually parses the data. The python script utilizes the free, public, and open-source nba_api API in order to scrape data about last night's scoreboard and parse it / format it into processed lists and dictionaries that will be eventually readable by a fan. After getting these lists and dictionaries processed, we need to convert them into a readable report.txt file that allows a fan to see the scoreboard cleanly and clearly. Once the bash script is run, it executes the python file which outputs this report.txt file, showing the user at the same time every morning the scoreboard from last night's NBA action. As an additional feature to the MVP, the workflow has also been integrated to show the standings from both the Eastern and Western Conferences underneath the daily scoreboard report in the same file, showcasing each team's ranking in sorted order and their respective records.

![System diagram](design-doc/System-Diagram.png)

## Tech Stack

- **Languages:** Python, Bash
- **Python Libraries:** nba_api
- **External Tools:** Cron (daily task scheduler), Git
- **Data Source:** NBA Statistics from stats.nba.com accessed through nba_api
- **Data Storage:** Local Text File named report.txt

## Setup
**Note:** You will need Git, Python 3, and Ubuntu (including WSL Ubuntu) for setup.

**NOTE ON CRON:** Before following the steps below, make sure cron is already installed in Ubuntu. If not already installed in Ubuntu, install and start it using:
```
sudo apt update
sudo apt install cron
sudo service cron start
```
Cron is required for the automated execution section of the project's usage but is not required for manual execution.

Follow the steps below in order to install and prepare the NBA Scoreboard Fetcher on Ubuntu.
1. In your terminal, clone the repository:
   ```bash
   git clone https://github.com/PurduePanda/nba-scoreboard-fetcher.git
   ```
2. After cloning, switch to the project root directory:
   ```bash
   cd nba-scoreboard-fetcher
   ```
3. From the repository root directory, run:
   ```bash
   python3 -m venv .venv
   ```
4. On Ubuntu, run:
    ```bash
    source .venv/bin/activate
    ```
5. To install dependencies, run:
    ```bash
    python -m pip install nba_api
    ```
**NOTE:** If Ubuntu reports that the `venv` module is unavailable,
install it using:
```bash
sudo apt install python3-venv
```

## Usage

### Manual Execution
From the project root directory, run:

```bash
bash scores.sh
```
After running the script, open `report.txt` in the root directory of your project to view the NBA Scoreboard from yesterday. The report shows you the scoreboard for each game with team names, final scores, and each team's record (Wins-Losses) on the season. To view the `report.txt` file from Ubuntu, you can run:
```bash
cat report.txt
```

### Automated Execution
**NOTE:** Your computer must be powered on and the WSL and the cron service must be running at the scheduled time (8:00AM) in order for the automated execution to work. Make sure to check your time zone using ```timedatectl``` in your terminal to check what configured time zone you are using. The command for the daily schedule in step 3 uses ```0 8 * * *``` which runs at 8:00AM according to the cron service's configured time zone. Ensure you configure cron service for the appropriate time zone of your choosing.
1. Run ```pwd``` from your repository root to find the absolute path of the project.
2. Open the cron editor using the command:
   ```bash
   crontab -e
   ```
3. Add the daily schedule using the absolute project path to `scores.sh` by doing:
   ```bash
   0 8 * * * /bin/bash {absolute_project_path}/scores.sh
   ```
4. Save and verify the configuration using ```crontab -l```

**NOTE:** You must replace {absolute_project_path} with your actual directory for the project root directory in order to correctly add the daily schedule.

### Example Output
```
Yesterday's NBA Scoreboard -- 2026-11-27
------------------------------------

New York Knicks (12-7): 105
Miami Heat (11-7): 108

Detroit Pistons (12-6): 113
Milwaukee Bucks (2-18): 98

Indiana Pacers (6-13): 87
Philadelphia 76ers (16-4): 111

Toronto Raptors (7-11): 124
Brooklyn Nets (4-14): 100

Boston Celtics (12-7): 86
Atlanta Hawks (12-6): 87

Minnesota Timberwolves (14-6): 109
Memphis Grizzlies (15-5): 114

Phoenix Suns (9-9): 109
Dallas Mavericks (12-7): 113

San Antonio Spurs (16-4): 99
Los Angeles Lakers (15-4): 96

Utah Jazz (3-17): 107
Denver Nuggets (11-6): 120

LA Clippers (4-14): 104
New Orleans Pelicans (6-14): 105

Portland Trail Blazers (13-6): 116
Golden State Warriors (10-9): 94


#############
EASTERN CONFERENCE STANDINGS:
#############
1. Philadelphia 76ers (16-4)
2. Atlanta Hawks (12-6)
3. Detroit Pistons (12-6)
4. Boston Celtics (12-7)
5. New York Knicks (12-7)
6. Miami Heat (11-7)
7. Cleveland Cavaliers (9-10)
8. Orlando Magic (7-10)
9. Toronto Raptors (7-11)
10. Washington Wizards (7-12)
11. Chicago Bulls (6-12)
12. Indiana Pacers (6-13)
13. Charlotte Hornets (4-13)
14. Brooklyn Nets (4-14)
15. Milwaukee Bucks (2-18)

#############
WESTERN CONFERENCE STANDINGS:
#############
1. San Antonio Spurs (16-4)
2. Los Angeles Lakers (15-4)
3. Memphis Grizzlies (15-5)
4. Houston Rockets (14-5)
5. Minnesota Timberwolves (14-6)
6. Portland Trail Blazers (13-6)
7. Denver Nuggets (11-6)
8. Dallas Mavericks (12-7)
9. Oklahoma City Thunder (10-9)
10. Golden State Warriors (10-9)
11. Phoenix Suns (9-9)
12. New Orleans Pelicans (6-14)
13. LA Clippers (4-14)
14. Utah Jazz (3-17)
15. Sacramento Kings (2-16)
```

## Roadmap
- [x] Set up Git repository and Python environment
- [x] Retrieve and process NBA scoreboard data
- [x] Generate daily report.txt
- [x] Handle no-games and API request failures
- [x] Implement Bash launcher
- [x] Configure daily cron automation
- [x] Add Eastern and Western Conference standings
- [ ] Add league leaders for major statistical categories
- [ ] Add individual player statistics

## Demo

[Watch the NBA Scoreboard Fetcher Video Walkthrough](https://youtu.be/xHy5VTdqCV0)

## Author
Patrick Buckley (github.com/PurduePanda)
