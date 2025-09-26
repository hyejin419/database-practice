/*
	뷰(view)
    - 하나 이상의 테이블의 쿼리 결과를 가상의 테이블 형태로 보여주는 것
    - 실제 데이터는 저장하지 않고, 쿼리를 미리 저장해둬서 테이블처럼 사용할 수 있게 함
    - 복잡한 쿼리나 자주 사용하는 쿼리를 간단하게 사용할 수 있도록 도와주는 가상 테이블
    - 테이블의 일부 열이나 행만 사용자에게 보여줄 수 있음(민감한 데이터를 보호)
    - 성능이 떨어질 수 있음. 뷰를 사용할 때마다 원본 테이블에서 데이터를 조회하므로, 큰 데이터셋이나 복잡한 쿼리의 경우 성능이 저하될 수 있음.
    - order by는 뷰를 조회할 때 별도로 사용하는 것을 추천.
    - insert, update 할 때 복잡하게 적용된 뷰는 데이터를 추가, 수정이 어려움.
    
*/
select m.idx, m.userid, m.name, m.gender, p.mbti from member as m inner join profile as p on m.idx = p.idx;

create view vw_memberinfo as select m.idx, m.userid, m.name, m.gender, p.mbti from member as m inner join profile as p on m.idx = p.idx;
select * from vw_memberinfo;
select userid, mbti from vw_memberinfo;

select * from member;
create view vw_member as select idx, userid, name, hp, email, gender, point from member;
select * from vw_member;
select * from vw_member order by idx desc;

alter view vw_member as select idx, userid, name, hp, email, gender, regdate point from member;
select * from vw_member;

drop view vw_member;
select * from vw_member;