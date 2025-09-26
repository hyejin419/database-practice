/*
	MySQL 사용자 계정
    create user '사용자이름'@'호스트' identified by '비밀먼호';
    호스트: IP(로컬접속의 경우 127.0.0.1 또는 localhost)
    
    권한 적용
    grant 권한종류 on 데이터베이스명.테이블명 to '사용자이름'@'호스트';
    모든권한: ALL
    (select, insert, update, delete, create, drop, alter, index)
    
    변경된 권한을 적용
    flush privileges;
    
    사용자 존재 확인
    select user, host from mysql.user;
*/

create user 'apple'@'localhost' identified by '1111';
grant all on nodejs.* to 'apple'@'localhost';
flush privileges;

select user, host from mysql.user;