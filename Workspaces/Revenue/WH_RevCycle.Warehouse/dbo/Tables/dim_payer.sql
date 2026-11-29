CREATE TABLE [dbo].[dim_payer] (
    [payer_key]     INT          NOT NULL,
    [payer_code]    VARCHAR (10) NOT NULL,
    [payer_name]    VARCHAR (60) NOT NULL,
    [payer_type]    VARCHAR (30) NOT NULL,
    [contract_tier] VARCHAR (1)  NOT NULL
);


GO

ALTER TABLE [dbo].[dim_payer]
    ADD CONSTRAINT [PK_dim_payer] PRIMARY KEY NONCLUSTERED ([payer_key] ASC) NOT ENFORCED;


GO