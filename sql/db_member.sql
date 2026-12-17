-- 데이터베이스 생성
create database db_member;

-- 데이터베이스 활성화
use db_member;

-- 테이블 생성 (그릇 만들기)
create table tbl_member(
	memId		varchar(20)		unique		not null, -- 문자열 / 데이터 무결성
    memPw		varchar(50)		not null,
    memName		varchar(50)		not null,
    memAge		int,		   -- 정수
    memAddr		varchar(50)
);

-- 테이블 명세서 보기
desc tbl_member;

-- 현재 데이터베이스에 있는 모든 테이블 목록 보기
show tables;

-- 현재 서버에 있는 모든 데이터베이스 목록 보기
show databases;

-- CRUD
-- Create (생성)
insert into tbl_member(memId, memPw, memName) values("gildong", "1234", "Hong Gildong");
insert into tbl_member(memId, memPw, memName) values("chanho", "5678", "Park Chanho");
insert into tbl_member(memId, memPw, memName) values("saeri", "9012", "Park Saeri");


-- Read (조회)
select * from tbl_member;
select * from tbl_member where memId = 'saeri' AND memPw = '9012';


-- update (수정)
-- update tbl_member set memPw = '0000'; -- 이러면 전체 멤버 비밀번호를 다 바꿔버림 (조짐)
update tbl_member set memPw = '0000' where memId = 'gildong';


-- delete (삭제)
-- delete from tbl_member; -- 이래도 전체 멤버를 삭제함
delete from tbl_member where memId = 'gildong';


-- alter (컬럼"열" 추가)
alter table tbl_member add column memRegDate datetime;
alter table tbl_member add column memModDate datetime;


-- alter (컬럼"열" 삭제)
alter table tbl_member drop column memModDate;


-- alter (컬럼"열" 이름, 데이터타입 변경) -> memAdd varchar(100)
alter table tbl_member change column memAddr memAdd varchar(100);


-- 테이블 삭제
drop table tbl_member;

-- -------------------------------------------------------------------------


