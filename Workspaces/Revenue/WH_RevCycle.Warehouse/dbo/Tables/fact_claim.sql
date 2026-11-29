CREATE TABLE [dbo].[fact_claim] (
    [claim_id]           BIGINT          NOT NULL,
    [service_date_key]   INT             NOT NULL,
    [posted_date_key]    INT             NOT NULL,
    [payer_key]          INT             NOT NULL,
    [provider_key]       INT             NOT NULL,
    [service_line_key]   INT             NOT NULL,
    [charge_amount]      DECIMAL (18, 2) NOT NULL,
    [allowed_amount]     DECIMAL (18, 2) NOT NULL,
    [paid_amount]        DECIMAL (18, 2) NOT NULL,
    [adjustment_amount]  DECIMAL (18, 2) NOT NULL,
    [is_denied]          BIT             NOT NULL,
    [denial_reason_code] VARCHAR (10)    NULL,
    [days_in_ar]         INT             NOT NULL
);


GO

ALTER TABLE [dbo].[fact_claim]
    ADD CONSTRAINT [FK_fact_claim_payer] FOREIGN KEY ([payer_key]) REFERENCES [dbo].[dim_payer] ([payer_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_claim]
    ADD CONSTRAINT [FK_fact_claim_provider] FOREIGN KEY ([provider_key]) REFERENCES [dbo].[dim_provider] ([provider_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_claim]
    ADD CONSTRAINT [FK_fact_claim_service_date] FOREIGN KEY ([service_date_key]) REFERENCES [dbo].[dim_date] ([date_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_claim]
    ADD CONSTRAINT [FK_fact_claim_service_line] FOREIGN KEY ([service_line_key]) REFERENCES [dbo].[dim_service_line] ([service_line_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_claim]
    ADD CONSTRAINT [PK_fact_claim] PRIMARY KEY NONCLUSTERED ([claim_id] ASC) NOT ENFORCED;


GO