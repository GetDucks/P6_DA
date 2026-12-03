CREATE TABLE IF NOT EXISTS P6_BRONZE.TASKPRED (
    TASK_PRED_ID        TEXT,
    TASK_ID             TEXT,
    PRED_TASK_ID        TEXT,
    PROJ_ID             TEXT,
    PRED_PROJ_ID        TEXT,
    PRED_TYPE           TEXT,
    LAG_HR_CNT          TEXT,
    COMMENTS            LONGTEXT,
    FLOAT_PATH          TEXT,
    AREF                TEXT,
    ARLS                TEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;