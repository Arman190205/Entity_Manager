<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f4f9; }
        .form-container { background: white; padding: 20px; border-radius: 8px; width: 400px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        .btn { padding: 10px 15px; background-color: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer; }
        .error { color: red; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Add a New Book</h2>
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <form:form action="/save" modelAttribute="book" method="post">
            <div class="form-group">
                <label>Title:</label>
                <form:input path="title" required="true"/>
            </div>
            <div class="form-group">
                <label>Genre:</label>
                <form:input path="genre" required="true"/>
            </div>
            <div class="form-group">
                <label>Author:</label>
                <form:select path="author.id">
                    <c:forEach var="author" items="${authors}">
                        <form:option value="${author.id}">${author.name}</form:option>
                    </c:forEach>
                </form:select>
            </div>
            <button type="submit" class="btn">Save Book</button>
        </form:form>
    </div>
</body>
</html>