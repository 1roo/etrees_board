package com.spring.user.dao;

import com.spring.user.vo.UserVo;

public interface UserDao{
	
	int insertUser(UserVo userVo) throws Exception;
	
	UserVo loginUser(UserVo userVo) throws Exception;
	
	int checkIdDup(String id) throws Exception;

}