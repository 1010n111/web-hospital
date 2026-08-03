package com.hospital.server.vo.app;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.hospital.server.model.Questionnaire;
import com.hospital.server.model.QuestionnaireItem;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;
import org.apache.commons.lang3.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 问卷详情、答题请求与结果 VO。
 */
public interface QuestionnaireControllerVO {
    @Data
    /**
     * 问卷答题请求。
     */
    class AnswerReq {
        /** 问卷 ID。 */
        private Integer questionnaireId;
        /** 答案明细，注意不要整段日志输出。 */
        private List<AnswerItem> answerItems;

    }

    @Data
    /**
     * 单个答题项。
     */
    class AnswerItem {
        /** 题目 ID。 */
        private Integer itemId;
        /** 题目名称。 */
        private String itemName;
        /** 题目答案。 */
        private String itemAnswer;

    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    class DetailRes extends Questionnaire {
        /** 题目列表。 */
        private List<DetailItem> detailItems;
        /** 是否已答题。 */
        private boolean hasAnswer;

    }

    @Data
    /**
     * 题目选项。
     */
    class DetailItemOption {
        /** 文本。 */
        private String label;
        /** 值。 */
        private Integer value;

    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    class DetailItem extends QuestionnaireItem {
        @JsonProperty("detailItemOptions")
        /** 将题目选项 JSON 转为对象列表。 */
        public List<DetailItemOption> getDetailItemOptions() {
            String itemOptions = getItemOptions();
            if (StringUtils.isBlank(itemOptions)) {
                return null;
            }
            ObjectMapper jsonMapper = new ObjectMapper();
            jsonMapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
            try {
                return jsonMapper.readValue(itemOptions, new TypeReference<ArrayList<DetailItemOption>>() { // from class: com.hospital.server.vo.app.QuestionnaireControllerVO.DetailItem.1
                });
            } catch (JsonProcessingException e) {
                e.printStackTrace();
                return null;
            }
        }
    }
}
