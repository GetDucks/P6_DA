CREATE TABLE IF NOT EXISTS P6_BRONZE.DOCUMENT (
    DOC_ID                  VARCHAR(255),
    DOC_SEQ_NUM             VARCHAR(255),
    DELIV_FLAG              VARCHAR(255),
    DOC_NAME                VARCHAR(255),
    PARENT_DOC_ID           VARCHAR(255),
    PROJ_ID                 VARCHAR(255),
    DOC_STATUS_ID           VARCHAR(255),
    DOC_CATG_ID             VARCHAR(255),
    DOC_DATE                VARCHAR(255),
    VERSION_NAME            VARCHAR(255),
    GUID                    VARCHAR(255),
    TMPL_GUID               VARCHAR(255),
    DOC_SHORT_NAME          VARCHAR(255),
    AUTHOR_NAME             VARCHAR(255),
    PRIVATE_LOC             TEXT,
    PUBLIC_LOC              TEXT,
    DOC_MGMT_TYPE           VARCHAR(255),
    CR_EXTERNAL_DOC_KEY     VARCHAR(255),
    DOC_CONTENT             LONGTEXT
)
DEFAULT CHARACTER SET utf8mb4;