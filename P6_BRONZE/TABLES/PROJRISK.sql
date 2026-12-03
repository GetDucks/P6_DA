CREATE TABLE IF NOT EXISTS P6_BRONZE.PROJRISK (
    RISK_ID                 TEXT,
    RISK_CODE               TEXT,
    PROJ_ID                 TEXT,
    ADD_DATE                TEXT,
    STATUS_CODE             TEXT,
    RISK_NAME               TEXT,
    RISK_TYPE_ID            TEXT,
    RSRC_ID                 TEXT,
    RISK_DESC               LONGTEXT,
    RISK_TO_TYPE            TEXT,
    IDENTIFIED_BY_ID        TEXT,
    RESPONSE_TYPE           TEXT,
    RESPONSE_TEXT           LONGTEXT,
    PRE_RSP_PRBLTY          TEXT,
    PRE_RSP_SCHD_PRBLTY     TEXT,
    PRE_RSP_COST_PRBLTY     TEXT,
    POST_RSP_PRBLTY         TEXT,
    POST_RSP_SCHD_PRBLTY    TEXT,
    POST_RSP_COST_PRBLTY    TEXT,
    RISK_CAUSE              LONGTEXT,
    RISK_EFFECT             LONGTEXT,
    NOTES                   LONGTEXT,
    RISK_DESCR              LONGTEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;