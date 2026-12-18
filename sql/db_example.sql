CREATE DATABASE db_example;
USE db_example;

CREATE TABLE tbl_member(
	memNo			int				auto_increment,
    memId			varchar(20)		unique 		not null,
    memPw			varchar(20)		not null,
    memMail			varchar(50)		not null,
    memRegdate		timestamp		default		current_timestamp,
	primary key(memNo)
);

desc tbl_member;

SELECT * FROM tbl_member;


