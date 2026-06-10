CREATE OR REFRESH STREAMING TABLE supply_chain_etl.bronze.supply_chain_metadata
COMMENT 'Raw access logs'
AS

SELECT *
FROM STREAM(
    read_files(
        '/Volumes/supply_chain_etl/default/raw/metadata',
        format => 'csv',
        header => true,
        inferSchema => true
    )
);