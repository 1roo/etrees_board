package com.spring.user.controller;

import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import com.spring.board.vo.BoardVo;
import com.spring.user.service.UserService;
import com.spring.user.vo.UserVo;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

 
    @RequestMapping(value = "/join.do", method = RequestMethod.GET)
    public String joinForm() {
        return "user/join"; 
    }
        
    // 중복학인
    @RequestMapping(value = "/checkIdDup.do", method = RequestMethod.GET)
    @ResponseBody
    public String checkIdDup(String id) throws Exception {
    	int cnt = userService.checkIdDup(id);
    	return (cnt > 0) ? "duplicate" : "ok";
    }

    // 회원가입 처리
    @RequestMapping(value = "/joinAction.do", method = RequestMethod.POST)
    public String joinAction(UserVo userVo, Model model) throws Exception {
        userService.insertUser(userVo);
        model.addAttribute("msg", "회원가입 완료");
        return "redirect:/board/boardList.do";
    }
    

    @RequestMapping(value = "/login.do", method = RequestMethod.GET)
    public String loginForm() {
        return "user/login";
    }

    // 로그인 처리
    @RequestMapping(value = "/loginAction.do", method = RequestMethod.POST)
    public String loginAction(UserVo userVo, Model model) throws Exception {
        UserVo loginUser = userService.loginUser(userVo);
        if (loginUser != null) {
            model.addAttribute("user", loginUser);
            return "redirect:/board/boardList.do";
        } else {
            model.addAttribute("msg", "로그인 실패");
            return "user/login";
        }
    }
}
