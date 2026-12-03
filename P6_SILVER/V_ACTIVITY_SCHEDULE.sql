CREATE OR REPLACE VIEW P6_SILVER.V_ACTIVITY_SCHEDULE AS
SELECT
    CAST(TASK.PROJ_ID AS UNSIGNED)               AS PROJ_ID,
    PROJECT.PROJ_SHORT_NAME                     AS PROJECT_NAME,

    CAST(TASK.WBS_ID AS UNSIGNED)                AS WBS_ID,
    PROJWBS.WBS_NAME                            AS WBS_NAME,

    CAST(TASK.TASK_ID AS UNSIGNED)               AS TASK_ID,
    TASK.TASK_CODE                              AS ACTIVITY_CODE,
    TASK.TASK_NAME                              AS ACTIVITY_NAME,

    CASE TASK.TASK_TYPE
        WHEN 'TT_Task'    THEN 'Task Dependent'
        WHEN 'TT_Rsrc'    THEN 'Resource Dependent'
        WHEN 'TT_Mile'    THEN 'Start Milestone'
        WHEN 'TT_FinMile' THEN 'Finish Milestone'
        WHEN 'TT_LOE'     THEN 'Level of Effort'
        WHEN 'TT_WBS'     THEN 'WBS Summary'
        ELSE TASK.TASK_TYPE
    END                                         AS ACTIVITY_TYPE,

    CASE TASK.STATUS_CODE
        WHEN 'TK_NotStart' THEN 'Not Started'
        WHEN 'TK_Active'   THEN 'In Progress'
        WHEN 'TK_Complete' THEN 'Completed'
        ELSE TASK.STATUS_CODE
    END                                         AS ACTIVITY_STATUS,

    CAST(NULLIF(TASK.PHYS_COMPLETE_PCT, '')
        AS DECIMAL(10,2))                        AS PHYSICAL_COMPLETE_PCT,

    CAST(NULLIF(TASK.TARGET_DRTN_HR_CNT, '')
        AS DECIMAL(18,6))                        AS PLANNED_DURATION_HRS,

    CAST(NULLIF(TASK.REMAIN_DRTN_HR_CNT, '')
        AS DECIMAL(18,6))                        AS REMAINING_DURATION_HRS,

    CAST(NULLIF(TASK.TOTAL_FLOAT_HR_CNT, '')
        AS DECIMAL(18,6))                        AS TOTAL_FLOAT_HRS,

    CAST(NULLIF(TASK.FREE_FLOAT_HR_CNT, '')
        AS DECIMAL(18,6))                        AS FREE_FLOAT_HRS,

    CASE
        WHEN TASK.STATUS_CODE = 'TK_Complete'
            THEN 'N'
        WHEN CAST(NULLIF(TASK.TOTAL_FLOAT_HR_CNT, '')
            AS DECIMAL(18,6)) <= 0
            THEN 'Y'
        WHEN NULLIF(TASK.TOTAL_FLOAT_HR_CNT, '') IS NULL
            THEN NULL
        ELSE 'N'
    END                                         AS ZERO_NEGATIVE_FLOAT_FLAG,

    TASK.DRIVING_PATH_FLAG                      AS DRIVING_PATH_FLAG,

    CAST(NULLIF(TASK.FLOAT_PATH, '')
        AS SIGNED)                              AS FLOAT_PATH,

    CAST(NULLIF(TASK.FLOAT_PATH_ORDER, '')
        AS SIGNED)                              AS FLOAT_PATH_ORDER,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.TARGET_START_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS PLANNED_START_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.TARGET_END_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS PLANNED_FINISH_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.ACT_START_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS ACTUAL_START_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.ACT_END_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS ACTUAL_FINISH_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.EARLY_START_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS EARLY_START_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.EARLY_END_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS EARLY_FINISH_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.LATE_START_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS LATE_START_DATE,

    STR_TO_DATE(
        NULLIF(TRIM(TASK.LATE_END_DATE), ''),
        '%Y-%m-%d %H:%i'
    )                                           AS LATE_FINISH_DATE,

    COALESCE(
        STR_TO_DATE(
            NULLIF(TRIM(TASK.ACT_END_DATE), ''),
            '%Y-%m-%d %H:%i'
        ),
        STR_TO_DATE(
            NULLIF(TRIM(TASK.REEND_DATE), ''),
            '%Y-%m-%d %H:%i'
        ),
        STR_TO_DATE(
            NULLIF(TRIM(TASK.EARLY_END_DATE), ''),
            '%Y-%m-%d %H:%i'
        )
    )                                           AS FORECAST_FINISH_DATE,

    DATEDIFF(
        COALESCE(
            STR_TO_DATE(
                NULLIF(TRIM(TASK.ACT_END_DATE), ''),
                '%Y-%m-%d %H:%i'
            ),
            STR_TO_DATE(
                NULLIF(TRIM(TASK.REEND_DATE), ''),
                '%Y-%m-%d %H:%i'
            ),
            STR_TO_DATE(
                NULLIF(TRIM(TASK.EARLY_END_DATE), ''),
                '%Y-%m-%d %H:%i'
            )
        ),
        STR_TO_DATE(
            NULLIF(TRIM(TASK.TARGET_END_DATE), ''),
            '%Y-%m-%d %H:%i'
        )
    )                                           AS FINISH_VARIANCE_DAYS,

    CAST(NULLIF(TASK.TARGET_WORK_QTY, '')
        AS DECIMAL(25,9))                        AS PLANNED_WORK_QTY,

    CAST(NULLIF(TASK.ACT_WORK_QTY, '')
        AS DECIMAL(25,9))                        AS ACTUAL_WORK_QTY,

    CAST(NULLIF(TASK.REMAIN_WORK_QTY, '')
        AS DECIMAL(25,9))                        AS REMAINING_WORK_QTY,

    CALENDAR.CLNDR_NAME                         AS CALENDAR_NAME,
    RSRC.RSRC_NAME                              AS PRIMARY_RESOURCE,

    COALESCE(TASKRSRC.RESOURCE_COUNT, 0)         AS RESOURCE_COUNT,
    COALESCE(TASKRSRC.PLANNED_COST, 0)           AS PLANNED_COST,
    COALESCE(TASKRSRC.ACTUAL_COST, 0)            AS ACTUAL_COST,
    COALESCE(TASKRSRC.REMAINING_COST, 0)         AS REMAINING_COST,

    COALESCE(TASKRSRC.ACTUAL_COST, 0)
    + COALESCE(TASKRSRC.REMAINING_COST, 0)       AS ESTIMATE_AT_COMPLETION,

    COALESCE(TASKRSRC.PLANNED_COST, 0)
    - COALESCE(TASKRSRC.ACTUAL_COST, 0)
    - COALESCE(TASKRSRC.REMAINING_COST, 0)       AS COST_VARIANCE_AT_COMPLETION

FROM P6_BRONZE.TASK TASK

LEFT JOIN P6_BRONZE.PROJECT PROJECT
    ON PROJECT.PROJ_ID = TASK.PROJ_ID

LEFT JOIN P6_BRONZE.PROJWBS PROJWBS
    ON PROJWBS.WBS_ID = TASK.WBS_ID
    AND PROJWBS.PROJ_ID = TASK.PROJ_ID

LEFT JOIN P6_BRONZE.CALENDAR CALENDAR
    ON CALENDAR.CLNDR_ID = TASK.CLNDR_ID

LEFT JOIN P6_BRONZE.RSRC RSRC
    ON RSRC.RSRC_ID = TASK.RSRC_ID

LEFT JOIN (
    SELECT
        PROJ_ID,
        TASK_ID,

        COUNT(DISTINCT NULLIF(RSRC_ID, ''))      AS RESOURCE_COUNT,

        SUM(
            CAST(NULLIF(TARGET_COST, '')
                AS DECIMAL(25,9))
        )                                      AS PLANNED_COST,

        SUM(
            COALESCE(
                CAST(NULLIF(ACT_REG_COST, '')
                    AS DECIMAL(25,9)), 0
            )
            + COALESCE(
                CAST(NULLIF(ACT_OT_COST, '')
                    AS DECIMAL(25,9)), 0
            )
        )                                      AS ACTUAL_COST,

        SUM(
            CAST(NULLIF(REMAIN_COST, '')
                AS DECIMAL(25,9))
        )                                      AS REMAINING_COST

    FROM P6_BRONZE.TASKRSRC

    GROUP BY
        PROJ_ID,
        TASK_ID

) TASKRSRC
    ON TASKRSRC.TASK_ID = TASK.TASK_ID
    AND TASKRSRC.PROJ_ID = TASK.PROJ_ID;