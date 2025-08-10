<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Kết Quả Đánh Giá</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .result-container {
            background: #fff;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 400px;
            text-align: center;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        p {
            margin: 10px 0;
            font-size: 1em;
            color: #555;
        }

        strong {
            color: #222;
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
            background-color: #4a90e2;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.2s;
        }

        .back-btn:hover {
            background-color: #357ABD;
        }
    </style>
</head>
<body>
<div class="result-container">
    <h2>Thông Tin Đánh Giá</h2>
    <p><strong>Tên:</strong> ${review.username}</p>
    <p><strong>Email:</strong> ${review.email}</p>
    <p><strong>Đánh giá:</strong> ${review.rating} sao</p>
    <p><strong>Bình luận:</strong> ${review.comment}</p>

    <a href="${pageContext.request.contextPath}/" class="back-btn">Quay lại</a>
</div>
</body>
</html>
