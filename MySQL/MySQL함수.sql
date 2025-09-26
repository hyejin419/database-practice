/*
	MySQL 문자열 함수
*/
# concat: 문자열을 연결해주는 함수
select concat('안녕하세요', 'MySQL') as concat;
select concat(address1, ' ', address2, ' ', address3) as address from member where userid = 'apple';

# left, right: 왼쪽/오른쪽에서 길이만큼 문자열 반환
select left("ABCDEFGHIJK", 5) as str;
select userid, left(userid, 3) as id from member;

# substring: 문자열의 일부를 추출하여 반환
select substring("ABCDEFGHIJK", 5) as str; -- 시작위치부터 끝까지 추출
select substring("ABCDEFGHIJK", 5, 3) as str;  -- 시작위치부터 길이만큼 추출
select userid, substring(address1, 1, 5) as address from member;

# char_length: 문자열의 길이를 반환
select char_length("ABCDEFGHIJKLMN") as str;
select email, char_length(email) as len from member;

# lpad, rpad: 왼쪽/오른쪽의 문자열을 해당 길이만큼 늘리고, 빈 공간을 채운 문자열을 반환
select lpad("ABCDEFG", 10, "*") as lpad;
select userid, rpad(userid, 20, ' ') as rpad from member;

# ltrim, rtrim, trim: 왼쪽/오른쪽/양쪽 모든 공백 제거
select ltrim("     ABCDEF     ") as ltrim;
select rtrim("     ABCDEF     ") as rtrim;
select trim("     ABCDEF     ") as trim;

# replace: 문자열에서 특정 문자열을 변경하여 반환
select replace("ABCDEFG", "CD", ' ') as rp;
select userid, replace(gender, '자', '') as gender from member;


