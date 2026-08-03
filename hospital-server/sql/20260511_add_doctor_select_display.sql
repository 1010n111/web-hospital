ALTER TABLE `t_doctor`
    ADD COLUMN `select_display` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '选择医生是否显示：0否 1是' AFTER `special`;

UPDATE `t_doctor`
SET `select_display` = 0
WHERE `select_display` IS NULL;
