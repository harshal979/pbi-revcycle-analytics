CREATE TABLE [dbo].[dim_provider] (
    [provider_key]    INT          NOT NULL,
    [provider_code]   VARCHAR (10) NOT NULL,
    [department_name] VARCHAR (60) NOT NULL,
    [specialty]       VARCHAR (60) NOT NULL,
    [region]          VARCHAR (30) NOT NULL
);


GO

ALTER TABLE [dbo].[dim_provider]
    ADD CONSTRAINT [PK_dim_provider] PRIMARY KEY NONCLUSTERED ([provider_key] ASC) NOT ENFORCED;


GO