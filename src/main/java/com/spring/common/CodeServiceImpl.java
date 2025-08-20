package com.spring.common;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class CodeServiceImpl implements CodeService {

    @Autowired
    private CodeDao codeDao;

    @Override
    public List<CodeVo> selectMenuCodeList() throws Exception {
        return codeDao.selectMenuCodeList();
    }
}
