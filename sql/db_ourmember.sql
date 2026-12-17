create database db_ourmember;
use db_ourmember;

-- windows 대소문자 구분 안함
-- linux 대소문자 구분 함
-- maxOS ㅈ랄맞음(하는 경우도 있고 안하는 경우도 있음)

create table tbl_member(	   		-- 자동 부여
	memNo			int				auto_increment,
    memId			varchar(20)		unique		not null,
    memPw			varchar(20)		not null,
    memMail			varchar(50)		not null,
    memRegdate		timestamp		default current_timestamp,
    primary key(memNo)
);

desc tbl_member;

-- Create
insert into tbl_member(memId, memPw, memMail)
values('gildong', '1234', 'gildong@gmail.com');


-- Read
select * from tbl_member;


-- Delete
delete from tbl_member where memNo > 0;






