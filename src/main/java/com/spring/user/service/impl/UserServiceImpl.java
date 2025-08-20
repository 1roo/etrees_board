package com.spring.user.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.user.dao.UserDao;
import com.spring.user.service.UserService;
import com.spring.user.vo.UserVo;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public int insertUser(UserVo userVo) throws Exception {
        return userDao.insertUser(userVo);
    }

    @Override
    public UserVo loginUser(UserVo userVo) throws Exception {
        return userDao.loginUser(userVo);
    }

    @Override
    public int checkIdDup(String id) throws Exception {
        return userDao.checkIdDup(id);
    }
}
