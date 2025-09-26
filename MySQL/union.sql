/*
	유니온(union)
    - 합집합을 나타내는 연산자로 중복된 값을 제거함
    - 서로 같은 종류의 테이블(컬럼이 같아야 함)에서만 적용이 가능
    select 컬럼1, 컬럼2 ... from 테이블1 union select 컬럼1, 컬럼2 ... from 테이블2
*/
use nodejs;
select * from words;

create table words_new (
	eng varchar(50) primary key,
    kor varchar(50) not null,
    lev int default 1,
    regdate datetime default now()
);

insert into words_new values('avocado','아보카도', 2, now());
insert into words_new values('pineapple','파인애플', 1, now());
insert into words_new values('peach','복숭아', 2, now());
select * from words_new;

select eng, kor, lev from words union select eng, kor, lev from words_new;

# words_new에 words에 있는 중복데이터를 삽입
insert into words_new values("cherry", "체리", 2, now());
# 날짜/시간 컬럼은 각 데이터마다 유일하기 때문에 중복 데이터로 취급하지 않는다.
select eng, kor, lev, regdate from words union select eng, kor, lev, regdate from words_new; -- 주의!
# 중복데이터를 제거하지 않음
select eng, kor, lev from words union all select eng, kor, lev from words_new;
