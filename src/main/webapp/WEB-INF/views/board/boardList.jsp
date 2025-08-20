<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%@include file="/WEB-INF/views/common/common.jsp"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<title>list</title>

<script type="text/javascript">
$j(document).ready(function(){

    // 전체 선택/해제
    $j("#checkAll").on("change", function(){
        var isChecked = $j(this).prop("checked");
        $j("input[name='typeFilter']").not("#checkAll").prop("checked", isChecked);
    });

   
    $j("input[name='typeFilter']").not("#checkAll").on("change", function(){
        var totalCount   = $j("input[name='typeFilter']").not("#checkAll").length;
        var checkedCount = $j("input[name='typeFilter']:checked").not("#checkAll").length;

        if (totalCount === checkedCount) {
            $j("#checkAll").prop("checked", true);
        } else {
            $j("#checkAll").prop("checked", false);
        }
    });


    $j("#filterBtn").on("click", function(e){
        e.preventDefault();

        var checked = [];
        $j("input[name='typeFilter']:checked").not("#checkAll").each(function(){
            checked.push($j(this).val());
        });

        $j.ajax({
            url: "/board/boardList.do",
            type: "GET",
            data: { boardTypes: checked.join(",") },
            success: function(html) {
                var newDoc   = $j("<div>").html(html);
                var newRows  = newDoc.find("#boardTable tr:gt(0)");
                var newTotal = newDoc.find("#totalCnt").text();

    
                $j("#boardTable").find("tr:gt(0)").remove();
                $j("#boardTable").append(newRows);

                $j("#totalCnt").text(newTotal);
            },
            error: function(xhr, status, error) {
                alert("조회 중 오류 발생: " + error);
            }
        });
    });

});
</script>
</head>

<body>
<table align="center">
    <tr>
        <td align="left">
            <a href="/login.do">login</a>
            <a href="/join.do">join</a>
        </td>
        <td align="right">
            total : <span id="totalCnt">${totalCnt}</span>
        </td>
    </tr>
    <tr>
        <td>
            <table id="boardTable" border="1">
                <tr>
                    <td width="80" align="center">Type</td>
                    <td width="40" align="center">No</td>
                    <td width="300" align="center">Title</td>
                </tr>
                <c:forEach items="${boardList}" var="list">
                    <tr>
                        <td align="center">
                            <c:forEach var="menu" items="${menuList}">
                                <c:if test="${list.boardType eq menu.codeId}">
                                    ${menu.codeName}
                                </c:if>
                            </c:forEach>
                        </td>
                        <td align="center">${list.boardNum}</td>
                        <td>
                            <a href="/board/${list.boardType}/${list.boardNum}/boardView.do?pageNo=${pageNo}">
                                ${list.boardTitle}
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </td>
    </tr>
    <tr>
        <td align="right">
            <a href="/board/boardWrite.do">글쓰기</a>
        </td>
    </tr>
    <tr>
        <td align="center">
            <label><input type="checkbox" id="checkAll" name="typeFilter" value="all"> 전체</label>
            <c:forEach var="menu" items="${menuList}">
                <label>
                    <input type="checkbox" name="typeFilter" value="${menu.codeId}">
                    ${menu.codeName}
                </label>
            </c:forEach>
            <button id="filterBtn">조회</button>
        </td>
    </tr>
</table>
</body>
</html>
