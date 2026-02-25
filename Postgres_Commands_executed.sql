select * from ages

create table users (name varchar(128),email varchar(128));

drop table automagic ;

CREATE TABLE automagic (id SERIAL,name VARCHAR(32) NOT NULL,height FLOAT NOT NULL, PRIMARY KEY(ID))

CREATE TABLE track_raw
 (title TEXT, artist TEXT, album TEXT,
  count INTEGER, rating INTEGER, len INTEGER);

--above table data is copied from the file
--wget https://www.pg4e.com/tools/sql/library.csv -OutFile library.csv
--\copy track_raw(title,artist,album,count,rating,len) FROM 'library.csv' WITH DELIMITER ',' CSV;


SELECT title, album FROM track_raw ORDER BY title LIMIT 3;

CREATE TABLE make (
    id SERIAL,
    name VARCHAR(128) UNIQUE,
    PRIMARY KEY(id)
);

CREATE TABLE model (
  id SERIAL,
  name VARCHAR(128),
  make_id INTEGER REFERENCES make(id) ON DELETE CASCADE,
  PRIMARY KEY(id)
);

DELETE FROM make;
insert into MAKE(name) values ('Kia')
							 ,('Mercedes-Benz')
							 
select * from make;

insert into model(name,make_id) values ('Optima Hybrid',1)
							  ,('Optima Hybrid EX',1)
	
							  ,('Optima Plug-in Hybrid',1)
							  ,('C240 FFV (Wagon)',2)
							  ,('C250',2)	

select m1.name ,m2.name 
from model m2
join make m1 on m1.id = m2.make_id 

drop table student cascade;
CREATE TABLE student (
    id SERIAL,
    name VARCHAR(128) UNIQUE,
    PRIMARY KEY(id)
);


DROP TABLE course CASCADE;
CREATE TABLE course (
    id SERIAL,
    title VARCHAR(128) UNIQUE,
    PRIMARY KEY(id)
);


DROP TABLE roster CASCADE;
CREATE TABLE roster (
    id SERIAL,
    student_id INTEGER REFERENCES student(id) ON DELETE CASCADE,
    course_id INTEGER REFERENCES course(id) ON DELETE CASCADE,
    role INTEGER,
    UNIQUE(student_id, course_id),
    PRIMARY KEY (id)
);

insert into student(name) values('Elizabeth')
,('Akan')
,('Cavan')
,('Flynn')
,('Noor')
,('Kirk')
,('Kavin')
,('Madison')
,('Niharika')
,('Susannah')
,('Keaton')
,('Charleigh')
,('Keegan')
,('Kylie')
,('Sidonie');

select * from student;

insert into course(title) values ('si106')
 ,('si110')
 ,('si206');

select * from course;

insert into roster(student_id,course_id,role) values(1,1,1);
insert into roster(student_id,course_id,role) values(2,1,0);
insert into roster(student_id,course_id,role) values(3,1,0);
insert into roster(student_id,course_id,role) values(4,1,0);
insert into roster(student_id,course_id,role) values(5,1,0);
insert into roster(student_id,course_id,role) values(6,2,1);
insert into roster(student_id,course_id,role) values(7,2,0);
insert into roster(student_id,course_id,role) values(8,2,0);
insert into roster(student_id,course_id,role) values(9,2,0);
insert into roster(student_id,course_id,role) values(10,2,0);
insert into roster(student_id,course_id,role) values(11,3,1);
insert into roster(student_id,course_id,role) values(12,3,0);
insert into roster(student_id,course_id,role) values(13,3,0);
insert into roster(student_id,course_id,role) values(14,3,0);
insert into roster(student_id,course_id,role) values(15,3,0);

select * from roster;

SELECT student.name, course.title, roster.role
    FROM student 
    JOIN roster ON student.id = roster.student_id
    JOIN course ON roster.course_id = course.id
    ORDER BY course.title, roster.role DESC, student.name;


SELECT * FROM pg_timezone_names;
select NOW(), NOW() at TIME ZONE 'UTC', now() at TIME ZONE 'Asia/kolkata'

select NOW()::TIME,NOW()::DATE,cast(NOW() as Date)

select DATE_TRUNC('Month',now());

select make_date(2026,2,21)

select make_timestamp(2026,2,21,12,14,00)
select to_char(now(),'yyyyMMDDHHMISS')

with abc as
(
select 1 as user_month union all 
select 2 as user_month union all
select 3 as user_month union all 
select 4 as user_month union all
select 5 as user_month union all 
select 6 as user_month union all
select 7 as user_month union all 
select 8 as user_month union all
select 9 as user_month union all 
select 10 as user_month union all
select 11 as user_month union all 
select 12 as user_month)
select * from abc

select distinct is_dst from  pg_timezone_names;

SELECT is_dst,count(1)
FROM pg_timezone_names
group by is_dst
order by is_dst;


insert into fav(post_id,account_id,howmuch)
values(1,1,1)
returning *;

update fav set howmuch = howmuch+ 1
where  post_id = 1 and account_id = 1 
returning *;

insert into fav(post_id,account_id,howmuch)
values(1,1,1)
on conflict (post_id,account_id)
do update set howmuch = fav.howmuch + 1
returning *;

begin;
select role from roster where student_id = 1 and course_id = 1 for update; 
update roster set role = 0 where student_id = 1 and course_id = 1;
rollback;
select role from roster where student_id = 1 and course_id = 1;


begin;
select role from roster where student_id = 1 and course_id = 1 for update; 
update roster set role = 0 where student_id = 1 and course_id = 1;
commit;
select role from roster where student_id = 1 and course_id = 1;

select role from roster where student_id = 1 and course_id = 1


create or replace function trigger_set_timestamp()
returns trigger as $$
begin
	new.updated_at = now(); 
	return new; 
end;
$$ language plpgsql;

CREATE TABLE keyvalue ( 
  id SERIAL,
  key VARCHAR(128) UNIQUE,
  value VARCHAR(128) UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY(id)
);

create trigger set_timestamp
before update on keyvalue
for each row 
execute procedure trigger_set_timestamp()

CREATE PROCEDURE procedure_name()
LANGUAGE plpgsql
AS $$
BEGIN
    new.updated_at = now();
END;
$$;


create trigger set_timestamp
before update on fav
for each row 
execute procedure trigger_set_timestamp()

update fav set howmuch = howmuch+ 1
where  post_id = 1 and ac
count_id = 1 -- when this is invoked it triggers set_timestamp to call function and update the timestamp automatically



CREATE TABLE pg4e_debug (
  id SERIAL,
  query VARCHAR(4096),
  result VARCHAR(4096),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(id)
);

alter table pg4e_debug add column neon431 integer;

SELECT query, result, created_at FROM pg4e_debug;

CREATE TABLE pg4e_result (
  id SERIAL,
  link_id INTEGER UNIQUE,
  score FLOAT,
  title VARCHAR(4096),
  note VARCHAR(4096),
  debug_log VARCHAR(8192),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP
);


CREATE TABLE album (
  id SERIAL,
  title VARCHAR(128) UNIQUE,
  PRIMARY KEY(id)
);


CREATE TABLE track (
    id SERIAL,
    title VARCHAR(128),
    len INTEGER, rating INTEGER, count INTEGER,
    album_id INTEGER REFERENCES album(id) ON DELETE CASCADE,
    UNIQUE(title, album_id),
    PRIMARY KEY(id)
);


CREATE TABLE track_raw
 (title TEXT, artist TEXT, album TEXT, album_id INTEGER,
  count INTEGER, rating INTEGER, len INTEGER);
-- \copy track_raw(title,artist,album,count,rating,len) FROM 'track_raw.csv' WI
TH DELIMITER ',' CSV;

select distinct album from track_raw;

insert into album(title)
select distinct album from track_raw;

select * from album;

update track_raw T set album_id = (select id from album A where A.title = T.album);

select distinct album,album_id from track_raw;

insert into track(title,len,rating,count,album_id)
select title,len,rating,count,album_id from track_raw

select * from track ;

SELECT track.title, album.title
    FROM track
    JOIN album ON track.album_id = album.id
    ORDER BY track.title LIMIT 3;

CREATE TABLE unesco_raw
 (name TEXT, description TEXT, justification TEXT, year INTEGER,
    longitude FLOAT, latitude FLOAT, area_hectares FLOAT,
    category TEXT, category_id INTEGER, state TEXT, state_id INTEGER,
    region TEXT, region_id INTEGER, iso TEXT, iso_id INTEGER);

-- \copy unesco_raw(name,description,justification,year,longitude,latitude,area_hectares,category,state,region,iso) 
FROM 'whc-sites-2018-small.csv' WITH DELIMITER ',' CSV HEADER; -- Header will skip the header from file and copy the contents.

select * from  unesco_raw;

CREATE TABLE category (
  id SERIAL,
  name VARCHAR(128) UNIQUE,
  PRIMARY KEY(id)
);

insert into category(name)
select distinct category from unesco_raw;

update unesco_raw U
set category_id = (select id from category c where C.name = U.category);

select * from unesco_raw;
CREATE TABLE region (
  id SERIAL,
  name VARCHAR(128) UNIQUE,
  PRIMARY KEY(id)
);
insert into region(name)
select distinct region from unesco_raw;

update unesco_raw U
set region_id = (select id from region r where r.name = U.region);

CREATE TABLE state (
  id SERIAL,
  name VARCHAR(128) UNIQUE,
  PRIMARY KEY(id)
);
insert into state(name)
select distinct state from unesco_raw;


update unesco_raw U
set state_id = (select id from state s where s.name = U.state);



CREATE TABLE iso (
  id SERIAL,
  name VARCHAR(128) UNIQUE,
  PRIMARY KEY(id)
);
insert into iso(name)
select distinct iso from unesco_raw;

update unesco_raw U
set iso_id = (select id from iso i where i.name = U.iso);


select * from category;

CREATE TABLE unesco
 (id serial, 
 name VARCHAR(256), 
 description VARCHAR(2048), 
 justification VARCHAR(4096), 
 year INTEGER,
 longitude FLOAT, 
 latitude FLOAT, 
 area_hectares FLOAT, 
 category_id INTEGER references category(id) on delete cascade,  
 state_id INTEGER references state(id) on delete cascade, 
 region_id INTEGER references region(id) on delete cascade,  
 iso_id INTEGER references iso(id) on delete cascade,
 primary key(id)
);

insert into unesco(name,description,justification,year,longitude,latitude,area_hectares,category_id,state_id,region_id,iso_id)
select name,description,justification,year,longitude,latitude,area_hectares,category_id,state_id,region_id,iso_id
from unesco_raw;

SELECT unesco.name, year, category.name, state.name, region.name, iso.name
  FROM unesco
  JOIN category ON unesco.category_id = category.id
  JOIN iso ON unesco.iso_id = iso.id
  JOIN state ON unesco.state_id = state.id
  JOIN region ON unesco.region_id = region.id
  ORDER BY category.name, unesco.name
  LIMIT 3;



DROP TABLE album CASCADE;
CREATE TABLE album (
    id SERIAL,
    title VARCHAR(128) UNIQUE,
    PRIMARY KEY(id)
);

DROP TABLE track CASCADE;
CREATE TABLE track (
    id SERIAL,
    title TEXT, 
    artist TEXT, 
    album TEXT, 
    album_id INTEGER REFERENCES album(id) ON DELETE CASCADE,
    count INTEGER, 
    rating INTEGER, 
    len INTEGER,
    PRIMARY KEY(id)
);

DROP TABLE artist CASCADE;
CREATE TABLE artist (
    id SERIAL,
    name VARCHAR(128) UNIQUE,
    PRIMARY KEY(id)
);

CREATE TABLE tracktoartist (
    id SERIAL,
    track VARCHAR(128),
    track_id INTEGER REFERENCES track(id) ON DELETE CASCADE,
    artist VARCHAR(128),
    artist_id INTEGER REFERENCES artist(id) ON DELETE CASCADE,
    PRIMARY KEY(id)
);

insert into album(title)
select distinct  album from track;

update track T set album_id = (select id from album A where A.title = T.album);

select distinct  album,album_id
from track;

insert into tracktoartist(track,track_id,artist)
select title,id,artist from track

insert into artist(name)
select distinct artist from track;

update tracktoartist U set artist_id = (select id from artist A where A.name = U.artist)

select distinct artist_id, artist from tracktoartist;


ALTER TABLE track DROP COLUMN album;

ALTER TABLE track drop column artist;

select * from track;

ALTER TABLE tracktoartist DROP COLUMN track;


ALTER TABLE tracktoartist drop column artist;

select * from tracktoartist;


SELECT track.title, album.title, artist.name
FROM track
JOIN album ON track.album_id = album.id
JOIN tracktoartist ON track.id = tracktoartist.track_id
JOIN artist ON tracktoartist.artist_id = artist.id
order by track.title 
LIMIT 3;

select random(), random(), trunc(random() * 100 )

select repeat('neon ',5)

select generate_series(1,100)

select 'test' || trunc(random() * 100000) || repeat('test' ,5) || 
generate_series(1,5)

drop table textfun cascade;

create table textfun( content text);

create index i_textfun_content on textfun(content)

select pg_relation_size('textfun'),pg_indexes_size('textfun')

insert into textfun(content)
select 'https://www.pg4e.com/neon/' || trunc(random() * 100000) || repeat('test' ,5) || 
generate_series(100000,200000) as txt

select pg_relation_size('textfun'),pg_indexes_size('textfun')

select content from textfun where content like '%150000%'

select upper(content) from textfun where content like '%150000%'

select lower(content) from textfun where content like '%150000%'

select right(content,4) from textfun where content like '%150000%'

select left(content,4) from textfun where content like '%150000%'

select strpos(content,'est') from textfun


select substr(content,2,4) from textfun


select content,split_part(content,'/',1) from textfun

select translate(content,'th.p/','TH!P_') from textfun

--create table crl (id serial , url varchar(128), content text);
--if we use url of varchar(128), we need to make sure the length of url is less than or equal to 128 characters. 

--create table crl (id serial , url text, content text);
insert into crl(url) select repeat('Neon',1000) || generate_series(1,5000);
explain analyze select * from crl where url = 'lemons'
select pg_relation_size('crl'),pg_indexes_size('crl')

--as url is of type text, we need to make url is unique
which can be acheived using 
--create unique index  cr2_unique on crl(url);
--drop index cr2_unique
create table cr2 (id serial , url text, content text);
create unique index  cr2_md5 on cr2(md5(url));
insert into cr2(url) select repeat('Neon',1000) || generate_series(1,5000);
explain analyze select * from cr2 where md5(url) = md5('lemons')
select pg_relation_size('cr2'),pg_indexes_size('cr2')

--explain select * from crl where url = 'lemons' -- uses seq scan 
--explain select * from cr2 where md5(url) = md5('lemons') -- uses index scan as md5 of url is saved in the index
 --explain analyze select * from crl where md5(url) = md5('lemons') ;
execution time :0.142ms 
 --explain analyze select * from crl where url = 'lemons'  ;
execution time : 1.784 ms -- time we are seeing is less as there are only 5000 records in a table. But as data grows
--time to execute will be more than 1.784

create table cr3 (id serial , url text, url_md5 uuid unique, content text);
insert into cr3(url) select repeat('Neon',1000) || generate_series(1,5000);
update cr3 set url_md5 = md5(url)::uuid;
select * from cr3;
select pg_relation_size('cr3'),pg_indexes_size('cr3')
explain analyze select * from cr3 where url_md5 = md5('lemons')::uuid

create table cr4 (id serial , url text, content text);
insert into cr4(url) select repeat('Neon',1000) || generate_series(1,5000);
select * from cr4;
create index  cr4_hash on cr4 using hash(url); -- Hash does not support unique
select pg_relation_size('cr4'),pg_indexes_size('cr4')
explain analyze select * from cr4 where url = 'lemons'

create table bigtext(content TEXT);
insert into bigtext(content) select 'This is record number ' 
|| generate_series(100000,199999) || ' of quite a few text records.'

select * from bigtext

regular expressions(grep - global regular expression print)

^ -- Matches the beginning of a line
$ -- Matches the end of the line
. -- Matches any character 
* -- Repeats a character Zero or more times
*?	-- Repeats a character Zero or more times(non-greedy) 
+ -- Repeats a character One or more times
+? --Repeats a character One or more times(non-greedy) 
[aeiou] - Matches a single character in the listed set
[^xyz] - Matches a single character not in the listed set
[a-zA-Z0-9] - The set of characters include a range
( - indicates where string extraction is to start
) - Indicates where string extraction is to end


Where clause operators
~ Matches 
~* Matches case insensitive 
!~ Does not match 
!~* Does not match case insensitive


create table em(id serial, email text,primary key(id))
insert into em(email) values ('csev@umich.edu');
insert into em(email) values ('coleen@umich.edu');
insert into em(email) values ('sally@uiuc.edu');
insert into em(email) values ('ted79@umuc.edu');
insert into em(email) values ('glenn1@apple.com');
insert into em(email) values ('nbody@apple.com');
select email from em where email ~ 'umich';
select email from em where email ~ '^c'; --begining with c
select email from em where email ~ 'edu$'; --ending with edu
select regexp_matches(email,'(.*)$') from em where email ~ 'edu$'; --ending with edu
select email from em where email ~ '^[gnt]' -- begining with either g , n, t
select email from em where email ~ '^[^gnt]'
select email from em where email ~ '[0-9]' -- Matches a single digit
select email from em where email ~ '[0-9][0-9]' -- Matches a two digit
select substring(email from '[0-9]+') from em where email ~ '[0-9]' -- extract the digits
select substring(email from '[0-9]+') from em where email ~ '[0-9]' -- extract the digits
select email from em where email ~ '[0-9]+' -- Matches a one or more digit
select email from em where email ~ '[0-9]*' -- Matches a Zero or more digit
select email from em where email ~ '.+@(.*)$' --
-- any more characters till @, paranthesis means start extracting , 
--.* means zero or more characters, stop extracting followed by end of the string $


select distinct substring(email from '.+@(.*)$') from Em 
-- any more characters till @, paranthesis means start extracting , 
--.* means zero or more characters, stop extracting followed by end of the string $

--Multiple matches
--The substring get the first match in a text column
--we can get an array of matches using regexp_matches()

create table tw (id serial,primary key(id),tweet text);
insert into tw(tweet) values('This is #SQL and #FUN stuff');
insert into tw(tweet) values('More people should learn #SQL from #UMSI');
insert into tw(tweet) values('#UMSI also teaches #PYTHON');
select  substring(tweet from '.+#(.*)$') from tw -- First get the characters that matches till @
select  regexp_matches(tweet , '#([A-Za-z0-9_]+)','g') from tw -- First get the characters that matches till @

create table mbox(line text);
--E'\007' is the BEL character and not in the data so each row is one column 
--\copy mbox from 'mbox-short.txt' with delimiter E'\007'; Run this if the file is saved in local directory
\copy mbox from program 'wget -q -O - "$@" https://www.pg.pg4e.com/lectures/mbox-short.txt.' with delimiter E'\007'; 
Extracts the file from the server 
and copies content of the file into the table 


create table line_tx(line text);
insert into line_tx(line)
values('work with women and their families facing unplanned pregnancies. Provides lay-counseling,edu,medical svcs, emotional & spiritual support at no cost')
insert into line_tx(line)
values('try to use the theater to teach history Childrens Theater Producttion to teach Native American history.')
insert into line_tx(line)
values('try to use the theater to teach history Childrens Theater Producttion to teach Native American history.')

select string_to_array('hello world',' ') -- spilts into arrays. 

select unnest(string_to_array('hello world',' ')) -- converts arrays into rows. 


--drop table docs cascade
create table docs (id serial,primary key(id),doc text);
insert into docs(doc) values('This is #SQL and #FUN stuff');
insert into docs(doc) values('More people should learn #SQL from #UMSI');
insert into docs(doc) values('#UMSI also teaches #PYTHON');

CREATE TABLE docs (id SERIAL, doc TEXT, PRIMARY KEY(id));
INSERT INTO docs (doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');

drop table docs_gin cascade;
CREATE TABLE docs_gin (
  keyword TEXT,
  doc_id INTEGER REFERENCES docs(id) ON DELETE CASCADE
);

insert into docs_gin(doc_id,keyword)
select distinct docs.id,unnest(string_to_array(doc,' '))
from docs

select * from docs_gin

select distinct doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  ('SQL')

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  ('UMSI')

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  ('fun','people')

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword = any(string_to_array('I want to learn',' '))


select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword = any(string_to_array('search for Lemons and Neons',' '))

--To remove stop words and stem words
--stop when people search for words , they will not search for and , this is, that, when and so on 
--stems words - teach vs teaches , uppercase vs lowercase
drop table docs_gin cascade;
CREATE TABLE docs_gin (
  keyword TEXT,
  doc_id INTEGER REFERENCES docs(id) ON DELETE CASCADE
);


drop table stop_words; 
create table stop_words(word text unique);
insert into stop_words(word) values ('is') ,('this') ,('and') ,('if')

insert into docs_gin(doc_id,keyword)
select A.id,A.keyword  from 
(select distinct docs.id,unnest(string_to_array(lower(doc),' ')) as keyword
from docs
)A
left join stop_words B on A.keyword = B.word
where B.word  is null;

select distinct doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (lower('SQL'))

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (lower('UMSI'))

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (lower('and'))

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (LOWER('fun'),LOWER('people'))

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword = any(string_to_array(LOWER('I want to learn'),' '))


select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword = any(string_to_array(LOWER('search for Lemons and Neons'),' '))


drop table stem_words; 
create table stem_words(word text,stem text);
insert into stem_words(word,stem) values ('teaching','teach') ,('teaches','teach')

--stems words - teach vs teaches , uppercase vs lowercase
drop table docs_gin cascade;
CREATE TABLE docs_gin (
  keyword TEXT,
  doc_id INTEGER REFERENCES docs(id) ON DELETE CASCADE
);

insert into docs_gin(doc_id,keyword)
select distinct A.id,coalesce(c.stem,A.keyword)
from 
(select distinct docs.id,unnest(string_to_array(lower(doc),' ')) as keyword
from docs
)A
left join stop_words B on A.keyword = B.word 
left join stem_words C on A.keyword = C.word
where B.word  is null;

select coalesce((select stem from stem_words where word = lower('Teaching')),lower('teaching'))

select distinct doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (select coalesce((select stem from stem_words where word = lower('SQL')),lower('SQL')))

select distinct id,doc from docs A
join docs_gin B on A.id = B.doc_id 
where keyword in  (select coalesce((select stem from stem_words where word = lower('Teaching')),lower('teaching')))


CREATE TABLE docs01 (id SERIAL, doc TEXT, PRIMARY KEY(id));

drop table invert01 cascade;
CREATE TABLE invert01 (
  keyword TEXT,
  doc_id INTEGER REFERENCES docs01(id) ON DELETE CASCADE
);

INSERT INTO docs01 (doc) VALUES
('natural That leads to some confusion as we visit and revisit topics to'),
('try to get you to see the big picture while we are defining the tiny'),
('fragments that make up that big picture While the book is written'),
('linearly and if you are taking a course it will progress in a linear'),
('fashion dont hesitate to be very nonlinear in how you approach the'),
('material Look forwards and backwards and read with a light touch By'),
('skimming more advanced material without fully understanding the details'),
('you can get a better understanding of the why of programming By'),
('reviewing previous material and even redoing earlier exercises you will'),
('realize that you actually learned a lot of material even if the material');

insert into invert01(doc_id,keyword)
select distinct docs.id,unnest(string_to_array(lower(doc),' ')) as keyword
from docs01 docs

SELECT keyword, doc_id FROM invert01 ORDER BY keyword, doc_id LIMIT 10;

CREATE TABLE docs02 (id SERIAL, doc TEXT, PRIMARY KEY(id));

CREATE TABLE invert02 (
  keyword TEXT,
  doc_id INTEGER REFERENCES docs02(id) ON DELETE CASCADE
);

INSERT INTO docs02 (doc) VALUES
('natural That leads to some confusion as we visit and revisit topics to'),
('try to get you to see the big picture while we are defining the tiny'),
('fragments that make up that big picture While the book is written'),
('linearly and if you are taking a course it will progress in a linear'),
('fashion dont hesitate to be very nonlinear in how you approach the'),
('material Look forwards and backwards and read with a light touch By'),
('skimming more advanced material without fully understanding the details'),
('you can get a better understanding of the why of programming By'),
('reviewing previous material and even redoing earlier exercises you will'),
('realize that you actually learned a lot of material even if the material');

CREATE TABLE stop_words (word TEXT unique);

INSERT INTO stop_words (word) VALUES 
('i'), ('a'), ('about'), ('an'), ('are'), ('as'), ('at'), ('be'), 
('by'), ('com'), ('for'), ('from'), ('how'), ('in'), ('is'), ('it'), ('of'), 
('on'), ('or'), ('that'), ('the'), ('this'), ('to'), ('was'), ('what'), 
('when'), ('where'), ('who'), ('will'), ('with');


insert into invert02(doc_id,keyword)
select A.id,A.keyword  from 
(select distinct docs.id,unnest(string_to_array(lower(doc),' ')) as keyword
from docs02 docs
)A 
left join stop_words B on A.keyword = B.word
where B.word is null

SELECT keyword, doc_id FROM invert02 ORDER BY keyword, doc_id LIMIT 10;

CREATE TABLE docs (id SERIAL, doc TEXT, PRIMARY KEY(id));
INSERT INTO docs (doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');

--gin expression should match with where expression
--use _text_ops for postgres version < 11 
create index docs_gin on docs using gin(string_to_array(doc,' ') _text_ops);

--use array_ops for postgres version >= 11 
create index docs_gin on docs using gin(string_to_array(doc,' ') array_ops);

select version()

INSERT INTO docs (doc)
select 'Neon ' || generate_series(10000,20000);

--It takes time to update the indexes as we inserted multipe rows. 
explain select id,doc from docs where '{learn}' <@ string_to_array(doc,' ')

--<@ is contained within or intersection from set theory, looking for intersection between both arrays
--'{learn}' is also an array
select id,doc from docs where '{learn}' <@ string_to_array(doc,' ')


explain select id,doc from docs where '{learn}' <@ string_to_array(doc,' ')


--give the words with theirs word location --'also':2 'python':6 'sql':4 'teach':3 'usmi':1
select to_tsvector('english','USMI also teaches SQL and Python');

--stemming of queries is called conflation --'teach'
select to_tsquery('english','teaching')

--@@ is used to match,if matches return true
select to_tsquery('english','teaching') @@ to_tsvector('english','USMI also teaches SQL and Python');
select to_tsquery('english','did') @@ to_tsvector('english','USMI also teaches SQL and Python');

drop table tdocs01 cascade;
CREATE TABLE tdocs01 (id SERIAL, doc TEXT, PRIMARY KEY(id));
INSERT INTO tdocs01 (doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');

select * from tdocs01

drop index tdocs01_gin;
--creating index using gin and tsvector
create index tdocs01_gin on tdocs01 using gin(to_tsvector('english',doc));

INSERT INTO tdocs01(doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');
select * from tdocs01

--returns second row
select id,doc from tdocs01 where  to_tsvector('english',doc) @@ to_tsquery('english','learn') 

explain select id,doc from tdocs01 where to_tsvector('english',doc) @@ to_tsquery('english','learn') 

--Ts

select to_tsvector('english','This is SQL and Python and other fun teaching stuff');
select to_tsvector('english','More people should learn SQL from UMSI');
select to_tsvector('english','UMSI also teaches Python and also SQL');

--It is an array of lower case, stemmed words with stop words removed plus logical operators & = and,!= not, != or
select to_tsquery('english','teaching');
select to_tsquery('english','teaches');
select to_tsquery('english','and');
select to_tsquery('english','SQL');
select to_tsquery('english','Teach | teaches | teaching | and | the | if ');

select plainto_tsquery('english','SQL python');
select plainto_tsquery('english','Teach teaches teaching and the if');

--A phrase is words that come in order
select phraseto_tsquery('english','SQL python');

select websearch_to_tsquery('english','SQL -not python');

drop table tdocs02 cascade;
CREATE TABLE tdocs02 (id SERIAL, doc TEXT, PRIMARY KEY(id));
INSERT INTO tdocs02 (doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');

select * from tdocs02

drop index tdocs02_gist;
--creating index using gist and tsvector
create index tdocs02_gist on tdocs02 using gist(to_tsvector('english',doc));

INSERT INTO tdocs02(doc) VALUES
('This is SQL and Python and other fun teaching stuff'),
('More people should learn SQL from UMSI'),
('UMSI also teaches Python and also SQL');
select * from tdocs02

--returns second row
select id,doc from tdocs02 where  to_tsvector('english',doc) @@ to_tsquery('english','learn') 

explain select id,doc from tdocs02 where to_tsvector('english',doc) @@ to_tsquery('english','learn') 

SET enable_seqscan = off;

EXPLAIN SELECT id, doc
FROM tdocs02
WHERE to_tsvector('english', doc) @@ to_tsquery('english', 'learn');
analyze tdocs02

drop table docs03;
CREATE TABLE docs03 (id SERIAL, doc TEXT, PRIMARY KEY(id));

drop index array03
CREATE INDEX array03 ON docs03 USING gin(string_to_array(lower(doc),' '));

SELECT id, doc FROM docs03 WHERE '{understanding}' <@ string_to_array(lower(doc), ' ');

EXPLAIN SELECT id, doc FROM docs03 WHERE '{understanding}' <@ string_to_array(lower(doc), ' ');

INSERT INTO docs03 (doc) VALUES
('natural That leads to some confusion as we visit and revisit topics to'),
('try to get you to see the big picture while we are defining the tiny'),
('fragments that make up that big picture While the book is written'),
('linearly and if you are taking a course it will progress in a linear'),
('fashion dont hesitate to be very nonlinear in how you approach the'),
('material Look forwards and backwards and read with a light touch By'),
('skimming more advanced material without fully understanding the details'),
('you can get a better understanding of the why of programming By'),
('reviewing previous material and even redoing earlier exercises you will'),
('realize that you actually learned a lot of material even if the material');

SELECT id, doc FROM docs03 WHERE '{understanding}' <@ string_to_array(lower(doc), ' ');



INSERT INTO docs03 (doc) SELECT 'Neon ' || generate_series(10000,20000);

drop table docs03;
CREATE TABLE docs03 (id SERIAL, doc TEXT, PRIMARY KEY(id));


drop index fulltext03
CREATE INDEX fulltext03 ON docs03 USING gin(to_tsvector('english',doc));



INSERT INTO docs03 (doc) VALUES
('natural That leads to some confusion as we visit and revisit topics to'),
('try to get you to see the big picture while we are defining the tiny'),
('fragments that make up that big picture While the book is written'),
('linearly and if you are taking a course it will progress in a linear'),
('fashion dont hesitate to be very nonlinear in how you approach the'),
('material Look forwards and backwards and read with a light touch By'),
('skimming more advanced material without fully understanding the details'),
('you can get a better understanding of the why of programming By'),
('reviewing previous material and even redoing earlier exercises you will'),
('realize that you actually learned a lot of material even if the material');

INSERT INTO docs03 (doc) SELECT 'Neon ' || generate_series(10000,20000);


SELECT id, doc FROM docs03 WHERE to_tsquery('english', 'understanding') @@ to_tsvector('english', doc);
EXPLAIN SELECT id, doc FROM docs03 WHERE to_tsquery('english', 'understanding') @@ to_tsvector('english', doc);

select * from pythonfun;


-- The below table is laoded using python code
select count(1) from pg19337



select * from pg19337 limit 20

CREATE INDEX pg19337_gin ON pg19337 USING gin(to_tsvector('english', body));

select id,body from pg19337 where to_tsquery('english','goose') @@ to_tsvector('english', body)
limit 5

explain analyze select id,body from pg19337 where to_tsquery('english','goose') @@ to_tsvector('english', body)

select id,body from pg19337 where to_tsquery('english','tiny <-> tim') @@ to_tsvector('english', body);


select * from messages;

create index msg_gin on messages using gin(to_tsvector('english',body));

select to_tsvector('english',body)
from messages limit 1;

select to_tsquery('english','easier');
select to_tsquery('english','notifications');

select id,to_tsquery('english','neon') @@ to_tsvector('english',body) as find_ind 
from messages limit 10; -- Not found

select id,to_tsquery('english','easier') @@ to_tsvector('english',body) as find_ind 
from messages limit 10; -- Not found

select id,to_tsquery('english','notifications') @@ to_tsvector('english',body) as find_ind 
from messages limit 10;

alter table messages add column sender text;
select * from messages limit 1;
--skips till < using start paranthesis '(' and 
select headers,
substring(headers,'\nFrom: [^\n]*<([^>]*)') from messages limit 1

update messages set sender = substring(headers,'\nFrom: [^\n]*<([^>]*)')
where sender is null;

select subject,sender from messages;

--as number of rows are too less we need to enforce the system to use index rather than using seq scan.
--if Number of rows are very less system  uses seq scan as cost of index is more at that time
SET enable_seqscan = off;

explain analyze select subject, sender from messages
where to_tsquery('english','notifications') @@ to_tsvector('english',body) 
 limit 10;

explain analyze select subject, sender from messages
where to_tsquery('spanish','monday') @@ to_tsvector('spanish',body) 
 limit 10;

select to_tsquery('spanish','monday') 

select subject, sender from messages
where to_tsquery('spanish','monday') @@ to_tsvector('spanish',body) 
 limit 10;

--returns a numeric score representing how well the document matches the query.
--Higher score → more relevant
select subject, sender,ts_rank(to_tsvector('spanish',body) ,to_tsquery('spanish','monday')) as rank1
from messages
where to_tsquery('spanish','monday') @@ to_tsvector('spanish',body) 
order by rank1
 limit 10;

select subject, sender,ts_rank_cd(to_tsvector('spanish',body) ,to_tsquery('spanish','monday')) as rank1
from messages
where to_tsquery('spanish','monday') @@ to_tsvector('spanish',body) 
order by rank1
 limit 10;

--postgres sql different index and where clause operator combinations it support
select am.amname as index_method,opc.opcname as opclass_name
from pg_am am
join pg_opclass opc on am.oid = opc.opcmethod
order by index_method,opclass_name 

--Find personal and learning in the body
select id,subject, sender,body
from messages
where to_tsquery('english','personal & learning') @@ to_tsvector('english',body) 

select id,subject, sender,body
from messages
where to_tsquery('english','learning & personal') @@ to_tsvector('english',body) 

--Find personal followed by learning -- 0 results
select id,subject, sender,body
from messages
where to_tsquery('english','personal <-> learning') @@ to_tsvector('english',body)

select id,subject, sender,body
from messages
where to_tsquery('english','learning <-> personal') @@ to_tsvector('english',body)

--Find learning but not personal
select id,subject, sender,body
from messages
where to_tsquery('english','learning & ! personal') @@ to_tsvector('english',body)

--Create errors to see whether it throws error or not
select id,subject, sender,body
from messages
where to_tsquery('english','(learning & ! personal') @@ to_tsvector('english',body)

--For plain it is not syntax error but for tsquery it is syntax error
select id,subject, sender,body
from messages
where plainto_tsquery('english','(learning & ! personal') @@ to_tsvector('english',body)

--
select id,subject, sender,body
from messages
where to_tsquery('english','I <-> think') @@ to_tsvector('english',body)

--For plain it is not syntax error but for tsquery it is syntax error
select id,subject, sender,body
from messages
where phraseto_tsquery('english','I think') @@ to_tsvector('english',body)

--Find learning but not personal using operator !
select id,subject, sender,body
from messages
where to_tsquery('english',' ! personal & learning') @@ to_tsvector('english',body)

--Find learning but not personal using function websearch
select id,subject, sender,body
from messages
where websearch_to_tsquery('english',' -personal & learning') @@ to_tsvector('english',body)

SELECT line FROM pythonfun WHERE line LIKE 'Have a nice%';

CREATE TABLE pythonseq (iter INTEGER, val INTEGER);


CREATE TABLE IF NOT EXISTS jtrack (id SERIAL, body JSONB);

-- using not printable ascii characters 01 and 02 which does not exists in below file and it does not cause any issues.  
--\copy jtrack(body) from 'C:\Users\nanoi\OneDrive\Desktop\AI\POSTGRES\library.jstxt' WITH CSV QUOTE E'\x01' DELIMITER E'\x02'

select * from jtrack;

select  pg_typeof(body) from jtrack limit 1

SELECT body->>'name' as name FROM jtrack LIMIT 5;

-- Could we use parenthesis and cast to convert to text?
SELECT pg_typeof(body->'name') FROM jtrack LIMIT 1;
SELECT pg_typeof(body->'name'::text) FROM jtrack LIMIT 1;
SELECT pg_typeof(body->'name')::text FROM jtrack LIMIT 1;
SELECT pg_typeof((body->'name')::text) FROM jtrack LIMIT 1;

-- Yes we could, but why even try?
SELECT pg_typeof(body->>'name') FROM jtrack LIMIT 1;

--it gives the correct max count, we need to cast to int , as in string 99 > 100
SELECT MAX((body->>'count')::int) FROM jtrack;

SELECT body->>'name' AS name FROM jtrack ORDER BY (body->>'count')::int DESC LIMIT 5;

-- Yes you need the cast even though it is an integer in the JSON :(
SELECT pg_typeof(body->'count') FROM jtrack LIMIT 1;
SELECT pg_typeof(body->>'count') FROM jtrack LIMIT 1;

-- Look into JSON for a value
SELECT COUNT(*) FROM jtrack WHERE body->>'name' = 'Summer Nights';

-- Ask if the body contains a key/value pair
SELECT COUNT(*) FROM jtrack WHERE body @> '{"name": "Summer Nights"}';
SELECT COUNT(*) FROM jtrack WHERE body @> ('{"name": "Summer Nights"}'::jsonb);

-- Should see some with and without "favorite"
SELECT body FROM jtrack WHERE (body->'count')::int > 160 LIMIT 5;

-- Adding something to the JSONB column
UPDATE jtrack SET body = body || '{"favorite": "yes"}' WHERE (body->'count')::int > 200;



-- We have an operator to check is a tag is present
SELECT COUNT(*) FROM jtrack WHERE body ? 'favorite';

-- https://bitnine.net/blog-postgresql/postgresql-internals-jsonb-type-and-its-indexes/

-- Lets throw some bulk into the table
INSERT INTO jtrack (body) 
SELECT ('{ "type": "Neon", "series": "24 Hours of Lemons", "number": ' || generate_series(1000,5000) || '}')::jsonb;


-- Prepare three indexes...
DROP INDEX jtrack_btree;
DROP INDEX jtrack_gin;
DROP INDEX jtrack_gin_path_ops;
create index jtrack_btree on jtrack using BTREE((body->>'name'));
create index jtrack_gin on jtrack using gin(body);
create index jtrack_gin_path_ops on jtrack using gin(body jsonb_path_ops);


-- Might need to wait a little while while PostgreSQL catches up :)

-- See which query uses which index ? and @? are gin operators where as = is not gin operators
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body->>'artist' = 'Queen'; --No index is defined so uses seq scan
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body->>'name' = 'Summer Nights';  -- uses btree index
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body ? 'favorite'; -- looks for the key not key-value pair so using gin index without path_ops.
--gin index is faster and small compared to gin with ops
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body @> '{"name": "Summer Nights"}'; --uses gin index of path_ops
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body @> '{"artist": "Queen"}';
EXPLAIN SELECT COUNT(*) FROM jtrack WHERE body @> '{"name": "Folsom Prison Blues", "artist": "Johnny Cash"}'; --It checks where json body contains name and artist 

-- https://stackoverflow.com/questions/30074452/how-to-update-a-jsonb-columns-field-in-postgresql

-- Updating a numeric field in JSONB

-- Failure and then success :)
SELECT (body->'count') + 1 FROM jtrack LIMIT 1; --gives an error as jsonb type and int cannot be added
SELECT (body->'count')::int  FROM jtrack limit 1;
SELECT (body->'count')::int + 1 FROM jtrack LIMIT 1;

SELECT (body->>'count')::int FROM jtrack WHERE body->>'name' = 'Summer Nights';
SELECT ( (body->>'count')::int + 1 ) FROM jtrack WHERE body->>'name' = 'Summer Nights';

UPDATE jtrack SET body = jsonb_set(body, '{ count }', ( (body->>'count')::int + 1 )::text::jsonb )
WHERE body->>'name' = 'Summer Nights';

-- Don't want to run out of space for data or indexes
DROP TABLE IF EXISTS jtrack CASCADE;
DROP TABLE IF EXISTS docs cascade;
DROP TABLE IF EXISTS docs03 cascade;
DROP TABLE IF EXISTS tdocs02 cascade;
DROP TABLE IF EXISTS messages cascade;
DROP TABLE IF EXISTS stop_words cascade;
DROP TABLE IF EXISTS pg19337 cascade;
DROP TABLE IF EXISTS pythonfun cascade;
DROP TABLE IF EXISTS pythonseq cascade;
select * from invert01
DROP TABLE IF EXISTS invert02 cascade;
DROP TABLE IF EXISTS swapi cascade;
select * from swapi


-- Load completed...
SELECT body->>'url' FROM swapi LIMIT 1;

SELECT body->>'url' FROM swapi WHERE body @> '{"director": "George Lucas"}';
EXPLAIN SELECT body->>'url' FROM swapi WHERE body @> '{"director": "George Lucas"}';

-- Lets throw some race cars into the table to make sure PG finds indexes useful
INSERT INTO swapi (body) 
SELECT ('{ "type": "Neon", "series": "24 Hours of Lemons", "number": ' || generate_series(1000,5000) || '}')::jsonb;

CREATE INDEX swapi_gin ON swapi USING gin (body jsonb_path_ops);
EXPLAIN SELECT body->>'url' FROM swapi WHERE body @> '{"director": "George Lucas"}';

SELECT body->>'url' FROM swapi WHERE body @> '{"director": "George Lucas"}';


-- Try this ... oops - not what we meant
SELECT body->>'url' FROM swapi WHERE NOT(body @> '{"director": "George Lucas"}'::jsonb);

-- We can fix that NOT bit with a clever WHERE clause...
SELECT body->>'url' FROM swapi WHERE body->>'url' LIKE 'https://swapi.dev/api/films/%';
EXPLAIN SELECT body->>'url' FROM swapi WHERE body->>'url' LIKE 'https://swapi.dev/api/films/%';

-- We can do a sequential scan
SELECT body->>'url' FROM swapi WHERE NOT(body @> '{"director": "George Lucas"}'::jsonb) AND 
body->>'url' LIKE 'https://swapi.dev/api/films/%';

SELECT body->>'url', body->>'name' FROM swapi LIMIT 10;

SELECT body->>'url', body->>'name' FROM swapi 
WHERE body->>'url' LIKE 'https://swapi.dev/api/people/%' LIMIT 10;

SELECT body->>'url', body->>'name' FROM swapi 
WHERE body->>'url' LIKE 'https://swapi.dev/api/species/%' LIMIT 10;

-- LIKE makes a sequential scan
EXPLAIN SELECT body->>'url', body->>'name' FROM swapi 
WHERE body->>'url' LIKE 'https://swapi.dev/api/species/%' LIMIT 10;

-- Lets augment the JSON and add a "type" field using Regular Expressions

-- https://stackoverflow.com/questions/13615760/add-element-to-json-object-in-postgres

SELECT substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') FROM swapi LIMIT 1;
SELECT distinct substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') FROM swapi LIMIT 10;

SELECT ('{"type": "' || substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') || '" }')
FROM swapi LIMIT 1;
SELECT ('{"type": "' || substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') || '" }')::jsonb
FROM swapi LIMIT 1;

-- Merge new json back into the body
SELECT body || ('{"type": "' || substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') || '" }')::jsonb
FROM swapi LIMIT 100;

-- Add the type field to all the records
UPDATE swapi SWT SET body = body || 
('{"type": "' || substring(body->>'url', 'https://swapi.dev/api/([a-z]+)/') || '" }')::jsonb
WHERE body->>'url' LIKE 'https://swapi.dev/api/%';

SELECT body->>'url', body->>'name' FROM swapi WHERE body @> '{"type": "species"}'  LIMIT 10;

EXPLAIN SELECT body->>'url', body->>'name' FROM swapi WHERE body @> '{"type": "species"}'  LIMIT 10;

-- The payoff
SELECT url FROM swapi WHERE body @> '{"type": "films"}' AND (body @> '{"director": "George Lucas"}');
EXPLAIN SELECT url FROM swapi WHERE body @> '{"type": "films"}' AND (body @> '{"director": "George Lucas"}');

SELECT url FROM swapi WHERE body @> '{"type": "films"}' AND NOT(body @> '{"director": "George Lucas"}');
EXPLAIN SELECT url FROM swapi WHERE body @> '{"type": "films"}' AND NOT(body @> '{"director": "George Lucas"}');

drop table if exists pokeapi cascade;

select * from pokeapi;


