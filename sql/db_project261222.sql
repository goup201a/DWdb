create database db_project261222;
use db_project261222;

create table members (
	memNo	int		auto_increment,		
    memId	varchar(20)		unique		not null,
    memPw	varchar(255)		not null, -- 해쉬 처리시 문자열이 길어질 수 있으니 저장공간 확보
    memMail	varchar(50)		not null,
    memNickName	varchar(8)	not null,
    memRegDate	timestamp	default current_timestamp,
    primary key(memNo)
);

ALTER TABLE members MODIFY memPw VARCHAR(250) NOT NULL;

desc members;

create table memos (
	memoNo		int		auto_increment,
    memNo		int		not null, 
	memoContent	varchar(1000)	not null,
    memoRegDate	timestamp	default current_timestamp,
    primary key(memoNo),
    -- 회원 테이블에 존재하는 회원 번호만 참조 가능
    foreign key (memNo) references members(memNo) 
    -- 부모 테이블의 회원 데이터 삭제 시 해당 회원의 메모도 같이 삭제
    ON DELETE CASCADE
);

desc memos;

select * from members;

-- 더미 데이터
INSERT INTO members (memId, memPw, memMail, memNickName)
VALUES
('chloe0401', 'ChloeLove123!', 'chloe@example.com', '클로이'),
('warrior01', 'Test1234!', 'warrior01@example.com', '전사'),
('mage0001', 'Test1234!', 'mage0001@example.com', '마법사'),
('archer01', 'Test1234!', 'archer01@example.com', '궁수'),
('healer01', 'Test1234!', 'healer01@example.com', '힐러'),
('knight01', 'Test1234!', 'knight01@example.com', '기사'),
('rogue001', 'Test1234!', 'rogue001@example.com', '도적'),
('dragon01', 'Test1234!', 'dragon01@example.com', '드래곤'),
('slime001', 'Test1234!', 'slime001@example.com', '슬라임'),
('boss0001', 'Test1234!', 'boss0001@example.com', '최종보스');
