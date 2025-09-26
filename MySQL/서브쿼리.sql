/*
	서브쿼리(subQuery)
    - 다른 쿼리 내부에 포함되어 있는 select문을 의미
    - 서브쿼리를 포함하고 있는 쿼리를 외부쿼리라고 부르고, 서브쿼리는 내부쿼리라고 부름
    - 서브쿼리는 괄호()를 사용해서 표현
    - select, where, from, having 문장 등에서 사용할 수 있음
    
*/
create table product(
	code varchar(5) not null,
    name varchar(20) not null,
    datail varchar(1000),
    price int default 0,
    regdate datetime default now()
);
select * from product;
insert into product values ('00001', '맥북에어', '가벼움', '1500000', now());
insert into product values ('00002', '자동차', '연비짱', '10000000', now());
insert into product values ('00003', '반포자이', '매우비싸', '100000000', now());
insert into product values ('00004', '현익빌딩3F', '더비싸', '1000000000', now());
insert into product values ('00005', '경비행기', '잘날아', '15000000000', now());

# 상품코드가 '00003'의 가격보다 크거나 같은 가격을 가지고 있는 상품의 정보를 모두 출력
select price from product where code = 00003;
select * from product where price = 100000000;
select * from product where price >= (select price from product where code = 00003);

# product테이블에서 가장 비싼 상품에 대한 모든 정보를 출력
select * from product order by price desc limit 1;
select * from product where price = (select max(price) from product);

# product 테이블에 모든 데이터를 출력
# 단, 파생 컬럼을 만듦(가장 비싼 상품의 가격)
# code, name, price, '가장 비싼 상품의 가격'
select code, name, price, '가장 비싼 상품의 가격' from product;
select code, name, price, (SELECT MAX(price) FROM product) as "가장 비싼 상품의 가격" from product;

create table orders (
	no int auto_increment primary key,
    idx int not null,
    product_code varchar(5) not null,
    product_cnt int default 0,
    regdate datetime default now(),
    foreign key(idx) references member(idx)
);

insert ignore into orders (idx, product_code, product_cnt) values (1, '00003', 1);
insert into orders (idx, product_code, product_cnt) values (2, '00004', 1);
insert into orders (idx, product_code, product_cnt) values (1, '00005', 1);
insert into orders (idx, product_code, product_cnt) values (5, '00003', 1);
select * from orders;

SELECT code, COUNT(*) 
FROM product 
GROUP BY code 
HAVING COUNT(*) > 1;

DELETE FROM product
WHERE code = '00003'
LIMIT 1;

# product 테이블에 기본키 추가하기
alter table product add primary key(code);
# orders 테이블에 외래키 추가하기
alter table orders add foreign key (product_code) references product(code) on update cascade on delete cascade;

select * from member;
select * from product;
select * from orders;

# 상품을 최소 2번이상 구입한 횟수가 있는 회원의 아이디와 이름, 성별을 출력
select userid, name, gender from member where idx in (select idx from orders group by idx having count(idx) >= 2);

select idx, count(idx) from orders group by idx;  -- 각 회원 당 구입 횟수
select idx, count(idx) from orders group by idx having count(idx) >= 2;  

# 데이터 복사하기
create table orders_new (
	no int auto_increment primary key,
    idx int not null,
    product_code varchar(5) not null,
    product_cnt int default 0,
    regdate datetime default now(),
    foreign key(idx) references member(idx)
);

select * from orders;
insert into orders_new(select * from orders);
select * from orders_new;

create table orders_new_new(select * from orders);
select * from orders_new_new;