CREATE TABLE IF NOT EXISTS P6_BRONZE.TASKPROC (
    PROC_ID             TEXT,
    TASK_ID             TEXT,
    PROJ_ID             TEXT,
    SEQ_NUM             TEXT,
    PROC_NAME           TEXT,
    COMPLETE_FLAG       TEXT,
    PROC_WT             TEXT,
    COMPLETE_PCT        TEXT,
    PROC_DESCR          LONGTEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;