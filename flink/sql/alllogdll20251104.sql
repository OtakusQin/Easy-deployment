/*注释，此为可在flink命令行输入./sql-client.sh -f /opt/flink/sql/alllogdll20251104.sql直接执行的版本，注意多次输入会多次创建.*/
/*对于工具主题nothingness（虚无），使用了kafka-configs.sh --bootstrap-server 192.168.45.75:19092,192.168.45.75:29092,192.168.45.75:39092 --entity-type topics --entity-name nothingness --alter --add-config retention.ms=1
 命令来令任何信息留存时间为1ms，从而禁止任何用户对这个主题的写入*/
CREATE TABLE http_hit_logs (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),

    detailAdd ROW< 
        hitReqBody STRING, 
        hitReqHeader STRING, 
        hitRespBody STRING, 
        hitRespHeader STRING
    >,
    fileAddList ARRAY<ROW<
        fileType VARCHAR(256),
        fileUrl VARCHAR(256)
    >>,
    modelAddList ARRAY<ROW<
        reqBodyHitContentRange VARCHAR(256),
        reqBodyHitModelId VARCHAR(256),
        reqBodyHitModelVersion VARCHAR(256),
        respBodyHitContentRange VARCHAR(256),
        respBodyHitModelId VARCHAR(256),
        respBodyHitModelVersion VARCHAR(256)
    >>,
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionReqMethod INT,
    sessionReqUrl VARCHAR(1024),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
) WITH (
    'connector' = 'kafka',
    'topic' = 'HttpHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE http_hit_logs_id (
    log_id VARCHAR(128),
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),

    detailAdd ROW< 
        hitReqBody STRING, 
        hitReqHeader STRING, 
        hitRespBody STRING, 
        hitRespHeader STRING
    >,
    fileAddList ARRAY<ROW<
        fileType VARCHAR(256),
        fileUrl VARCHAR(256)
    >>,
    modelAddList ARRAY<ROW<
        reqBodyHitContentRange VARCHAR(256),
        reqBodyHitModelId VARCHAR(256),
        reqBodyHitModelVersion VARCHAR(256),
        respBodyHitContentRange VARCHAR(256),
        respBodyHitModelId VARCHAR(256),
        respBodyHitModelVersion VARCHAR(256)
    >>,
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionReqMethod INT,
    sessionReqUrl VARCHAR(1024),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
) WITH (
    'connector' = 'kafka',
    'topic' = 'Httplogidadd',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);
CREATE TABLE http_main_table (
    log_id VARCHAR(128),
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionReqMethod INT,
    sessionReqUrl VARCHAR(1024),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'HttpHitLog',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );
CREATE TABLE http_detail_table (  
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    hitReqBody STRING,
    hitReqHeader STRING,
    hitRespBody STRING,
    hitRespHeader STRING  
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'HttpHitDetailAdd',
   'username' = 'root',
   'password' = 'elysia'
 );

CREATE TABLE http_file_add_table (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    fileType VARCHAR(256),
    fileUrl VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'HitLogFileAdd',
   'username' = 'root',
   'password' = 'elysia'
 );

CREATE TABLE http_model_add_table (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    reqBodyHitContentRange VARCHAR(256),
    reqBodyHitModelId VARCHAR(256),
    reqBodyHitModelVersion VARCHAR(256),
    respBodyHitContentRange VARCHAR(256),
    respBodyHitModelId VARCHAR(256),
    respBodyHitModelVersion VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'HttpHitModelAdd',
   'username' = 'root',
   'password' = 'elysia'
 );
 
CREATE TABLE FtpHitLog (
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    fileAddList ARRAY<ROW<
        fileType VARCHAR(256),
        fileUrl VARCHAR(1024)
    >>,
    modelAddList ARRAY<ROW< 
        hitContentRange VARCHAR(256),
        hitModelId VARCHAR(256), 
        hitModelVersion VARCHAR(256) 
    >>,
    
    sessionClientByte BIGINT,
    sessionCommand INT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileUrl VARCHAR(1024),
    sessionHitContent STRING,
    sessionPassword VARCHAR(256),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sessionUsername VARCHAR(256),
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
    
) WITH (
    'connector' = 'kafka',
    'topic' = 'FtpHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE FtpHitLog_id (
    log_id VARCHAR(128),
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    fileAddList ARRAY<ROW<
        fileType VARCHAR(256),
        fileUrl VARCHAR(1024)
    >>,
    modelAddList ARRAY<ROW< 
        hitContentRange VARCHAR(256),
        hitModelId VARCHAR(256), 
        hitModelVersion VARCHAR(256) 
    >>,
    sessionClientByte BIGINT,
    sessionCommand INT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileUrl VARCHAR(1024),
    sessionHitContent STRING,
    sessionPassword VARCHAR(256),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sessionUsername VARCHAR(256),
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
    
) WITH (
    'connector' = 'kafka',
    'topic' = 'Ftplogidadd',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE FtpHitLogAdd (
    log_id VARCHAR(128),
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    sessionClientByte BIGINT,
    sessionCommand INT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileUrl VARCHAR(1024),
    sessionHitContent STRING,
    sessionPassword VARCHAR(256),
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sessionUsername VARCHAR(256),
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'FtpHitLogAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);
 
CREATE TABLE FtpHitLogFileAdd (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    fileType VARCHAR(256),
    fileUrl VARCHAR(1024)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'FtpHitLogFileAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);

CREATE TABLE FtpHitModelAdd (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    hitContentRange VARCHAR(256),
    hitModelId VARCHAR(256), 
    hitModelVersion VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'FtpHitModelAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);

CREATE TABLE TransferFile (
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    modelIdAddList ARRAY<ROW< 
        hitModelId VARCHAR(256), 
        hitModelVersion VARCHAR(256) 
    >>,
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileType VARCHAR(256),
    sessionFileUrl VARCHAR(1024),
    sessionProtocol INT,
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
) WITH (
    'connector' = 'kafka',
    'topic' = 'TransferFile',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);
CREATE TABLE TransferFile_id (
    log_id VARCHAR(128),
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    modelIdAddList ARRAY<ROW< 
        hitModelId VARCHAR(256), 
        hitModelVersion VARCHAR(256) 
    >>,
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileType VARCHAR(256),
    sessionFileUrl VARCHAR(1024),
    sessionProtocol INT,
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
) WITH (
    'connector' = 'kafka',
    'topic' = 'Filelogidadd',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);
CREATE TABLE TransferFileAdd (
    log_id VARCHAR(128),
    destCity VARCHAR(256),
    destCountry VARCHAR(256),
    destCounty VARCHAR(256),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    destProvince VARCHAR(256),
    sessionClientByte BIGINT,
    sessionDataFlow INT,
    sessionDirection INT,
    sessionFileType VARCHAR(256),
    sessionFileUrl VARCHAR(1024),
    sessionProtocol INT,
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(256),
    sourceCountry VARCHAR(256),
    sourceCounty VARCHAR(256),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT,
    sourceProvince VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'TransferFileAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );
 
CREATE TABLE TransferFileHitModelAdd (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    hitModelId VARCHAR(256), 
    hitModelVersion VARCHAR(256)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'TransferFileHitModelAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );

CREATE TABLE EmailHitLog (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    fileAddList ARRAY<ROW<
        fileType VARCHAR(32),
        fileUrl VARCHAR(1024)
    >>,
    modelAddList ARRAY<ROW< 
        hitContentRange VARCHAR(128),
        hitModelId VARCHAR(32), 
        hitModelVersion VARCHAR(64) 
    >>,
    sessionClientByte BIGINT ,
    sessionDataFlow INT ,
    sessionDirection INT ,
    sessionHitContent STRING,
    sessionProtocol INT,
    sessionRecipient VARCHAR(1024),
    sessionSender VARCHAR(1024),
    sessionServerByte BIGINT ,
    sessionSubject VARCHAR(1024),
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
) WITH (
    'connector' = 'kafka',
    'topic' = 'EmailHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE EmailHitLog_id (
    log_id VARCHAR(128),
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    fileAddList ARRAY<ROW<
        fileType VARCHAR(32),
        fileUrl VARCHAR(1024)
    >>,
    modelAddList ARRAY<ROW< 
        hitContentRange VARCHAR(128),
        hitModelId VARCHAR(32), 
        hitModelVersion VARCHAR(64) 
    >>,
    sessionClientByte BIGINT ,
    sessionDataFlow INT ,
    sessionDirection INT ,
    sessionHitContent STRING,
    sessionProtocol INT,
    sessionRecipient VARCHAR(1024),
    sessionSender VARCHAR(1024),
    sessionServerByte BIGINT ,
    sessionSubject VARCHAR(1024),
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
) WITH (
    'connector' = 'kafka',
    'topic' = 'Emaillogidadd',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE EmailHitLogAdd (
    log_id VARCHAR(128),
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT ,
    sessionDataFlow INT ,
    sessionDirection INT ,
    sessionHitContent STRING,
    sessionProtocol INT,
    sessionRecipient VARCHAR(1024),
    sessionSender VARCHAR(1024),
    sessionServerByte BIGINT ,
    sessionSubject VARCHAR(1024),
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'EmailHitLogAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);
 
CREATE TABLE EmailHitFileAdd (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    fileType VARCHAR(32),
    fileUrl VARCHAR(1024)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'EmailHitFileAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);

CREATE TABLE EmailHitModelAdd (
    log_id VARCHAR(128),
    sessionTime TIMESTAMP,
    hitContentRange VARCHAR(128),
    hitModelId VARCHAR(32), 
    hitModelVersion VARCHAR(64)
)WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'EmailHitModelAdd',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
);

CREATE TABLE medical_dcm_log (
    Body_Part_Examined VARCHAR(256),
    `date` TIMESTAMP,
    Implementation_Version_Name VARCHAR(64),
    Institution_Name VARCHAR(256),
    Manufacturer VARCHAR(64),
    Manufacturers_Model_Name VARCHAR(64),
    Modality VARCHAR(64),
    Operators_Name VARCHAR(128),
    Patients_Birth_Date VARCHAR(32),
    Patients_Name VARCHAR(64),
    Patients_Sex VARCHAR(32),
    Patients_Weight VARCHAR(64),
    Pregnancy_Status VARCHAR(128),
    Referring_Physicians_Name VARCHAR(128),
    SOP_Instance_UID VARCHAR(256),
    Series_Date VARCHAR(256),
    Series_Description VARCHAR(256),
    Series_Instance_UID VARCHAR(256),
    Series_Time VARCHAR(256),
    Study_Date VARCHAR(32),
    Study_Description VARCHAR(256),
    Study_ID VARCHAR(256),
    Study_Instance_UID VARCHAR(256),
    Study_Time VARCHAR(256),
    destIp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    sourceIp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT
) WITH (
    'connector' = 'kafka',
    'topic' = 'DcmHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);


CREATE TABLE medical_imaging_log (
    Body_Part_Examined VARCHAR(256),
    `date` TIMESTAMP,
    Implementation_Version_Name VARCHAR(64),
    Institution_Name VARCHAR(256),
    Manufacturer VARCHAR(64),
    Manufacturers_Model_Name VARCHAR(64),
    Modality VARCHAR(64),
    Operators_Name VARCHAR(128),
    Patients_Birth_Date VARCHAR(32),
    Patients_Name VARCHAR(64),
    Patients_Sex VARCHAR(32),
    Patients_Weight VARCHAR(64),
    Pregnancy_Status VARCHAR(128),
    Referring_Physicians_Name VARCHAR(128),
    SOP_Instance_UID VARCHAR(256),
    Series_Date VARCHAR(256),
    Series_Description VARCHAR(256),
    Series_Instance_UID VARCHAR(256),
    Series_Time VARCHAR(256),
    Study_Date VARCHAR(32),
    Study_Description VARCHAR(256),
    Study_ID VARCHAR(256),
    Study_Instance_UID VARCHAR(256),
    Study_Time VARCHAR(256),
    destIp VARCHAR(256),
    destLocation VARCHAR(256),
    destPort INT,
    sourceIp VARCHAR(256),
    sourceLocation VARCHAR(256),
    sourcePort INT
)
WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'medical_imaging_log',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );

CREATE TABLE BlackIpLog (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT,
    bmdhmdid BIGINT,
    sessionServerByte BIGINT,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64) ,
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64)
) WITH (
    'connector' = 'kafka',
    'topic' = 'BlackIpHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);


CREATE TABLE BlackIpLogAdd (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT ,
    bmdhmdid BIGINT,
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64),
    sourceCountry VARCHAR(64),
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT ,
    sourceProvince VARCHAR(64)
)
WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'BlackIpLog',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );

CREATE TABLE DatabaseLog (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT ,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT ,
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) ,
    sourceCountry VARCHAR(64) ,
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64),
    protocol VARCHAR(20),
    sequence INT,
    command VARCHAR(64),
    key VARCHAR(10000),
    res_info STRING
) WITH (
    'connector' = 'kafka',
    'topic' = 'DatabaseHitLog',
    'properties.bootstrap.servers' = '172.17.0.1:19092,172.17.0.1:29092,172.17.0.1:39092',
    'format' = 'json',
    'scan.startup.mode' = 'latest-offset'
);

CREATE TABLE DatabaseLogAdd (
    destCity VARCHAR(64),
    destCountry VARCHAR(64),
    destCounty VARCHAR(64),
    destIp VARCHAR(256),
    destIsp VARCHAR(256),
    destLocation VARCHAR(64),
    destPort INT ,
    destProvince VARCHAR(64),
    sessionClientByte BIGINT ,
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) ,
    sourceCountry VARCHAR(64) ,
    sourceCounty VARCHAR(64),
    sourceIp VARCHAR(256),
    sourceIsp VARCHAR(256),
    sourceLocation VARCHAR(64),
    sourcePort INT,
    sourceProvince VARCHAR(64),
    protocol VARCHAR(20),
    sequence INT,
    command VARCHAR(64),
    key VARCHAR(10000),
    res_info STRING
)
WITH (
   'connector' = 'jdbc',
   'url' = 'jdbc:mysql://172.17.0.1:13306/flow_logs',
   'table-name' = 'DatabaseLog',
   'username' = 'root',
   'password' = 'elysia',
   'driver' = 'com.mysql.cj.jdbc.Driver'
 );
 
INSERT INTO http_hit_logs_id
SELECT
    UUID() AS log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    detailAdd,
    fileAddList,
    modelAddList,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionReqMethod,
    sessionReqUrl,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM http_hit_logs;


INSERT INTO http_main_table
SELECT
    log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionReqMethod,
    sessionReqUrl,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM http_hit_logs_id;
INSERT INTO http_detail_table
SELECT
    log_id,
    sessionTime,
    detailAdd.hitReqBody,
    detailAdd.hitReqHeader,
    detailAdd.hitRespBody,
    detailAdd.hitRespHeader
FROM http_hit_logs_id;
INSERT INTO http_file_add_table
SELECT 
    log_id,
    sessionTime,
    file.fileType,
    file.fileUrl
FROM http_hit_logs_id 
CROSS JOIN UNNEST(fileAddList) AS file(fileType, fileUrl);
INSERT INTO http_model_add_table
SELECT
    log_id,
    sessionTime,
    model.reqBodyHitContentRange,
    model.reqBodyHitModelId,
    model.reqBodyHitModelVersion,
    model.respBodyHitContentRange,
    model.respBodyHitModelId,
    model.respBodyHitModelVersion
FROM http_hit_logs_id
CROSS JOIN UNNEST(modelAddList) AS model(
    reqBodyHitContentRange, 
    reqBodyHitModelId, 
    reqBodyHitModelVersion, 
    respBodyHitContentRange, 
    respBodyHitModelId, 
    respBodyHitModelVersion
);

INSERT INTO FtpHitLog_id
SELECT
    UUID() AS log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    fileAddList,
    modelAddList,
    sessionClientByte,
    sessionCommand,
    sessionDataFlow,
    sessionDirection,
    sessionFileUrl,
    sessionHitContent,
    sessionPassword,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sessionUsername,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM FtpHitLog;

INSERT INTO FtpHitLogAdd
SELECT
    log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    sessionCommand,
    sessionDataFlow,
    sessionDirection,
    sessionFileUrl,
    sessionHitContent,
    sessionPassword,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sessionUsername,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM FtpHitLog_id;
INSERT INTO FtpHitLogFileAdd
SELECT 
    log_id,
    sessionTime,
    fileType,
    fileUrl
FROM FtpHitLog_id 
CROSS JOIN UNNEST(fileAddList) AS file(fileType, fileUrl);

INSERT INTO FtpHitModelAdd
SELECT 
    log_id,
    sessionTime,
    model.hitContentRange,
    model.hitModelId,
    model.hitModelVersion
FROM FtpHitLog_id 
CROSS JOIN UNNEST(modelAddList) AS model(
    hitContentRange,
    hitModelId,
    hitModelVersion
);

INSERT INTO TransferFile_id
SELECT
    UUID() AS log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    modelIdAddList,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionFileType,
    sessionFileUrl,
    sessionProtocol,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM TransferFile;
INSERT INTO TransferFileAdd
SELECT
    log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionFileType,
    sessionFileUrl,
    sessionProtocol,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM TransferFile_id;

INSERT INTO TransferFileHitModelAdd
SELECT
    log_id,
    sessionTime,
    model.hitModelId , 
    model.hitModelVersion
FROM TransferFile_id
CROSS JOIN UNNEST(modelIdAddList) AS model(hitModelId, hitModelVersion);

INSERT INTO EmailHitLog_id
SELECT
    UUID() AS log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    fileAddList,
    modelAddList,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionHitContent,
    sessionProtocol,
    sessionRecipient,
    sessionSender,
    sessionServerByte,
    sessionSubject,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM EmailHitLog;

INSERT INTO EmailHitLogAdd
SELECT
    log_id,
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    sessionDataFlow,
    sessionDirection,
    sessionHitContent,
    sessionProtocol,
    sessionRecipient,
    sessionSender,
    sessionServerByte,
    sessionSubject,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM EmailHitLog_id;
INSERT INTO EmailHitFileAdd
SELECT 
    log_id,
    sessionTime,
    fileType,
    fileUrl
FROM EmailHitLog_id 
CROSS JOIN UNNEST(fileAddList) AS file(fileType, fileUrl);

INSERT INTO EmailHitModelAdd
SELECT 
    log_id,
    sessionTime,
    model.hitContentRange,
    model.hitModelId,
    model.hitModelVersion
FROM EmailHitLog_id 
CROSS JOIN UNNEST(modelAddList) AS model(
    hitContentRange,
    hitModelId,
    hitModelVersion
);

INSERT INTO medical_imaging_log
SELECT
    Body_Part_Examined,
    `date`,
    Implementation_Version_Name,
    Institution_Name,
    Manufacturer,
    Manufacturers_Model_Name,
    Modality,
    Operators_Name,
    Patients_Birth_Date,
    Patients_Name,
    Patients_Sex,
    Patients_Weight,
    Pregnancy_Status,
    Referring_Physicians_Name,
    SOP_Instance_UID,
    Series_Date,
    Series_Description,
    Series_Instance_UID,
    Series_Time,
    Study_Date,
    Study_Description,
    Study_ID,
    Study_Instance_UID,
    Study_Time,
    destIp,
    destLocation,
    destPort,
    sourceIp,
    sourceLocation,
    sourcePort
FROM medical_dcm_log;

INSERT INTO BlackIpLogAdd
SELECT
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    bmdhmdid,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince
FROM BlackIpLog;

INSERT INTO DatabaseLogAdd
SELECT
    destCity,
    destCountry,
    destCounty,
    destIp,
    destIsp,
    destLocation,
    destPort,
    destProvince,
    sessionClientByte,
    sessionServerByte,
    sessionTime,
    sessionTotalByte,
    sourceCity,
    sourceCountry,
    sourceCounty,
    sourceIp,
    sourceIsp,
    sourceLocation,
    sourcePort,
    sourceProvince,
    protocol,
    sequence,
    command,
    key,
    res_info
FROM DatabaseLog;