<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%@include file="/WEB-INF/views/common/common.jsp"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
</head>

	<script type="text/javascript">
		$j(document).ready(function(){
		    $j("button[type=button]").on("click", function(){
		        var userId = $j("input[name=id]").val();
		        if(!userId){
		            alert("ID를 입력하세요.");
		            return;
		        }
		
		        $j.ajax({
		            url: "/checkIdDup.do",
		            type: "GET",
		            data: { id: userId },
		            success: function(result){
		                if(result === "duplicate"){
		                    alert("이미 사용중인 ID입니다.");
		                } else {
		                    alert("사용 가능한 ID입니다.");
		                }
		            },
		            error: function(){
		                alert("중복확인 중 오류가 발생했습니다.");
		            }
		        });
		    });
		});
	</script>


<body>
<form class="join">

	<table align="center">
	<tr>
            <td>
	<table border="1" >
	<tr>
		<a href="/board/boardList.do">List</a>
	</tr>
	    <tr>
	        <td>ID</td>
	        <td>
	            <input type="text" name="id">
	            <button type="button">중복확인</button>
	        </td>
	    </tr>
	    <tr>
	        <td>PW</td>
	        <td><input type="password" name="pw"></td>
	    </tr>
	    <tr>
	        <td>PW CHECK</td>
	        <td><input type="password" name="pwCheck"></td>
	    </tr>
	    <tr>
	        <td>NAME</td>
	        <td><input type="text" name="name"></td>
	    </tr>
	    <tr>
	        <td>PHONE</td>
	        <td>
	            <select name="phoneType" id="phoneType">
							    <c:forEach var="menu" items="${menuList}">
							        <option value="${menu.codeId}"
							            <c:if test="${user.phoneType eq menu.codeId}">selected</c:if>>
							            ${phone.codeName}
							        </option>
							    </c:forEach>
							</select> - 
	            <input type="text" name="phone2" size="4" maxlength="4"> - 
	            <input type="text" name="phone3" size="4" maxlength="4">
	        </td>
	    </tr>
	    <tr>
	        <td>POSTNO</td>
	        <td><input type="text" name="postNo"></td>
	    </tr>
	    <tr>
	        <td>ADDRESS</td>
	        <td><input type="text" name="address" size="40"></td>
	    </tr>
	    <tr>
	        <td>COMPANY</td>
	        <td><input type="text" name="company"></td>
	    </tr>
	 </table>
	     </td>
        </tr>
        <tr>
     		<td align="right">
	            <a href="#" id="joinBtn">join</a>
	        </td>

	    </tr>
	    
   
	   </table>
</form>
</body>
</html>
