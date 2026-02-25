\# (represents logged in as super user)

\\l will list the databases in the user account postgres.



SELECT datname FROM pg\_database;



postgres database maintains the metadata information about the entire account.



\\du will list the roles

\\dt will list the tables(relations)

\\d tablename will describe the table(relation)

\\d+ tablename will list the columns in the table(relation)

\\q; will let you quit from the particular session



CREATE USER asingi with password 'asingi123';

CREATE DATABASE Dbtest with owner 'asingi';



It did not let me sign in after adding user

psql -U asingi -d Dbtest -- failed



1.--verify C:/Program Files/PostgreSQL/17/data/pg\_hba.conf as below with either of algorithm been used:

local   all   all   md5

local   all   all   scram-sha-256



2\. --verify C:/Program Files/PostgreSQL/17/data/postgresql.conf

\#password\_encryption = scram-sha-256



\#logged in as super user again



3\. ALTER USER asingi with PASSWORD 'asingi123'

   GRANT ALL PRIVILEGES ON DATABASE dbtest TO asingi;



4\. verify the data is as per the above configuration files.

 	SHOW password\_encryption;

 	SHOW port;

 	SHOW listen\_addresses;

 	SELECT type, database, user\_name, address, auth\_method, error FROM pg\_hba\_file\_rules;



**psql -U asingi -d dbtest -W (-W  forces the windows to prompt password)**

**-worked after I added -W as my system did not prompt me to provide the password.**

only postgres has permissions to create databases



--sample for creating roles

CREATE ROLE nano LOGIN PASSWORD 'mypassword';

CREATE ROLE admin SUPERUSER LOGIN PASSWORD 'secret';

CREATE ROLE db\_creator CREATEDB LOGIN PASSWORD 'pass123';





Host:     pg.pg4e.com

Port:     5432

Database: pg4e\_fc0baeaede

User:     pg4e\_fc0baeaede

Password: pg4e\_p\_3b46827ce756a3b (hide/show copy)



psql -h pg.pg4e.com -p 5432 -U pg4e\_fc0baeaede pg4e\_fc0baeaede



in pythonanyhere (bash) use control-v to paste



\\i lesson1.sql will run the query inside the lesson1.sql and provide the results back. interpreter



CREATE TABLES ages(name varchar(128), age integer);

DELETE FROM TABLES; -- to ensure no records exists prior to inserting data. Similar to truncate table(TRUNCATE TABLE ages)

DROP TABLE ages;

UPDATE tablename set columnname = '' where ; if where clause is skipped it will update all the rows.

select \* from tablename offset 1 limit 5( offset indicates how many records to be skipped -limit will fetch number of rows.



CREATE TABLE pg4e\_debug (

  id SERIAL,

  query VARCHAR(4096),

  result VARCHAR(4096),

  created\_at TIMESTAMP DEFAULT CURRENT\_TIMESTAMP,

  PRIMARY KEY(id)

);



CREATE TABLE pg4e\_result (

  id SERIAL,

  link\_id INTEGER UNIQUE,

  score FLOAT,

  title VARCHAR(4096),

  note VARCHAR(4096),

  debug\_log VARCHAR(8192),

  created\_at TIMESTAMP DEFAULT CURRENT\_TIMESTAMP,

  updated\_at TIMESTAMP

);



**Datatypes in postgres sql**

text fields (small and large)

binary fields(small and large)

numeric fields

AUTO\_INCREMENT fields



**string fields - Character set(less than 127 bits means a byte(ASCII))**

understand character sets and are indexable for searching

1.CHAR(n) allocates the entire space of N bytes(faster for small string when length is known). example .GUID and hash keys where it is fixed length

2.VARCHAR(n) allocates the varaiable amount of space depending on data length



Text fields

have a character set - paragraphs or HTML pages - TEXT varying length

Not used with indexing or sorting - used in like clause knowing it causes full table scan



For example  in a blog post or comments or even web pages that we are sorting as we need to read web pages



**Binary types :**

Character = 8- 32 bits of information depending on character set

Byte = 8 bits of information

BYTEA(n) up to 255 Bytes

small images - data

Not indexed or sorted



**Integer numbers :**

Small int (-32768, 32678)

integer(2Billion)

bigint(10^18)



**Floating point columns :**

REal(32bit) - 7 digits (weather) , double precision(64bit) - 14 digits (stars smash into each other), numeric(digits,scale) - money

REAL and DOUBLE are not good for money as it does not represent accurate numbers where denominator is more than 2 digits.



**Dates:**

Timestamp - 64 bits, Date , time, function now()



select \* from ages



create table users (name varchar(128),email varchar(128));



drop table automagic ;



CREATE TABLE automagic (id SERIAL,name VARCHAR(32) NOT NULL,height FLOAT NOT NULL, PRIMARY KEY(ID))



--Linux commands works in pythoneverywhere

wget https://www.pg4e.com/tools/sql/library.csv

curl -O https://www.pg4e.com/tools/sql/library.csv



--Windows command

wget https://www.pg4e.com/tools/sql/library.csv -OutFile library.csv





CREATE TABLE track\_raw

 (title TEXT, artist TEXT, album TEXT,

  count INTEGER, rating INTEGER, len INTEGER);





\\copy track\_raw(title,artist,album,count,rating,len) FROM 'library.csv' WITH DELIMITER ',' CSV;



pg4e\_fc0baeaede=> \\q

22:18 ~/folder $ wget https://www.pg4e.com/tools/sql/library.csv

--2026-02-06 22:18:07--  https://www.pg4e.com/tools/sql/library.csv

Resolving proxy.server (proxy.server)... 10.0.4.237

Connecting to proxy.server (proxy.server)|10.0.4.237|:3128... connected.

Proxy request sent, awaiting response... 200 OK

Length: 19495 (19K) \[text/csv]

Saving to: ‘library.csv’

library.csv                                    100%\[==================================================================================================>]  19.04K  --.-KB/s    in 0.05s

2026-02-06 22:18:07 (355 KB/s) - ‘library.csv’ saved \[19495/19495]

22:18 ~/folder $ psql -h pg.pg4e.com -p 5432 -U pg4e\_fc0baeaede pg4e\_fc0baeaede

Password for user pg4e\_fc0baeaede:

psql (16.6 (Ubuntu 16.6-1.pgdg22.04+1), server 11.7 (Ubuntu 11.7-2.pgdg18.04+1))

SSL connection (protocol: TLSv1.3, cipher: TLS\_AES\_256\_GCM\_SHA384, compression: off)

Type "help" for help.

pg4e\_fc0baeaede=> \\copy track\_raw(title,artist,album,count,rating,len) FROM 'library.csv' WITH DELIMITER ',' CSV;





First, don't replicate string data. Reference the data, point at data. It's a form of compression. Then use integer keys for your primary keys and for your references and put that primary key in each column



1NF :

1. It cannot hold multiple values like two phone numbers, one row will have one number

2\. No repeating group or arrays

3\. Each row is unique

2NF : a non-key column must be dependent on entire composite primary key

It applies only when primary key has multiple columns

3NF : a non-key column should be dependent on primary key

For example, empId(PK),deptID,DeptName(deptName is not dependent on empId).



Delete on cascade(when a primary key is deleted, the references of these primary keysS is also deleted in other tables)

Delete on restrict(when a primary key is deleted, as references exists in other tables, do not allow it to be deleted)

Delete set null( when  primary key is deleted, references of that column in other table is set to null)





Host:     pg.pg4e.com

Port:     5432

Database: pg4e\_fca453e78c

User:     pg4e\_fca453e78c

Password:  (hide/show copy) pg4e\_p\_47ad9d79a4d0075





psql -h pg.pg4e.com -p 5432 -U pg4e\_fca453e78c pg4e\_fca453e78c -W



show server\_encoding;



--Hash puzzle using addition and multiplication



while True:

    txt = input("Enter a string: ")

    if len(txt) < 1 : break



    hv = 0

    pos = 0

    for let in txt:

        pos = ( pos % 3 ) + 1

        hv = (hv + (pos \* ord(let))) % 1000000

        print(let, pos, ord(let), hv)



    print(hv, txt)



--ABCDE, BCBDE will match



regular expressions(grep - global regular expression print)



^ -- Matches the beginning of a line

$ -- Matches the end of the line

. -- Matches any character \* -- Repeats a character Zero or more times

\*?	-- Repeats a character Zero or more times(non-greedy) , + -- Repeats a character One or more times

+? --Repeats a character One or more times(non-greedy)

\[aeiou] - Matches a single character in the listed set

\[^xyz] - Matches a single character not in the listed set

\[a-zA-Z0-9] - The set of characters include a range

( - indicates where string extraction is to start

) - Indicates where string extraction is to end





Where clause operators

~ Matches

~\* Matches case insensitive

!~ Does not match

!~\* Does not match case insensitive



psql -h pg.pg4e.com -p 5432 -U readonly readonly

secret\_pg4e



Host:     pg.pg4e.com 

Port:     5432 

Database: pg4e\_31ee64fea2 

User:     pg4e\_31ee64fea2 

Password: pg4e\_p\_1898c0b0a2427f8 (hide/show copy) 





psql -h pg.pg4e.com -p 5432 -U pg4e\_31ee64fea2 pg4e\_31ee64fea2





I will adopt a multi‑master architecture where the workload is distributed across several master nodes instead of relying on a single primary database. Each master will own a specific subset of tables, and the distribution will be based on the operational load, access patterns, and conflict likelihood of those tables.

The goal is to ensure that no single master becomes a bottleneck and that high‑traffic operations are spread intelligently across the cluster.

This follows the same principle we used earlier when we separated non‑locking operations (which could safely be offloaded to replicas) from locking or write‑intensive operations (which had to be routed to the primary). In the same way, the multi‑master design divides responsibility so that each master handles the tables best suited to its workload profile

 

I will adopt the multi master approach where the workload is distributed among the multiple nodes instead of relying on a single master database. each master will own it owns subset of tables and all operations related to these tables will be sent to that master. Distribution will be based on the operational load , access patterns and avoid conflicts. This also avoid sync between the Masters.  

This follows the same principle we used earlier when we separated non‑locking operations (which could safely be offloaded to replicas) from locking or write‑intensive operations (which had to be routed to the primary). In the same way, the multi‑master design divides responsibility so that each master handles the tables best suited to its workload profile

I will maintain a dictionary with master info and table information . when we fill a form where customer info, license info and insurance info needs to be submitted, each is saved along with its key in its appropriate master table. 

