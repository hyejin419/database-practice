// ✅ 회원가입 함수
async function signup(event) {
    event.preventDefault();

    const signupUserid = document.getElementById("signupUserid").value.trim();
    const signupPassword = document
        .getElementById("signupPassword")
        .value.trim();
    const signupName = document.getElementById("signupName").value.trim();
    const signupEmail = document.getElementById("signupEmail").value.trim();
    const result = document.getElementById("result");

    if (!signupUserid || !signupPassword || !signupName || !signupEmail) {
        alert("모든 값을 입력해주세요!");
        return;
    }

    try {
        const response = await fetch("http://localhost:8080/auth/signup", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                userid: signupUserid,
                password: signupPassword,
                name: signupName,
                email: signupEmail, // ✅ 콜론(:) 사용
            }),
        });

        const data = await response.json();

        if (response.ok) {
            alert("회원가입 성공: " + data.message);
            result.innerText = JSON.stringify(data);
        } else {
            alert("회원가입 실패: " + data.message);
        }
    } catch (err) {
        alert("회원가입 요청 실패: " + err.message);
    }
}

// ✅ 로그인 함수
async function login(event) {
    event.preventDefault();

    const loginUserid = document.getElementById("loginUserid").value.trim();
    const loginPassword = document.getElementById("loginPassword").value.trim();
    const result = document.getElementById("result");

    if (!loginUserid || !loginPassword) {
        alert("아이디와 비밀번호를 입력해주세요");
        return;
    }

    try {
        const response = await fetch("http://localhost:8080/auth/login", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                userid: loginUserid,
                password: loginPassword,
            }),
        });

        const data = await response.json();

        if (response.ok) {
            alert("로그인 성공: " + data.message);
            result.innerText = JSON.stringify(data);
        } else {
            alert("로그인 실패: " + data.message);
        }
    } catch (err) {
        alert("서버 연결 실패: " + err.message);
    }
}
