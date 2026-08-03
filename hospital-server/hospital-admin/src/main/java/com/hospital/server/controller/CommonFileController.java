package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.config.FileConfig;
import com.hospital.server.config.ServerConfig;
import com.hospital.server.utils.FileUploadUtils;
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
