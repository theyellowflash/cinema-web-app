create database spmovy;
use spmovy;

create table genre
(
genreID smallint not null auto_increment,
genreTitle varchar(64) not null unique,
primary key (genreID)
);

create table movie
(
movieID smallint not null auto_increment primary key,
movieTitle varchar(64) not null,
sypnosis longtext not null,
duration smallint not null,
releasedate date
);

create table genremovie
(
genreID smallint,
movieID smallint,
foreign key (genreID) references genre(genreID)
on update cascade on delete cascade,
foreign key (movieID) references movie(movieID)
on update cascade on delete cascade
);

create table reviews
(
movieID smallint,
username varchar(50),
rating tinyint,
comments longtext,
foreign key (movieID) references movie(movieID)
on update cascade on delete cascade
);

create table timeslots
(
movieID smallint not null,
movieDate date not null,
movieTime time,
foreign key (movieID) references movie(movieID)
on update cascade on delete cascade
);

create table actor 
(
actorID smallint not null primary key auto_increment,
actorName varchar(64) not null
);

create table actorMovie
(
movieID smallint,
actorID smallint,
foreign key (movieID) references movie(movieID)
on update cascade on delete cascade,
foreign key (actorID) references actor(actorID)
on update cascade on delete cascade
);

insert into genre
(genreTitle)
values 
('Action'),
('Romance'),
('Superhero'),
('Fantasy');

insert into movie
(movieTitle, sypnosis, duration, releasedate)
values
('Black Panther', 'A new king returns home to defend his throne and his country.', 135, '2018-06-01'),
('Titanic', 'Two passengers from different worlds meet aboard a doomed ocean liner.', 196, '2018-06-11'),
('Avengers: Infinity War', 'A team of heroes races to stop a villain from collecting six powerful stones.', 170, '2018-06-21'),
('Avatar', 'A former marine sent to a distant moon must choose between two worlds.', 162, '2018-06-01');

insert into timeslots
values
(1, '2018-06-01', '120000'),
(2, '2018-06-01', '140000'),
(2, '2018-06-01', '210000');

insert into actor
(actorName)
values
('Chadwick Boseman'),
('Michael B.Jordan'),
('Leonardo Dicaprio'),
('Kate Winslet'),
('Robert Downey Jr.'),
('Chris Pratt'),
('Sam Worthington');

insert actorMovie
values
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7);

insert into genremovie
(genreID, movieID)
values
(1, 1),
(3, 1),
(2, 2),
(1, 3),
(3, 3),
(4, 4);

insert into reviews
values
(1, 'Sam', 5, 'Wakanda sometimes!');

create table accounts
(
username varchar(20) not null primary key,
passwordHash varchar(100) not null
);

-- No default login. See the README for how to add an admin account.
