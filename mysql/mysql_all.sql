/*Mysql:
SOURCE /tmp/mysql_all.sql; */


CREATE DATABASE IF NOT EXISTS flow_logs;


USE flow_logs;

/*HTTP:*/
CREATE TABLE HttpHitLog (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    destCity VARCHAR(64) DEFAULT '',
    destCountry VARCHAR(64) DEFAULT '',
    destCounty VARCHAR(64) DEFAULT '',
    destIp VARCHAR(256) DEFAULT '',
    destIsp VARCHAR(256) DEFAULT '',
    destLocation VARCHAR(64) DEFAULT '',
    destPort INT DEFAULT NULL,
    destProvince VARCHAR(64) DEFAULT '',
    sessionClientByte BIGINT ,
    sessionDataFlow INT ,
    sessionDirection INT ,
    sessionReqMethod INT DEFAULT 0,
    sessionReqUrl VARCHAR(1024) DEFAULT '',
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) DEFAULT '',
    sourceCountry VARCHAR(64) DEFAULT '',
    sourceCounty VARCHAR(64) DEFAULT '',
    sourceIp VARCHAR(256) DEFAULT '',
    sourceIsp VARCHAR(256) DEFAULT '',
    sourceLocation VARCHAR(64) DEFAULT '',
    sourcePort INT DEFAULT NULL,
    sourceProvince VARCHAR(64) DEFAULT ''
);



CREATE TABLE HttpHitDetailAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    hitReqBody TEXT,
    hitReqHeader TEXT,
    hitRespBody TEXT,
    hitRespHeader TEXT
);

CREATE TABLE HitLogFileAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    fileType VARCHAR(256) DEFAULT '',
    fileUrl VARCHAR(256)
);

CREATE TABLE HttpHitModelAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    reqBodyHitContentRange VARCHAR(256) DEFAULT '',
    reqBodyHitModelId VARCHAR(256) DEFAULT '',
    reqBodyHitModelVersion VARCHAR(256) DEFAULT '',
    respBodyHitContentRange VARCHAR(256) DEFAULT '',
    respBodyHitModelId VARCHAR(256) DEFAULT '',
    respBodyHitModelVersion VARCHAR(256) DEFAULT ''
);

/*文件还原:*/

CREATE TABLE TransferFileAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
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
);

CREATE TABLE TransferFileHitModelAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    hitModelId VARCHAR(256),
    hitModelVersion VARCHAR(256)
);   

/*FTP:*/

CREATE TABLE FtpHitLogAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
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
    sessionHitContent TEXT,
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
); 


CREATE TABLE FtpHitLogFileAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    fileType VARCHAR(256),
    fileUrl VARCHAR(1024)
);  



CREATE TABLE FtpHitModelAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    hitContentRange VARCHAR(256),
    hitModelId VARCHAR(256), 
    hitModelVersion VARCHAR(256)
);  

/*Email:*/
CREATE TABLE EmailHitLogAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    destCity VARCHAR(64) DEFAULT '',
    destCountry VARCHAR(64) DEFAULT '',
    destCounty VARCHAR(64) DEFAULT '',
    destIp VARCHAR(256) DEFAULT '',
    destIsp VARCHAR(256) DEFAULT '',
    destLocation VARCHAR(64) DEFAULT '',
    destPort INT DEFAULT NULL,
    destProvince VARCHAR(64) DEFAULT '',
    sessionClientByte BIGINT ,
    sessionDataFlow INT ,
    sessionDirection INT ,
    sessionHitContent TEXT,
    sessionProtocol INT,
    sessionRecipient VARCHAR(1024),
    sessionSender VARCHAR(1024),
    sessionServerByte BIGINT ,
    sessionSubject VARCHAR(1024),
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) DEFAULT '',
    sourceCountry VARCHAR(64) DEFAULT '',
    sourceCounty VARCHAR(64) DEFAULT '',
    sourceIp VARCHAR(256) DEFAULT '',
    sourceIsp VARCHAR(256) DEFAULT '',
    sourceLocation VARCHAR(64) DEFAULT '',
    sourcePort INT DEFAULT NULL,
    sourceProvince VARCHAR(64) DEFAULT ''
);

CREATE TABLE EmailHitModelAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    hitContentRange VARCHAR(128),
    hitModelId VARCHAR(32), 
    hitModelVersion VARCHAR(64)
);
CREATE TABLE EmailHitFileAdd (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    log_id VARCHAR(128),
    probe_id BIGINT,
    sessionTime TIMESTAMP,
    fileType VARCHAR(32),
    fileUrl VARCHAR(1024)
);  
/*Dcm:*/
CREATE TABLE medical_imaging_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    probe_id BIGINT,
    Body_Part_Examined VARCHAR(256),
    date TIMESTAMP,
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
);
/*BlackIp*/
CREATE TABLE BlackIpLog (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    probe_id BIGINT,
    destCity VARCHAR(64) DEFAULT '',
    destCountry VARCHAR(64) DEFAULT '',
    destCounty VARCHAR(64) DEFAULT '',
    destIp VARCHAR(256) DEFAULT '',
    destIsp VARCHAR(256) DEFAULT '',
    destLocation VARCHAR(64) DEFAULT '',
    destPort INT DEFAULT NULL,
    destProvince VARCHAR(64) DEFAULT '',
    sessionClientByte BIGINT ,
    bmdhmdid BIGINT,
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) DEFAULT '',
    sourceCountry VARCHAR(64) DEFAULT '',
    sourceCounty VARCHAR(64) DEFAULT '',
    sourceIp VARCHAR(256) DEFAULT '',
    sourceIsp VARCHAR(256) DEFAULT '',
    sourceLocation VARCHAR(64) DEFAULT '',
    sourcePort INT DEFAULT NULL,
    sourceProvince VARCHAR(64) DEFAULT ''
);
/*Database*/
CREATE TABLE DatabaseLog (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    probe_id BIGINT,
    destCity VARCHAR(64) DEFAULT '',
    destCountry VARCHAR(64) DEFAULT '',
    destCounty VARCHAR(64) DEFAULT '',
    destIp VARCHAR(256) DEFAULT '',
    destIsp VARCHAR(256) DEFAULT '',
    destLocation VARCHAR(64) DEFAULT '',
    destPort INT DEFAULT NULL,
    destProvince VARCHAR(64) DEFAULT '',
    sessionClientByte BIGINT ,
    sessionServerByte BIGINT ,
    sessionTime TIMESTAMP,
    sessionTotalByte BIGINT,
    sourceCity VARCHAR(64) DEFAULT '',
    sourceCountry VARCHAR(64) DEFAULT '',
    sourceCounty VARCHAR(64) DEFAULT '',
    sourceIp VARCHAR(256) DEFAULT '',
    sourceIsp VARCHAR(256) DEFAULT '',
    sourceLocation VARCHAR(64) DEFAULT '',
    sourcePort INT DEFAULT NULL,
    sourceProvince VARCHAR(64) DEFAULT '',
    protocol VARCHAR(20) DEFAULT '',
    sequence INT,
    command VARCHAR(64) DEFAULT '',
    `key`  VARCHAR(10000) DEFAULT '',
    res_info JSON
);