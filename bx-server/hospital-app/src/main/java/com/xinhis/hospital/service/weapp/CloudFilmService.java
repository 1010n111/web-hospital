package com.xinhis.hospital.service.weapp;

import cn.hutool.core.collection.CollUtil;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.dto.CloudFilmTestDto;
import com.xinhis.hospital.feign.HisRemoteService;
import com.xinhis.hospital.vo.CardNoPageVO;
import com.xinhis.hospital.vo.CardNoVO;
import com.xinhis.hospital.vo.InputObject;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.Collection;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

@Service
public class CloudFilmService {

    private static final Logger log = LoggerFactory.getLogger(CloudFilmService.class);
    private static final String HTTPRegMatch = "(https?://[A-Za-z:0-9_@.-]+)";
    @Value("${file.dcmDomain}")
    private String dcmDomain;
    @Autowired
    private HisRemoteService hisRemoteService;

    private String replaceStr(String sourceStr, String reStr) {
        Pattern pattern = Pattern.compile(HTTPRegMatch);
        Matcher matcher = pattern.matcher(sourceStr);
        String replacedString = matcher.replaceAll(reStr);
        return replacedString;
    }

    private String replaceUrl(String url, String filePix) {
        String newStr = replaceStr(url, this.dcmDomain + filePix);
        return newStr;
    }

    public AjaxResult getPageListTest(CardNoPageVO cardNoVO) {
        IPage page = new Page(cardNoVO.getPageNo().intValue(), cardNoVO.getPageSize().intValue());
        if (StringUtils.isBlank(cardNoVO.getCardNo())) {
            return AjaxResult.error("参数有误,不可为空！");
        }
        CardNoVO cardNo = new CardNoVO();
        cardNo.setCardNo(cardNoVO.getCardNo());
        cardNo.setBeginDate(cardNoVO.getBeginDate());
        cardNo.setEndDate(cardNoVO.getEndDate());
        AjaxResult<List<CloudFilmTestDto.cloudFilm>> getImageList = this.hisRemoteService.getGetImageList(new InputObject<>(cardNo));
        if (getImageList.getCode() != 0) {
            return AjaxResult.success("列表获取失败！", page);
        }
        if (CollUtil.isEmpty(getImageList.getData())) {
            return AjaxResult.success("列表获取成功！", page);
        }
        List<CloudFilmTestDto.cloudFilm> cloudFilmDtoStream = getImageList.getData().stream().map(item -> {
            String pdfUrl = item.getReportUrl();
            if (StringUtils.isNotBlank(pdfUrl)) {
                item.setReportUrl(replaceUrl(pdfUrl, "/dcm/pdf"));
            }
            List<CloudFilmTestDto.SeriesDto> collect = item.getSeries().stream().map(i -> {
                List<CloudFilmTestDto.ImageUrlDto> imageUrlDtoStream = i.getImageUrls().stream().map(im -> {
                    String url = im.getUrl();
                    if (StringUtils.isNotBlank(url)) {
                        im.setUrl(replaceUrl(url, "/dcm/file"));
                    }
                    return im;
                }).collect(Collectors.toList());
                i.setImageUrls(imageUrlDtoStream);
                return i;
            }).collect(Collectors.toList());
            item.setSeries(collect);
            return item;
        }).collect(Collectors.toList());
        int total = cloudFilmDtoStream.size();
        page.setRecords(cloudFilmDtoStream);
        page.setTotal(total);
        return AjaxResult.success("列表获取成功！", page);
    }
}
