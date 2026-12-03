CREATE OR REPLACE VIEW P6_SILVER.V_SCHEDULE_EXCEPTIONS AS
SELECT
    PROJ_ID,
    PROJECT_NAME,
    WBS_ID,
    WBS_NAME,
    TASK_ID,
    ACTIVITY_CODE,
    ACTIVITY_NAME,
    ACTIVITY_STATUS,
    PHYSICAL_COMPLETE_PCT,
    PLANNED_START_DATE,
    PLANNED_FINISH_DATE,
    ACTUAL_START_DATE,
    ACTUAL_FINISH_DATE,
    FORECAST_FINISH_DATE,
    FINISH_VARIANCE_DAYS,
    TOTAL_FLOAT_HRS,
    REMAINING_DURATION_HRS,
    DRIVING_PATH_FLAG,
    PLANNED_COST,
    ACTUAL_COST,
    REMAINING_COST,
    ESTIMATE_AT_COMPLETION,
    COST_VARIANCE_AT_COMPLETION,

    CASE
        WHEN PLANNED_COST = 0
            AND ESTIMATE_AT_COMPLETION > 0
            THEN 'Unbudgeted'

        WHEN COST_VARIANCE_AT_COMPLETION >= 0
            THEN 'None'

        WHEN ABS(COST_VARIANCE_AT_COMPLETION)
            / NULLIF(PLANNED_COST, 0) >= 0.10
            THEN 'High'

        WHEN ABS(COST_VARIANCE_AT_COMPLETION)
            / NULLIF(PLANNED_COST, 0) >= 0.05
            THEN 'Medium'

        ELSE 'Low'
    END                                         AS COST_RISK_LEVEL,

    CASE
        WHEN FINISH_VARIANCE_DAYS > 0 THEN 'Y'
        ELSE 'N'
    END                                     AS SCHEDULE_DELAY_FLAG,

    CASE
        WHEN COST_VARIANCE_AT_COMPLETION < 0 THEN 'Y'
        ELSE 'N'
    END                                     AS COST_OVERRUN_FLAG,

    CASE
        WHEN ACTIVITY_STATUS = 'Completed'
            THEN 'N'
        WHEN TOTAL_FLOAT_HRS <= 0
            THEN 'Y'
        ELSE 'N'
    END                                     AS CRITICAL_FLOAT_FLAG,

    CASE
        WHEN ACTIVITY_STATUS = 'Completed'
            THEN 'Completed'
        WHEN TOTAL_FLOAT_HRS <= 0
            AND FINISH_VARIANCE_DAYS > 0
            THEN 'Critical'
        WHEN TOTAL_FLOAT_HRS <= 0
            THEN 'High'
        WHEN FINISH_VARIANCE_DAYS > 0
            THEN 'Medium'
        ELSE 'Low'
    END                                     AS SCHEDULE_RISK_LEVEL

FROM P6_SILVER.V_ACTIVITY_SCHEDULE

WHERE
    FINISH_VARIANCE_DAYS > 0
    OR COST_VARIANCE_AT_COMPLETION < 0
    OR ZERO_NEGATIVE_FLOAT_FLAG = 'Y';