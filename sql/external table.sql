CREATE MASTER KEY ENCRYPTION BY PASSWORD ='charvi@123'

CREATE DATABASE SCOPED CREDENTIAL cred_char
WITH IDENTITY = 'Managed Identity'

CREATE EXTERNAL DATA SOURCE source_silver
WITH(
    LOCATION = 'https://awsssawstoragedatalake.blob.core.windows.net/silver',
    CREDENTIAL = cred_char
)

