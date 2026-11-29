CREATE TABLE [dbo].[dim_date] (
    [date_key]       INT          NOT NULL,
    [full_date]      DATE         NOT NULL,
    [year_number]    SMALLINT     NOT NULL,
    [quarter_number] SMALLINT     NOT NULL,
    [quarter_name]   VARCHAR (2)  NOT NULL,
    [month_number]   SMALLINT     NOT NULL,
    [month_name]     VARCHAR (12) NOT NULL,
    [month_year]     VARCHAR (10) NOT NULL,
    [day_of_month]   SMALLINT     NOT NULL,
    [day_of_week]    SMALLINT     NOT NULL,
    [day_name]       VARCHAR (12) NOT NULL,
    [is_weekend]     BIT          NOT NULL,
    [fiscal_year]    SMALLINT     NOT NULL,
    [fiscal_quarter] SMALLINT     NOT NULL
);


GO

ALTER TABLE [dbo].[dim_date]
    ADD CONSTRAINT [PK_dim_date] PRIMARY KEY NONCLUSTERED ([date_key] ASC) NOT ENFORCED;


GO