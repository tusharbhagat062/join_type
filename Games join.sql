create table games (
    id serial primary key,
    name varchar(100) not null,
    genre varchar(50),
    release_date date,
    developer varchar(100),
    publisher varchar(100),
    platform varchar(50)
);

select * from games

create table players (
    id serial primary key,
	player_id int,
    username varchar(50) not null unique,
    email varchar(100) not null unique,
    registration_date date default current_date,
    Foreign Key (player_id) REFERENCES games(id)
);
select * from players

insert into games (id,name, genre, release_date, developer, publisher, platform) values
(1,'The Legend of Zelda: Breath of the Wild', 'Action-adventure', '2017-03-03', 'Nintendo', 'Nintendo', 'Nintendo Switch'),
(2,'God of War', 'Action-adventure', '2018-04-20', 'Santa Monica Studio', 'Sony Interactive Entertainment', 'PlayStation 4'),
(3,'Red Dead Redemption 2', 'Action-adventure', '2018-10-26', 'Rockstar Games', 'Rockstar Games', 'Multiple Platforms'),
(4,'Minecraft', 'Sandbox', '2011-11-18', 'Mojang Studios', 'Mojang Studios', 'Multiple Platforms'),
(5,'The Witcher 3: Wild Hunt', 'Action RPG', '2015-05-19', 'CD Projekt Red', 'CD Projekt Red', 'Multiple Platforms'),
(6,'Fortnite', 'Battle Royale', '2017-07-21', 'Epic Games', 'Epic Games', 'Multiple Platforms'),
(7,'Among Us', 'Party', '2018-06-15', 'Innersloth', 'Innersloth', 'Multiple Platforms'),
(8,'Cyberpunk 2077', 'Action RPG', '2020-12-10', 'CD Projekt Red', 'CD Projekt Red', 'Multiple Platforms'),
(9,'Hades', 'Roguelike', '2020-09-17', 'Supergiant Games', 'Supergiant Games', 'Multiple Platforms'),
(10,'Animal Crossing: New Horizons', 'Simulation', '2020-03-20', 'Nintendo', 'Nintendo', 'Nintendo Switch');

insert into players (id,player_id,username, email, registration_date) values
(1,3,'IndieLover', 'indie@xyz.com', '2022-11-11'),
(2,3,'Gamer123', 'tuka@xyz.com', '2022-01-15'),
(3,5,'ProPlayer', 'surya@xyz.com', '2021-11-30'),
(4,5,'NoobMaster', 'noob@xyz.com', '2023-03-22'),
(5,6,'EpicGamer', 'epic@xyz.com', '2020-07-19'),
(6,1,'CasualPlayer', 'casual@xyz.com', '2021-05-05'),
(7,2,'SpeedRunner', 'speed@xyz.com', '2022-09-10'),
(8,9,'Strategist', 'stratergy@xyz.com', '2023-01-01'),
(9,7,'RPGFan', 'rpg@xyz.com', '2020-12-25'),
(10,10,'BattleRoyaleKing', 'battel@xyz.com', '2021-08-14');


select * from games as g
right join players as p
on g.id = p.player_id

select * from games as g
inner join players as p
on g.id = p.player_id 

select * from games as g
Left join players as p
on g.id = p.player_id 

select * from games as g
Full join players as p
on g.id = p.player_id 

