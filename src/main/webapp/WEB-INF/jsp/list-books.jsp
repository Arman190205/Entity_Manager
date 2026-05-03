<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Library Manager</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f4f9; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; background: white; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #333; color: white; }
        .btn { padding: 10px 15px; background-color: #28a745; color: white; text-decoration: none; border-radius: 5px; }
        .btn-edit { background-color: #007bff; padding: 5px 10px; }
    </style>
</head>
<body>
    <h2>Library Inventory</h2>
    <h3>Total Books found by Controller: ${booksList.size()}</h3>
    <a href="/add" class="btn">Add New Book</a>

    <table>
        <thead>
            <tr>
                <th>Book Title</th>
                <th>Genre</th>
                <th>Author Name</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <!-- Loops through the Inner Join query results -->
            <c:forEach var="bookMap" items="${booksList}">
                <tr>
                    <td>${bookMap.bookTitle}</td>
                    <td>${bookMap.genre}</td>
                    <td>${bookMap.authorName}</td>
                    <!-- Note: In a real app, you'd include the ID in the inner join to pass to the edit link -->
                    <td><a href="#" class="btn btn-edit">Edit (ID Required)</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>