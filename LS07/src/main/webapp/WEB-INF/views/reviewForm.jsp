<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Form Đánh Giá Sản Phẩm</title>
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

        .form-container {
            background: #fff;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 400px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        p {
            margin: 12px 0;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 8px 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            outline: none;
            box-sizing: border-box;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        textarea:focus {
            border-color: #4a90e2;
            box-shadow: 0 0 5px rgba(74, 144, 226, 0.3);
        }

        .error {
            color: red;
            font-size: 0.9em;
        }

        input[type="submit"] {
            background-color: #4a90e2;
            color: white;
            border: none;
            padding: 10px;
            width: 100%;
            font-size: 1em;
            cursor: pointer;
            border-radius: 5px;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            background-color: #357ABD;
        }
    </style>
</head>

<body>
<div class="form-container">
    <h2>Đánh Giá Sản Phẩm</h2>

    <%--@elvariable id="review" type=""--%>
    <form:form modelAttribute="review" method="post" action="submitReview">
        <p>
            <label for="username">Tên:</label>
            <form:input path="username" id="username" />
            <form:errors path="username" cssClass="error" />
        </p>
        <p>
            <label for="email">Email:</label>
            <form:input path="email" id="email" />
            <form:errors path="email" cssClass="error" />
        </p>
        <p>
            <label for="rating">Đánh giá (1-5):</label>
            <form:input path="rating" id="rating" type="number" min="1" max="5" />
            <form:errors path="rating" cssClass="error" />
        </p>
        <p>
            <label for="comment">Bình luận:</label>
            <form:textarea path="comment" id="comment" rows="5" cols="40" />
            <form:errors path="comment" cssClass="error" />
        </p>
        <p>
            <input type="submit" value="Gửi đánh giá"/>
        </p>
    </form:form>
</div>
</body>
</html>
