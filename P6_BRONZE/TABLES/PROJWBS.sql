CREATE TABLE IF NOT EXISTS P6_BRONZE.PROJWBS (
    WBS_ID                      TEXT,
    PROJ_ID                     TEXT,
    OBS_ID                      TEXT,
    SEQ_NUM                     TEXT,
    EST_WT                      TEXT,
    PROJ_NODE_FLAG              TEXT,
    SUM_DATA_FLAG               TEXT,
    STATUS_CODE                 TEXT,
    WBS_SHORT_NAME              TEXT,
    WBS_NAME                    TEXT,
    PHASE_ID                    TEXT,
    PARENT_WBS_ID               TEXT,
    EV_USER_PCT                 TEXT,
    EV_ETC_USER_VALUE           TEXT,
    ORIG_COST                   TEXT,
    INDEP_REMAIN_TOTAL_COST      TEXT,
    ANN_DSCNT_RATE_PCT          TEXT,
    DSCNT_PERIOD_TYPE           TEXT,
    INDEP_REMAIN_WORK_QTY        TEXT,
    ANTICIP_START_DATE          TEXT,
    ANTICIP_END_DATE            TEXT,
    EV_COMPUTE_TYPE             TEXT,
    EV_ETC_COMPUTE_TYPE         TEXT,
    GUID                        TEXT,
    TMPL_GUID                   TEXT,
    PLAN_OPEN_STATE             TEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;