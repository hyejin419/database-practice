# 데이터베이스 확인하기
show databases;

# 데이터베이스 생성하기
create database nodejs;

/*
	테이블
    데이터를 행(로우, 레코드)과 열(컬럼, 필드)로 스키마에 따라 저장할 수 있는 구조
	스키마: 데이터베이스의 구조와 제약조건에 관한 명세를 기술한 집합
    
    create table 테이블명 (
		필드명1 데이터타입 제약조건,
        필드명2 데이터타입 제약조건,
        ...
    )
    
    참조: https://wikidocs.net/226199
    
    데이터 타입
    1. 숫자형
    정수: TINYINT, SMALLINT, MEDIUMINT, INT, BIGINT (실수가 아닌 소수점이 없는 수)
	실수: FLOAT, DOUBLE, DECIMAL
    2. 문자형
    CHAR, VARCHAR(최대 65535byte), BINARY, VARBINARY, TEXT
    3. 날짜형
    DATE, TIME, DATETIME, TIMESTAMP, YEAR
    
    제약 조건
    데이터의 무결성을 지키기 위해 데이터를 입력받을 때 실행되는 검사 규칙
    1. not null: null 값을 허용하지 않음
    2. unique: 중복값을 허용하지 않음. null은 허용
    3. default: null값을 삽입할 때 기본이 되는 값 설정
    4. primary key: 
		- null값을 허용하지 않음
		- 중복값을 허용하지 않음
        - 테이블에 단 하나만 설정 가능
        - 참조키와 쌍으로 연결
        - 인덱싱 설정 가능
	5. foreign key: 기본키와 쌍으로 연결할 때 사용
*/

# DB 선택하기
use nodejs;

# 테이블 만들기
create table member (
	idx int auto_increment primary key,  /*idx(컬럼명)가 1씩 자동 증가*/
	userid varchar(20) unique not null,
    userpw varchar(20) not null,
    name varchar(20) not null,
    hp varchar(20) not null,
    email varchar(50) not null,
    gender varchar(10) not null,
    ssn1 char(6) not null,
    ssn2 char(7) not null,
    zipcode char(5),
    address1 varchar(100),
    address2 varchar(100),
    address3 varchar(100),
    regdate datetime default now(),
    point int default 1000
);

# 테이블 확인하기
desc member;

# 테이블 삭제하기
drop table member;

# 필드 삭제하기
alter table member drop point;

# 필드 추가하기
alter table member add point int default 1000;

# 필드 수정하기
alter table member modify column point int default 100;

use nodejs;

/*
데이터 수정(update)
1. update 테이블명 set 필드명1 = 값1, 필드명2 = 값2 ...
2. update 테이블명 set 필드명1 = 값1, 필드명2 = 값2 ... where 조건식
*/
update words set lev=2;
update words set lev=1 where eng='apple';


create table signup (
	id varchar(50) primary key,
    pw varchar(50) not null,
    re_pw varchar(50) not null,
    name varchar(10) not null,
    ph
    email
    gender
    idnumber
    postnumber
    address
    address2
    ref
);

desc words;

;