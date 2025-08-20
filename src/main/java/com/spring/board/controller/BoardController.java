package com.spring.board.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.spring.board.service.boardService;
import com.spring.board.vo.BoardVo;
import com.spring.board.vo.PageVo;
import com.spring.common.CodeService;
import com.spring.common.CodeVo;

@Controller
public class BoardController {

    private static final Logger logger = LoggerFactory.getLogger(BoardController.class);

    @Autowired
    private boardService boardService;

    @Autowired
    private CodeService codeService;  

    /** 게시판 목록 */
    @RequestMapping(value = "/board/boardList.do", method = RequestMethod.GET)
    public String boardList(Locale locale, Model model, PageVo pageVo,
                            @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        // 1) 게시판 리스트
        List<BoardVo> boardList = boardService.SelectBoardList(pageVo);
        int totalCnt = boardService.selectBoardCnt(pageVo);

        // 2) 메뉴 코드 목록 조회
        List<CodeVo> menuList = codeService.selectMenuCodeList();

        // 3) 모델에 데이터 추가
        model.addAttribute("boardList", boardList);
        model.addAttribute("totalCnt", totalCnt);
        model.addAttribute("pageNo", pageNo);
        model.addAttribute("menuList", menuList);   // ✅ JSP에서 코드 네임 출력용

        return "board/boardList";
    }

    /** 게시글 상세 보기 */
    @RequestMapping(value = "/board/{boardType}/{boardNum}/boardView.do", method = RequestMethod.GET)
    public String boardView(Locale locale, Model model,
                            @PathVariable("boardType") String boardType,
                            @PathVariable("boardNum") int boardNum,
                            @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        // 1) 게시글 조회
        BoardVo board = boardService.selectBoard(boardType, boardNum);

        // 2) 메뉴 코드 목록 조회
        List<CodeVo> menuList = codeService.selectMenuCodeList();

        // 3) 모델에 데이터 추가
        model.addAttribute("board", board);
        model.addAttribute("pageNo", pageNo);
        model.addAttribute("menuList", menuList);

        return "board/boardView";
    }

    /** 글쓰기 화면 */
    @RequestMapping(value = "/board/boardWrite.do", method = RequestMethod.GET)
    public String boardWrite(Locale locale, Model model,
                             @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        // 메뉴 코드 목록 조회
        List<CodeVo> menuList = codeService.selectMenuCodeList();

        model.addAttribute("menuList", menuList);
        model.addAttribute("pageNo", pageNo);

        // 빈 BoardVo 추가 (null 방지)
        model.addAttribute("board", new BoardVo());

        return "board/boardWrite";
    }
    /** 글 등록 액션 */
    @RequestMapping(value = "/board/boardWriteAction.do", method = RequestMethod.POST)
    @ResponseBody
    public Map<String, Object> boardWriteAction(Locale locale, BoardVo boardVo) throws Exception {

        int resultCnt = boardService.boardInsert(boardVo);

        Map<String, Object> result = new HashMap<>();
        result.put("success", resultCnt > 0 ? "Y" : "N");

        return result; // -> {"success":"Y"} or {"success":"N"}
    }

    /** 글 수정 화면 */
    @RequestMapping(value = "/board/{boardType}/{boardNum}/boardUpdate.do", method = RequestMethod.GET)
    public String boardUpdate(Locale locale, Model model,
                              @PathVariable("boardType") String boardType,
                              @PathVariable("boardNum") int boardNum,
                              @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        // 게시글 조회
        BoardVo board = boardService.selectBoard(boardType, boardNum);

        // 메뉴 코드 목록 조회
        List<CodeVo> menuList = codeService.selectMenuCodeList();

        model.addAttribute("board", board);
        model.addAttribute("pageNo", pageNo);
        model.addAttribute("menuList", menuList);

        return "board/boardUpdate";
    }

    /** 글 수정 액션 */
    @RequestMapping(value = "/board/boardUpdateAction.do", method = RequestMethod.POST)
    public String boardUpdateAction(Locale locale, BoardVo boardVo,
                                    @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        int resultCnt = boardService.boardUpdate(boardVo);

        if (resultCnt > 0) {
            return "redirect:/board/" + boardVo.getBoardType() + "/" + boardVo.getBoardNum() 
                   + "/boardView.do?pageNo=" + pageNo;
        } else {
            return "redirect:/board/" + boardVo.getBoardType() + "/" + boardVo.getBoardNum() 
                   + "/boardUpdate.do?pageNo=" + pageNo;
        }
    }

    /** 글 삭제 */
    @RequestMapping(value = "/board/{boardType}/{boardNum}/boardDelete.do", method = RequestMethod.GET)
    public String boardDelete(Locale locale,
                              @PathVariable("boardType") String boardType,
                              @PathVariable("boardNum") int boardNum,
                              @RequestParam(value="pageNo", defaultValue="1") int pageNo) throws Exception {

        int resultCnt = boardService.boardDelete(boardType, boardNum);

        if (resultCnt > 0) {
            return "redirect:/board/boardList.do?pageNo=" + pageNo;
        } else {
            return "redirect:/board/" + boardType + "/" + boardNum + "/boardView.do?pageNo=" + pageNo;
        }
    }
}
