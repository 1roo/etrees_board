<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%@include file="/WEB-INF/views/common/common.jsp"%>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<title>boardUpdate</title>
<script type="text/javascript">
	$j(document).ready(function(){
		

		$j("#updateBtn").on("click", function(e){
			e.preventDefault();

			var param = $j("#updateForm").serialize();
			
			$j.ajax({
			    url : "/board/boardUpdateAction.do",
			    type: "POST",
			    data : param,
			    dataType: "json",
			    success: function(data) {
					if(data.success === "Y") {
						alert("수정 완료");
						var pageNo = $j("input[name=pageNo]").val() || 1;
                        location.href = "/board/boardList.do?pageNo=" + pageNo;
					} else {
						alert("수정 실패");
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
<form id="updateForm" class="boardUpdate">
    <!-- 전달용 숨김 인풋 -->
    <input type="hidden" name="boardType" value="${board.boardType}">
    <input type="hidden" name="boardNum" value="${board.boardNum}">
    <input type="hidden" name="pageNo" value="${pageNo}">
    
    <table align="center">
        <tr>
            <td>
                <table border ="1"> 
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
                        <td>${board.creator}</td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td align="right">
                <a href="/board/boardList.do">List</a>
                <a href="#" id="updateBtn">수정</a>
            </td>
        </tr>
    </table>
</form>    
</body>
</html>
