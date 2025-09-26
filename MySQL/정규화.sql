/*
	정규화(Normalization)
    - 데이터 중복을 줄이고, 이상 현상을 방지하기 위해 테이블 구조를 체계적으로 분해하는 과정
    - 이상 현상
		-- 삽입 이상: 어떤 정보를 추가할 수 없는 문제
        -- 수정 이상: 정보를 수정할 때 여러 곳을 고쳐야 하는 문제
        -- 삭제 이상: 데이터를 삭제할 때 의도치 않은 정보도 함께 사라지는 문제
        
        제1정규형(1NF): 모든 컬럼은 원자값을 가져야 한다.
        취미: 게임, 등산 (X 복수값X, 하나의 셀에는 하나의 값만 가져야..)
        
        제2정규형(2NF): 기본키의 "일부"에만 의존하는 컬럼을 없애야 한다.
        "학번, 이름, 과목, 교수"가 존재하는 테이블에서 "학번"과 "이름"은 중복됨. 따라서 "이름"컬럼은 삭제해야 함.
        
        제3졍규형(3NF): 기본키가 아닌 속성끼리도 서로 종속되면 안 됨. (이행 함수 종속 제거)
        
        제4정규화(4NF): 실무에 따라 정규형을 모두 지킬 수 없을 때 사용.
    
*/

use nodejs;
select * from member;

create table profile (
	idx int not null,
	height double, 
    weight double,
    mbti varchar(10),
    foreign key (idx) references member(idx)   -- 참조키
);
select * from profile;
insert into profile values (1, 160, 50, 'ISTJ');
insert into profile values (3, 170, 70, 'ESTP');
insert into profile values (5, 155,  60, 'ISFJ');
# insert into profile values (6, 180, 80, 'ISTJ'); -- 삽입 실패(외래키 제약조건)



/*
	조인(join)
    - 정규화에 의해 분해한 테이블의 데이터를 합치는 방법
    
	select 컬럼1, 컬럼2 ... from 테이블1 [inner, left, right] join 테이블2 on table1. 컬럼 = 테이블2. 컬럼
    
    inner: 두 테이블간의 교집합
    left/right: 두 테이블이 조인될 때 왼쪽(기본키) 또는 오른쪽(외래키) 기준으로 데이터를 모두 출력
    

*/
# inner join
select member.idx, userid, name, gender, mbti from member inner join profile on member.idx = profile.idx; -- 2, 4는 프로필에 없기 때문에 안나옴
select m.idx, m.userid, m.name, m.gender, p.mbti from member as m inner join profile as p on m.idx = p.idx;

# left / right join
select m.idx, m.userid, m.name, m.gender, p.mbti from member as m left join profile as p on m.idx = p.idx;
select m.idx, m.userid, m.name, m.gender, p.mbti from member as m right join profile as p on m.idx = p.idx;
