<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 4/7/2026
  Time: 9:48 PM
  To change this template use File | Settings | File Templates.
--%>

<%--| # | Vị trí / Thành phần                                                               | Loại vấn đề                   | Mô tả chi tiết hậu quả                                                                                                                     |--%>
<%--| - | --------------------------------------------------------------------------------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |--%>
<%--| 1 | `<%! private int requestCounter = 0; %>`                                          | Race Condition / Shared State | Biến toàn cục `requestCounter` dùng chung cho tất cả request → gây **race condition** trên server nhiều luồng, không thread-safe.          |--%>
<%--| 2 | `<% List<Student> list = (List<Student>) request.getAttribute("studentList"); %>` | Logic trong View              | Lấy dữ liệu trực tiếp từ `request` và xử lý logic trong JSP → vi phạm nguyên tắc **Thin View**; controller phải cung cấp dữ liệu đã xử lý. |--%>
<%--| 3 | `<%= sv.getFullName() %>`                                                         | XSS                           | Trực tiếp in dữ liệu người dùng mà không escape → nếu tên sinh viên chứa HTML/JS sẽ bị XSS.                                                |--%>
<%--| 4 | `<td><%= sv.getScore()%>;</td>`                                                   | Syntax Error                  | Dấu chấm phẩy dư trong Expression → có thể gây lỗi hiển thị hoặc compile JSP.                                                              |--%>
<%--| 5 | Logic xếp loại trong JSP: `if (sv.getScore() >= 90) …`                            | Logic trong View              | Xử lý xếp loại trong JSP → vi phạm Thin View, khó maintain, không test được.                                                               |--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <%-- Ghi chú nội bộ: tiêu đề trang báo cáo --%>
    <title>Báo cáo điểm</title>
</head>
<body>

<h1>${reportTitle}</h1>

<%-- Xóa biến đếm requestCounter --%>
<table border="1">
    <tr>
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
        <th>Xếp loại</th>
    </tr>

    <c:forEach var="sv" items="${studentList}" varStatus="status">
        <%-- Tính xếp loại bằng JSTL choose/when --%>
        <c:choose>
            <c:when test="${sv.score >= 90}">
                <c:set var="rank" value="Xuất sắc"/>
            </c:when>
            <c:when test="${sv.score >= 80}">
                <c:set var="rank" value="Giỏi"/>
            </c:when>
            <c:when test="${sv.score >= 70}">
                <c:set var="rank" value="Khá"/>
            </c:when>
            <c:when test="${sv.score >= 60}">
                <c:set var="rank" value="Trung bình khá"/>
            </c:when>
            <c:when test="${sv.score >= 50}">
                <c:set var="rank" value="Trung bình"/>
            </c:when>
            <c:otherwise>
                <c:set var="rank" value="Yếu"/>
            </c:otherwise>
        </c:choose>

        <tr>
            <td>${status.index + 1}</td>
                <%-- Dùng c:out để tránh XSS --%>
            <td><c:out value="${sv.fullName}"/></td>
            <td><c:out value="${sv.score}"/></td>
            <td><c:out value="${rank}"/></td>
        </tr>
    </c:forEach>

</table>
</body>
</html>