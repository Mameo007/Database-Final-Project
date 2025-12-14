DROP DATABASE IF EXISTS basketball_league;
CREATE DATABASE basketball_league;
USE basketball_league;

-- LOOKUP TABLES
CREATE TABLE Seasons (
    season_id INT PRIMARY KEY,
    season_name VARCHAR(20),
    start_date DATE,
    end_date DATE
);

CREATE TABLE Positions (
    position_id VARCHAR(5) PRIMARY KEY,
    position_name VARCHAR(30)
);

-- CORE TABLES
CREATE TABLE Arenas (
    arena_id INT PRIMARY KEY AUTO_INCREMENT,
    arena_name VARCHAR(100),
    capacity INT,
    built_year INT,
    city VARCHAR(50)
);

CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    coach_name VARCHAR(50),
    arena_id INT,
    FOREIGN KEY (arena_id) REFERENCES Arenas(arena_id) ON DELETE SET NULL
);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    height VARCHAR(10),
    weight INT,
    draft_year INT,
    team_id INT,
    position_id VARCHAR(5),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id) ON DELETE RESTRICT,
    FOREIGN KEY (position_id) REFERENCES Positions(position_id)
);

CREATE TABLE Games (
    game_id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE,
    season_id INT,
    home_team_id INT,
    away_team_id INT,
    home_score INT,
    away_score INT,
    FOREIGN KEY (home_team_id) REFERENCES Teams(team_id) ON DELETE CASCADE,
    FOREIGN KEY (away_team_id) REFERENCES Teams(team_id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id)
);

CREATE TABLE Coaches (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    role VARCHAR(30),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id) ON DELETE CASCADE
);

-- ASSOCIATIVE TABLE (Composite Key)
CREATE TABLE Player_Stats (
    player_id INT,
    game_id INT,
    points INT,
    assists INT,
    rebounds INT,
    minutes_played INT,
    PRIMARY KEY (player_id, game_id), -- Composite PK
    FOREIGN KEY (player_id) REFERENCES Players(player_id) ON DELETE CASCADE,
    FOREIGN KEY (game_id) REFERENCES Games(game_id) ON DELETE CASCADE
);

-- DATA POPULATION

-- Seasons
INSERT INTO Seasons VALUES 
(2023, '2023-2024', '2023-10-24', '2024-04-14'), 
(2022, '2022-2023', '2022-10-18', '2023-04-09');

-- Positions
INSERT INTO Positions VALUES 
('PG', 'Point Guard'), 
('SG', 'Shooting Guard'), 
('SF', 'Small Forward'), 
('PF', 'Power Forward'), 
('C', 'Center');

-- Arenas
INSERT INTO Arenas (arena_id, arena_name, capacity, city) VALUES 
(1, 'Crypto.com Arena', 19000, 'Los Angeles'), 
(2, 'TD Garden', 19156, 'Boston'), 
(3, 'Chase Center', 18064, 'San Francisco'), 
(4, 'United Center', 20917, 'Chicago'), 
(5, 'Kaseya Center', 19600, 'Miami'), 
(6, 'Madison Square Garden', 19812, 'New York'), 
(7, 'Barclays Center', 17732, 'Brooklyn'), 
(8, 'Footprint Center', 17071, 'Phoenix'), 
(9, 'Fiserv Forum', 17341, 'Milwaukee'), 
(10, 'Ball Arena', 19520, 'Denver');

-- Teams
INSERT INTO Teams VALUES 
(1, 'Lakers', 'Los Angeles', 'Darvin Ham', 1), 
(2, 'Celtics', 'Boston', 'Joe Mazzulla', 2), 
(3, 'Warriors', 'San Francisco', 'Steve Kerr', 3), 
(4, 'Bulls', 'Chicago', 'Billy Donovan', 4), 
(5, 'Heat', 'Miami', 'Erik Spoelstra', 5), 
(6, 'Knicks', 'New York', 'Tom Thibodeau', 6), 
(7, 'Nets', 'Brooklyn', 'Jacque Vaughn', 7), 
(8, 'Suns', 'Phoenix', 'Frank Vogel', 8), 
(9, 'Bucks', 'Milwaukee', 'Doc Rivers', 9), 
(10, 'Nuggets', 'Denver', 'Mike Malone', 10);

-- Players
INSERT INTO Players VALUES 
(1, 'LeBron', 'James', '6-9', 250, 2003, 1, 'SF'), 
(2, 'Anthony', 'Davis', '6-10', 253, 2012, 1, 'C'), 
(3, 'Austin', 'Reaves', '6-5', 197, 2021, 1, 'SG'), 
(4, 'DAngelo', 'Russell', '6-4', 193, 2015, 1, 'PG'), 
(5, 'Rui', 'Hachimura', '6-8', 230, 2019, 1, 'PF'), 
(6, 'Jayson', 'Tatum', '6-8', 210, 2017, 2, 'SF'), 
(7, 'Jaylen', 'Brown', '6-6', 223, 2016, 2, 'SG'), 
(8, 'Jrue', 'Holiday', '6-4', 205, 2009, 2, 'PG'), 
(9, 'Derrick', 'White', '6-4', 190, 2017, 2, 'SG'), 
(10, 'Kristaps', 'Porzingis', '7-2', 240, 2015, 2, 'C'), 
(11, 'Steph', 'Curry', '6-2', 185, 2009, 3, 'PG'), 
(12, 'Klay', 'Thompson', '6-6', 215, 2011, 3, 'SG'), 
(13, 'Draymond', 'Green', '6-6', 230, 2012, 3, 'PF'), 
(14, 'Andrew', 'Wiggins', '6-7', 197, 2014, 3, 'SF'), 
(15, 'Chris', 'Paul', '6-0', 175, 2005, 3, 'PG'), 
(16, 'Zach', 'LaVine', '6-5', 200, 2014, 4, 'SG'), 
(17, 'DeMar', 'DeRozan', '6-6', 220, 2009, 4, 'SF'), 
(18, 'Nikola', 'Vucevic', '6-10', 260, 2011, 4, 'C'), 
(19, 'Lonzo', 'Ball', '6-6', 190, 2017, 4, 'PG'), 
(20, 'Alex', 'Caruso', '6-5', 186, 2016, 4, 'SG'), 
(21, 'Jimmy', 'Butler', '6-7', 230, 2011, 5, 'SF'), 
(22, 'Bam', 'Adebayo', '6-9', 255, 2017, 5, 'C'), 
(23, 'Tyler', 'Herro', '6-5', 195, 2019, 5, 'SG'), 
(24, 'Duncan', 'Robinson', '6-7', 215, 2018, 5, 'SF'), 
(25, 'Kevin', 'Love', '6-8', 251, 2008, 5, 'PF'), 
(26, 'Jalen', 'Brunson', '6-2', 190, 2018, 6, 'PG'), 
(27, 'Julius', 'Randle', '6-8', 250, 2014, 6, 'PF'), 
(28, 'RJ', 'Barrett', '6-6', 214, 2019, 6, 'SG'), 
(29, 'Josh', 'Hart', '6-4', 215, 2017, 6, 'SG'), 
(30, 'Mitchell', 'Robinson', '7-0', 240, 2018, 6, 'C'), 
(31, 'Mikal', 'Bridges', '6-6', 209, 2018, 7, 'SF'), 
(32, 'Cam', 'Johnson', '6-8', 210, 2019, 7, 'PF'), 
(33, 'Ben', 'Simmons', '6-10', 240, 2016, 7, 'PG'), 
(34, 'Nic', 'Claxton', '6-11', 215, 2019, 7, 'C'), 
(35, 'Cam', 'Thomas', '6-4', 210, 2021, 7, 'SG'), 
(36, 'Kevin', 'Durant', '6-10', 240, 2007, 8, 'PF'), 
(37, 'Devin', 'Booker', '6-5', 206, 2015, 8, 'SG'), 
(38, 'Bradley', 'Beal', '6-4', 207, 2012, 8, 'SG'), 
(39, 'Jusuf', 'Nurkic', '7-0', 290, 2014, 8, 'C'), 
(40, 'Grayson', 'Allen', '6-4', 198, 2018, 8, 'SG'), 
(41, 'Giannis', 'Antetokounmpo', '6-11', 242, 2013, 9, 'PF'), 
(42, 'Damian', 'Lillard', '6-2', 195, 2012, 9, 'PG'), 
(43, 'Khris', 'Middleton', '6-7', 222, 2012, 9, 'SF'), 
(44, 'Brook', 'Lopez', '7-1', 282, 2008, 9, 'C'), 
(45, 'Bobby', 'Portis', '6-10', 250, 2015, 9, 'PF'), 
(46, 'Nikola', 'Jokic', '6-11', 284, 2014, 10, 'C'), 
(47, 'Jamal', 'Murray', '6-4', 215, 2016, 10, 'PG'), 
(48, 'Aaron', 'Gordon', '6-8', 235, 2014, 10, 'PF'), 
(49, 'MP', 'Porter Jr', '6-10', 218, 2018, 10, 'SF'), 
(50, 'KCP', 'Caldwell-Pope', '6-5', 204, 2013, 10, 'SG');

-- Games
INSERT INTO Games (date, season_id, home_team_id, away_team_id, home_score, away_score) VALUES 
('2023-10-24', 2023, 1, 10, 107, 119), 
('2023-10-24', 2023, 3, 8, 104, 108), 
('2023-10-25', 2023, 6, 2, 104, 108), 
('2023-10-25', 2023, 5, 4, 103, 102), 
('2023-10-26', 2023, 9, 2, 115, 119), 
('2023-10-27', 2023, 8, 1, 95, 100), 
('2023-10-27', 2023, 3, 4, 120, 105), 
('2023-10-28', 2023, 7, 6, 98, 110), 
('2023-10-28', 2023, 10, 5, 108, 102), 
('2023-10-29', 2023, 1, 3, 115, 125), 
('2023-11-01', 2023, 2, 5, 101, 99), 
('2023-11-02', 2023, 4, 9, 110, 112), 
('2023-11-03', 2023, 6, 8, 98, 115), 
('2023-11-04', 2023, 7, 2, 105, 124), 
('2023-11-05', 2023, 10, 1, 120, 109), 
('2023-11-06', 2023, 5, 1, 108, 107), 
('2023-11-07', 2023, 3, 9, 118, 122), 
('2023-11-08', 2023, 2, 4, 106, 100), 
('2023-11-09', 2023, 8, 7, 112, 108), 
('2023-11-10', 2023, 6, 10, 99, 115), 
('2023-11-11', 2023, 1, 2, 110, 112), 
('2023-11-12', 2023, 3, 4, 105, 101), 
('2023-11-13', 2023, 5, 6, 98, 95), 
('2023-11-14', 2023, 7, 8, 115, 120), 
('2023-11-15', 2023, 9, 10, 102, 108);

-- Player Stats (Bulk Generator)
INSERT INTO Player_Stats (player_id, game_id, points, assists, rebounds, minutes_played) 
SELECT 
    p.player_id, 
    g.game_id, 
    FLOOR(RAND() * 30) + 5, 
    FLOOR(RAND() * 10), 
    FLOOR(RAND() * 12), 
    FLOOR(RAND() * 20) + 10 
FROM Players p 
JOIN Games g 
WHERE g.game_id >= 21;

-- Coaches
INSERT INTO Coaches (team_id, first_name, last_name, role) VALUES 
(1, 'Darvin', 'Ham', 'Head Coach'), (1, 'Phil', 'Handy', 'Assistant Coach'), (1, 'Chris', 'Jent', 'Assistant Coach'), 
(2, 'Joe', 'Mazzulla', 'Head Coach'), (2, 'Sam', 'Cassell', 'Assistant Coach'), (2, 'Charles', 'Lee', 'Assistant Coach'), 
(3, 'Steve', 'Kerr', 'Head Coach'), (3, 'Kenny', 'Atkinson', 'Assistant Coach'), 
(4, 'Billy', 'Donovan', 'Head Coach'), (4, 'Chris', 'Fleming', 'Assistant Coach'), 
(5, 'Erik', 'Spoelstra', 'Head Coach'), (5, 'Chris', 'Quinn', 'Assistant Coach'), 
(6, 'Tom', 'Thibodeau', 'Head Coach'), (6, 'Johnnie', 'Bryant', 'Assistant Coach'), 
(7, 'Jacque', 'Vaughn', 'Head Coach'), (7, 'Kevin', 'Ollie', 'Assistant Coach'), 
(8, 'Frank', 'Vogel', 'Head Coach'), (8, 'Kevin', 'Young', 'Assistant Coach'), 
(9, 'Doc', 'Rivers', 'Head Coach'), (9, 'Dave', 'Joerger', 'Assistant Coach'), 
(10, 'Mike', 'Malone', 'Head Coach'), (10, 'David', 'Adelman', 'Assistant Coach');