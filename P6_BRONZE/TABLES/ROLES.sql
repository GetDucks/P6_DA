CREATE TABLE IF NOT EXISTS P6_BRONZE.ROLES (
    ROLE_ID                     TEXT,
    PARENT_ROLE_ID              TEXT,
    SEQ_NUM                     TEXT,
    ROLE_NAME                   TEXT,
    ROLE_SHORT_NAME             TEXT,
    POBS_ID                     TEXT,
    DEF_COST_QTY_LINK_FLAG      TEXT,
    COST_QTY_TYPE               TEXT,
    ROLE_DESCR                  LONGTEXT,
    LAST_CHECKSUM               TEXT
)
ENGINE = InnoDB
DEFAULT CHARACTER SET utf8mb4
ROW_FORMAT = DYNAMIC;