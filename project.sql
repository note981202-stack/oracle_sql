create table board (    -- 2화면에 떠야 할 것들
    bno        number primary key,
    title      varchar2(100) not null,
    content    varchar2(4000),
    writer     varchar2(50) not null,
    regdate    date default sysdate
);

--이거 다시봐봐--alter table board modify (member_ID VARCHAR2(50) NOT NULL); 
-- 멤버가 글 작성하면 게시글에 뜨는 역할

insert into board (bno, title, content, writer, regdate) -- 게시판 열면 뜨는 정보들
values            (1, '테스트 중입니다', '게시글 작성부분입니다', '홍길동', sysdate);

insert into board (bno, title, content, writer, regdate) -- 게시판 열면 뜨는 정보들
values            (2, '기능 구현 중입니다', '게시글을 작성하면 이렇게 보입니다', '임꺽정', sysdate);

select *
from board;

delete from board
where bno = 15;


--회원정보 테이블----------------------------------------------------
create table member (
    member_ID       varchar2(50) primary key,
    password        VARCHAR2(30) not null,
    name            VARCHAR2(10) not null,
--    email           varchar2(100) unique, 
    regdate date DEFAULT sysdate --회원가입 날짜를 의미함
);

insert into member (member_id, password, name, email, regdate)
values             ('1111', '1111', '김철수', '', sysdate);

insert into member (member_id, password, name, email, regdate)
values             ('2222', '2222', '이유리', '', sysdate);

select *
from member;

