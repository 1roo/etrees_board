package com.spring.user.service;

import com.spring.user.vo.UserVo;

public interface UserService{
	int insertUser(UserVo userVo) throws Exception;
	UserVo loginUser(UserVo userVo) throws Exception;
	int checkIdDup(String id) throws Exception;
}