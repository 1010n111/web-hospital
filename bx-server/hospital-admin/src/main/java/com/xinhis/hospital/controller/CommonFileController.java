package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.config.FileConfig;
import com.xinhis.hospital.config.ServerConfig;
import com.xinhis.hospital.utils.FileUploadUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.tags.BindTag;

import java.util.HashMap;
import java.util.Map;

/**
 * 公共文件控制器。
 */
@RequestMapping({"/common"})
@RestController
@RequiredArgsConstructor
public class CommonFileController extends BaseController {

    private final ServerConfig serverConfig;

    /**
     * 上传文件。
     */
    @RequestMapping({"/upload"})
    public AjaxResult uploadFile(MultipartFile file) {
        try {
            String filePath = FileConfig.getPicsPath();
            this.logger.info("filePath:" + filePath);
            String fileName = FileUploadUtils.upload(filePath, file);
            Object url = this.serverConfig.getImageDomain() + fileName;
            Map<String, Object> ajax = new HashMap<>();
            ajax.put("fileName", fileName);
            ajax.put("name", fileName);
            ajax.put("thumbUrl", url);
            ajax.put("url", fileName);
            ajax.put(BindTag.STATUS_VARIABLE_NAME, "done");
            return AjaxResult.success(ajax);
        } catch (Exception e) {
            this.logger.error("上传文件异常！", e);
            return AjaxResult.error(e.getMessage());
        }
    }
}
