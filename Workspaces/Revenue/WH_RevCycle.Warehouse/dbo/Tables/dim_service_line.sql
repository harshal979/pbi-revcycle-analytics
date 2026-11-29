CREATE TABLE [dbo].[dim_service_line] (
    [service_line_key]  INT          NOT NULL,
    [service_line_code] VARCHAR (10) NOT NULL,
    [service_line_name] VARCHAR (60) NOT NULL,
    [care_setting]      VARCHAR (30) NOT NULL
);


GO

ALTER TABLE [dbo].[dim_service_line]
    ADD CONSTRAINT [PK_dim_service_line] PRIMARY KEY NONCLUSTERED ([service_line_key] ASC) NOT ENFORCED;


GO