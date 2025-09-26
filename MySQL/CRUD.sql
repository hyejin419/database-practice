/*
CRUD (Create Read Update Delete)

데이터 삽입(insert)
1. insert into 테이블명 values (값1, 값2, 값3...)
- 테이블의 컬럼수와 값 입력 개수가 같아야 함
2. insert into 테이블명 (필드명1, 필드명2...) values (값1, 값2...)
- 입력 필드와 입력 값의 순서와 개수가 같아야 함.
*/

create table words (
	eng varchar(50) primary key,
    kor varchar(50) not null,
    lev int default 1,
    regdate datetime default now()
);

desc words;

insert into words values ('apple', '사과', 1, now());
select * from words;
-- insert into words values ('apple', '사과', 1, now()); 중복 삽입
-- insert into words values ('banana', '바나나'); 테이블의 전체 컬럼을 입력해야 함
insert into words values ('banana', '바나나', null, null); -- 널값이 삽입됨
select * from words;
insert into words (eng, kor, lev, regdate) values ('orange', '오렌지', 1, now());
select * from words;
insert into words (eng, kor) values ('cherry', '체리');
select * from words;
-- insert into words (eng) values ('avocado'); kor가 not null로 설정됨

/*
	데이터 삭제(delete)
    1. delete from 테이블명
    2. delete from 테이블명 where 조건식
    
*/
select * from words;
delete from words where eng='banana';
delete from words;
-- safe 모드 해제 
set sql_safe_updates = 0; -- 일시적인 방법



select * from member;

insert into member (userid, userpw, name, hp, email, gender, ssn1, ssn2, zipcode, address1, address2, address3) values
('apple', '1111', '김사과', '010-1111-1111', 'apple@apple.com', '여자', '001011', '4068518', '06774', '서울 서초구 강남대로 27', 'AT센터', '(양재동)');
insert into member (userid, userpw, name, hp, email, gender, ssn1, ssn2, zipcode, address1, address2, address3) values
('banana', '2222', '반하나', '010-2222-2222', 'banana@banana.com', '여자', '950101', '4068518', '12345', '서울 서초구 방배동 27', '111', '(방배동)');
insert into member (userid, userpw, name, hp, email, gender, ssn1, ssn2, zipcode, address1, address2, address3) values
('orange', '3333', '오렌지', '010-3333-3333', 'orange@orange.com', '남자', '910202', '4068518', '06774', '서울 강남구 역삼동 27', '2222', '(역삼동)');
insert into member (userid, userpw, name, hp, email, gender, ssn1, ssn2, zipcode, address1, address2, address3) values
('melon', '4444', '이메론', '010-4444-4444', 'melon@melon.com', '남자', '881111', '4068518', '06774', '서울 강남구 논현동 27', '3333', '(논현동)');
insert into member (userid, userpw, name, hp, email, gender, ssn1, ssn2, zipcode, address1, address2, address3) values
('cherry', '5555', '채리', '010-5555-5555', 'cherry@cherry.com', '여자', '990808', '4068518', '06774', '서울 동작구 사당동 27', '4444', '(사당동)');

-- 모든 유저 중에서 성별이 여성인 유저만 point를 100 추가
update member set point = point + 100 where gender="여자"


/*
	데이터 검색 (select)
*/

select 100;
select 100 + 50;
select 100 + 50 as 덧셈;
select 100 + 50 as '덧셈 연산';
select '';  # 비어있는 데이터
select null;  # 데이터 無 
select 100 + '' ;
select 100 + null;  # null과의 연산은 무조건 null

select * from words; # 실무에서는 * 대신 명시해줘라. (속도가 느려지므로)
select eng, kor, lev, regdate from words;
select eng from words;
select kor, lev, eng from words;

/*
	MySQL의 연산자
    1. 산술: +, -, *, /, mod(나머지) / div(몫)
    2. 비교: =, <, >, <=, >=, <>(같지 않다)
    3. 대입: =
    4. 논리: and, or, not, xor
    5. 기타
		is: 양쪽의 피연산자가 모두 같으면 true, 아니면 false
        between A and B: A 보다 크거나 같고, B보다 작거나 같으면 True, 아니면 False
        in: 매개변수로 전달된 리스트에 값이 존재하면 True, 아니면 False
        like: 패턴으로 문자열을 검색하여 값이 존재하면 True, 아니면 False
*/

# 아이디가 'apple'인 유저의 아이디, 이름, 성별을 출력
select userid, name, gender from member where userid = 'apple';
# 포인트가 200이상인 유저의 아이디, 이름, 포인트 출력
select userid, name, point from member where point >= 200;
select userid, name, point from member where point between 200 and 1000;

# 로그인
select userid from member where userid = 'apple' and userpw = '1111' ;-- 로그인 성공
select userid from member where userid = 'apple' and userpw = '2222'; -- 로그인 실패

# 아이디가 apple, orange, melon인 유저의 모든 컬럼 출력
select * from member where userid in ('apple', 'orange', 'melon');

# 아이디가 a로  시작하는 유저의 모든 컴럼 출력
select * from member member where userid like 'a%';
# 아이디가 a로  끝나는 유저의 모든 컴럼 출력
select * from member member where userid like '%a';
# 아이디가 a로  포함하는 유저의 모든 컴럼 출력
select * from member member where userid like '%a%';

# words테이블에서 lev이 null인 데이터 출력
select * from words where lev is null;
select * from words where lev is not null;

# 유저 테이블에서 가입순으로 오름차순 정렬하여 모든 칼럼 출력
select * from member order by regdate; # 오름차순 asc, 내림차순 desc

# 유저 테이블에서 포인트로 내림차순 정렬하고 포인트가 같다면 가입순으로 오름차순
select * from member order by point desc, regdate asc;

# 일부 로우만 출력
# [limit 가져올 로우의 개수], [limit 시작로우(인덱스), 가져올 로우의 개수]
select * from member;
select * from member limit 3;
select * from member limit 2,2;

# 유저 테이블에서 포인트 순으로 내림차순하고 포인트가 같다면 가입순으로 오름차순 한 뒤, top3 출력
select * from member order by point desc, regdate asc limit 3;

# 그룹
use nodejs;
select * from member;
# select 그룹을 맺은 컬럼 또는 집계함수 from 테이블 group by 컬럼
# select 그룹을 맺은 컬럼 또는 집계함수 from 테이블 group by 컬럼 having (그룹에 대한)조건
# 집계함수: count(), sum(), avg(), min(), max()
select gender from member group by gender;
select gender, count(idx) from member group by gender;  -- 널값이 없는 primary key를 넣어주는 것이 좋다.
# 집계함수에서 컬럼을 선택할 때 primary key 제약 조건이 있는 컬럼을 선택하는 것을 추천
select gender, count(idx) from member group by gender having gender = '여자';
select gender, count(idx) from member group by gender having count(idx) >= 3;
select gender, count(idx) as cnt from member group by gender having cnt >= 3;   -- alias

# 유저 테이블에서 포인트가 50이상인 유저 중에서 성별로 그룹을 나눠 각 그룹의 포인트 평균을 구하고 평균의 포인트가 100이상인 성별
# 단, 성별이 남, 여 모두 출력된다면 포인트가 높은 성별을 우선으로 출력
select gender, avg(point) as avg from member where point >= 50 group by gender having avg >= 100 order by avg desc;

