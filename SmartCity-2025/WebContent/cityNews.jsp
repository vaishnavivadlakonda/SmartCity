<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>City News</title>
</head>
<body>

<h1>City News</h1>

<!-- Form to submit city name -->
<form action="CityNewsServlet" method="get">
    <label for="city">Enter City Name:</label>
    <input type="text" id="city" name="city" required/>
    <input type="submit" value="Get News"/>
</form>

<!-- Display news if available -->
<c:if test="${not empty newsJson}">
    <h2>Latest News Articles</h2>

    <!-- Parse the newsJson and display articles -->
    <c:set var="newsData" value="${newsJson}" />
    <c:forEach var="article" items="${newsData.articles}">
        <div>
            <h3><a href="${article.url}" target="_blank">${article.title}</a></h3>
            <p>${article.description}</p>
            <img src="${article.urlToImage}" alt="${article.title}" style="width:300px;height:auto;"/>
        </div>
        <hr />
    </c:forEach>
</c:if>

<!-- If no news data available -->
<c:if test="${empty newsJson}">
    <h3>No news articles available for the selected city.</h3>
</c:if>

</body>
</html>
