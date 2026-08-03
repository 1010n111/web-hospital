package com.hospital.server.service.weapp;

import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.regex.Pattern;

import static org.junit.jupiter.api.Assertions.assertTrue;

class TransactionalRollbackForTest {

    @Test
    void patientRefundDeclaresRollbackForException() throws IOException {
        String source = readAppSource("HisRefundService.java");

        assertHasRollbackForException(source, "patientRefund");
    }

    @Test
    void paymentAlipayCallbackDeclaresRollbackForException() throws IOException {
        String source = readAppSource("PayRecordService.java");

        assertHasRollbackForException(source, "paymentAlipayCallback");
    }

    @Test
    void autoCancelRegisterSyncStatusDeclaresRollbackForException() throws IOException {
        String source = readAppSource("HisSyncService.java");

        assertHasRollbackForException(source, "autoCancelRegisterSyncStatus");
    }

    private static String readAppSource(String fileName) throws IOException {
        Path path = Paths.get("hospital-app", "src", "main", "java", "com", "hospital", "server", "service", "weapp", fileName);
        if (!Files.exists(path)) {
            path = Paths.get("src", "main", "java", "com", "hospital", "server", "service", "weapp", fileName);
        }
        return new String(Files.readAllBytes(path), StandardCharsets.UTF_8);
    }

    private static void assertHasRollbackForException(String source, String methodName) {
        Pattern annotationPattern = Pattern.compile(
                "@Transactional\\s*\\(\\s*rollbackFor\\s*=\\s*(?:\\{\\s*)?Exception\\.class(?:\\s*})?\\s*\\)\\s*public\\s+[^\\n]+\\s+" + methodName + "\\s*\\(",
                Pattern.MULTILINE);
        assertTrue(annotationPattern.matcher(source).find(), methodName + " should declare @Transactional(rollbackFor = Exception.class)");
    }
}
