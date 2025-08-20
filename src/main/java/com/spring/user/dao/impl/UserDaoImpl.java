package com.spring.user.dao.impl;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.spring.user.dao.UserDao;
import com.spring.user.vo.UserVo;


@Repository
public class UserDaoImpl implements UserDao{
	
	@Autowired
	private SqlSession sqlSession;
	
	private static final String namespace = "user";
	
	@Override
	public int insertUser(UserVo userVo) throws Exception {
		return sqlSession.insert(namespace+".insertUser", userVo);
	}
	
	@Override
	public UserVo loginUser(UserVo userVo) throws Exception{
	return sqlSession.selectOne(namespace+".loginUser", userVo);
	}
	
	@Override
	public int checkIdDup(String id) throws Exception{
		return sqlSession.selectOne(namespace+".checkIdDup",id);
	}
}