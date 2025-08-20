<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%@include file="/WEB-INF/views/common/common.jsp"%>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<title>boardWrite</title>
<script type="text/javascript">
    $j(document).ready(function(){
        $j("#writeBtn").on("click", function(e){
            e.preventDefault();

            var param = $j(".boardWrite").serialize();
            
            $j.ajax({
                url : "/board/boardWriteAction.do",
                type: "POST",
                dataType: "json",
                data : param,
                success: function(data) {
                    if (data.success === "Y") {
                        alert("작성완료");

                        var pageNo = $j("input[name=pageNo]").val() || 1;
                        location.href = "/board/boardList.do?pageNo=" + pageNo;
                    } else {
                        alert("작성 실패");
                    }
                },
                error: function() {
                    alert("에러 발생");
                }
            });
        });
    });
</script>
</head>

<body>
<form class="boardWrite">
    <!-- 현재 페이지 번호 hidden -->
    <input type="hidden" name="pageNo" value="${pageNo}">
    
    <table align="center">
        <tr>
            <td>
                <table border="1"> 
                    <tr>
                        <td width="120" align="center">Type</td>
                        <td width="400">
                            <!-- DB에서 불러온 코드 목록 사용 -->
                            <select name="boardType" id="boardType">
							    <c:forEach var="menu" items="${menuList}">
							        <option value="${menu.codeId}"
							            <c:if test="${board.boardType eq menu.codeId}">selected</c:if>>
							            ${menu.codeName}
							        </option>
							    </c:forEach>
							</select>
                        </td>
                    </tr>
                    <tr>
                        <td width="120" align="center">Title</td>
                        <td width="400">
                            <input name="boardTitle" type="text" size="50" value="${board.boardTitle}">
                        </td>
                    </tr>
                    <tr>
                        <td height="300" align="center">Comment</td>
                        <td valign="top">
                            <textarea name="boardComment" rows="20" cols="55">${board.boardComment}</textarea>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">Writer</td>
                        <td></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td align="right">
                <a href="/board/boardList.do">List</a>
                <a href="#" id="writeBtn">작성</a>
            </td>
        </tr>
    </table>
</form> 
</body>
</html>
