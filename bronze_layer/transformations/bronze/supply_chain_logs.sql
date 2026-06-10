CREATE OR REFRESH STREAMING TABLE supply_chain_etl.bronze.raw_access_logs
COMMENT 'Raw access logs'
AS

SELECT *
FROM STREAM(
    read_files(
        '/Volumes/supply_chain_etl/default/raw/logs',
        format => 'csv',
        header => true,
        inferSchema => true
    )
);