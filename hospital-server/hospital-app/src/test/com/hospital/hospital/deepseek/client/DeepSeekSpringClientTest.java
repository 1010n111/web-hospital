package com.hospital.server.deepseek.client;

import com.hospital.server.config.QuestionConfig;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.io.IOException;

import static org.junit.jupiter.api.Assertions.assertNotNull;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class DeepSeekSpringClientTest {

    @Autowired
    private DeepSeekSpringClient client;
    @Autowired
    private QuestionConfig questionConfig;

    @Test
    @Disabled("Manual probe only: calls live DeepSeek service and requires configured credentials/network.")
    void getAnswerManualProbe() throws IOException {
        String question = questionConfig.getMessage() + "\n" + "manual probe sample result";

        String answer = client.getAnswer(question);

        assertNotNull(answer);
    }
}
