package com.xinhis.hospital.utils;

import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import com.xinhis.hospital.config.FileConfig;
import com.xinhis.hospital.exception.BaseException;
import org.apache.commons.io.FilenameUtils;
import org.apache.tomcat.util.http.fileupload.impl.FileSizeLimitExceededException;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;

/**
 * 文件上传工具。
 * 注意：日志和异常中避免输出完整文件名、路径及敏感标识。
 */
public class FileUploadUtils {
    public static final long DEFAULT_MAX_SIZE = 52428800;
    public static final int DEFAULT_FILE_NAME_LENGTH = 100;
    private static String defaultBaseDir = FileConfig.getUploadPath();

    public static String getDefaultBaseDir() {
        return defaultBaseDir;
    }

    public static void setDefaultBaseDir(String defaultBaseDir2) {
        defaultBaseDir = defaultBaseDir2;
    }

    /**
     * 使用默认目录上传文件。
     */
    public static final String upload(MultipartFile file) throws IOException {
        try {
            return upload(getDefaultBaseDir(), file, MimeTypeUtils.DEFAULT_ALLOWED_EXTENSION);
        } catch (Exception e) {
            throw new IOException(e.getMessage(), e);
        }
    }

    /**
     * 使用指定目录上传文件。
     */
    public static final String upload(String baseDir, MultipartFile file) throws IOException {
        try {
            return upload(baseDir, file, MimeTypeUtils.DEFAULT_ALLOWED_EXTENSION);
        } catch (Exception e) {
            throw new IOException(e.getMessage(), e);
        }
    }

    /**
     * 校验并保存文件，返回访问路径。
     */
    public static final String upload(String baseDir, MultipartFile file, String[] allowedExtension) throws IOException {
        // 上传前先做文件名长度、大小、扩展名校验，再写入本地上传目录。
        int fileNamelength = file.getOriginalFilename().length();
        if (fileNamelength > 100) {
            throw new BaseException("");
        }
        assertAllowed(file, allowedExtension);
        String fileName = extractFilename(file);
        File desc = getAbsoluteFile(baseDir, fileName);
        file.transferTo(desc);
        String pathFileName = getPathFileName(baseDir, fileName);
        return pathFileName;
    }

    /**
     * 生成随机文件名。
     */
    public static final String extractFilename(MultipartFile file) {
        file.getOriginalFilename();
        String extension = getExtension(file);
        String fileName = IdUtil.fastUUID() + "." + extension;
        return fileName;
    }

    private static final File getAbsoluteFile(String uploadDir, String fileName) throws IOException {
        File desc = new File(uploadDir + File.separator + fileName);
        if (!desc.exists() && !desc.getParentFile().exists()) {
            desc.getParentFile().mkdirs();
        }
        return desc;
    }

    private static final String getPathFileName(String uploadDir, String fileName) throws IOException {
        int dirLastIndex = FileConfig.getUploadPath().length() + 1;
        String currentDir = StrUtil.subSuf(uploadDir, dirLastIndex);
        String pathFileName = "/image/" + currentDir + "/" + fileName;
        return pathFileName;
    }

    /**
     * 校验文件大小和扩展名是否允许。
     */
    public static final void assertAllowed(MultipartFile file, String[] allowedExtension) throws FileSizeLimitExceededException {
        long size = file.getSize();
        if (size > DEFAULT_MAX_SIZE) {
            throw new BaseException("");
        }
        file.getOriginalFilename();
        String extension = getExtension(file);
        // 扩展名为空时会从 Content-Type 推断，最终仍必须命中允许列表。
        if (allowedExtension != null && !isAllowedExtension(extension, allowedExtension)) {
            throw new BaseException("");
        }
    }

    public static final boolean isAllowedExtension(String extension, String[] allowedExtension) {
        for (String str : allowedExtension) {
            if (str.equalsIgnoreCase(extension)) {
                return true;
            }
        }
        return false;
    }

    /**
     * 获取上传文件扩展名。
     */
    public static final String getExtension(MultipartFile file) {
        String extension = FilenameUtils.getExtension(file.getOriginalFilename());
        if (Validator.isEmpty(extension)) {
            extension = MimeTypeUtils.getExtension(file.getContentType());
        }
        return extension;
    }
}
