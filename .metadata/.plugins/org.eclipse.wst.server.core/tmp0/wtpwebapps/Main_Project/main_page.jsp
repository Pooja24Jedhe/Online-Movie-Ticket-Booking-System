<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Main Page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    height: 100vh;
    background: url("images/background/main_login_bg_img.jpg");    
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Segoe UI', sans-serif;
}
  body::before {
      content: "";
      position: absolute;
      width: 100%;
      height: 100vh;
      background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                  url("images/background/main_login_bg_img.jpg") no-repeat center/cover;
      filter: blur(3px);
      z-index: -1;
    }

.card-box {
    background: #fff8f0;
    padding: 40px;
    border-radius: 25px;
    text-align: center;
    width: 100%;
    max-width: 350px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
}

h2 {
    color: #ff7a18;
    font-weight: bold;
    margin-bottom: 25px;
}

.btn-custom {
    width: 100%;
    padding: 12px;
    border-radius: 30px;
    font-weight: 600;
    color: #fff;
    transition: 0.3s;
}

.btn-user {
    background: linear-gradient(135deg, rgb(218, 90, 111));
}

.btn-user:hover {
    transform: scale(1.05);
}

.btn-admin {
    background: linear-gradient(135deg, rgb(218, 90, 111));
}

.btn-admin:hover {
    transform: scale(1.05);
}
</style>
</head>

<body>

<div class="card-box">
    <h2>Login As</h2>

    <a href="login.jsp" class="btn btn-custom btn-user mb-3 fs-5">User</a>
    <a href="admin_login.jsp" class="btn btn-custom btn-admin fs-5">Admin</a>
</div>


</body>
</html>