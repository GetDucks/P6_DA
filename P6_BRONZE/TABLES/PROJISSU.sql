CREATE TABLE IF NOT EXISTS P6_BRONZE.PROJISSU (
    ISSUE_ID                TEXT,
    OBS_ID                  TEXT,
    PROJ_ID                 TEXT,
    RSRC_ID                 TEXT,
    TASK_ID                 TEXT,
    THRESH_ID               TEXT,
    THRESH_PARM_ID          TEXT,
    TRACK_VIEW_ID           TEXT,
    WBS_ID                  TEXT,
    ADD_BY_NAME             TEXT,
    ISSUE_NAME              TEXT,
    RESOLV_DATE             TEXT,
    ADD_DATE                TEXT,
    PRIORITY_TYPE           TEXT,
    STATUS_CODE             TEXT,
    BASE_PROJ_ID            TEXT,
    HI_PARM_VALUE           TEXT,
    ISSUE_VALUE             TEXT,
    LO_PARM_VALUE           TEXT,
    ISSUE_NOTES             LONGTEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;