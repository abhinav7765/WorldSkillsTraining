USE [BelleCroissantLyonnais];
GO

-- ========================================
-- Table: Promotions
-- ========================================

CREATE TABLE dbo.Promotions (
    PromotionId INT IDENTITY(1,1) PRIMARY KEY,
    PromotionName NVARCHAR(100) NOT NULL,
    DiscountType NVARCHAR(20) NOT NULL 
        CHECK (DiscountType IN ('Percentage', 'FixedAmount')),
    DiscountValue DECIMAL(10,2) NOT NULL 
        CHECK (DiscountValue > 0),
    ApplicableProducts NVARCHAR(MAX) NULL, -- Comma-separated list of product IDs
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    MinimumOrderValue DECIMAL(10,2) NULL 
        CHECK (MinimumOrderValue >= 0),
    Priority INT NOT NULL DEFAULT (0), -- Priority for conflict resolution
    QuantityBasedRules NVARCHAR(MAX) NULL -- JSON structure for quantity-based discounts
);
GO

-- ========================================
-- Table: QuantityBasedRuleDetails
-- ========================================

CREATE TABLE dbo.QuantityBasedRuleDetails (
    RuleId INT IDENTITY(1,1) PRIMARY KEY,
    PromotionId INT NOT NULL,
    MinQuantity INT NOT NULL CHECK (MinQuantity > 0),
    DiscountValue DECIMAL(10,2) NOT NULL CHECK (DiscountValue > 0),
    CONSTRAINT FK_QuantityBasedRuleDetails_Promotions 
        FOREIGN KEY (PromotionId) REFERENCES dbo.Promotions(PromotionId)
);
GO

-- ========================================
-- Table: LoyaltyProgram
-- ========================================

CREATE TABLE dbo.LoyaltyProgram (
    AccountId UNIQUEIDENTIFIER PRIMARY KEY, -- Changed from INT to match Account.AccountId
    Points INT NOT NULL DEFAULT (0) CHECK (Points >= 0),
    MembershipTier INT NOT NULL DEFAULT (1) CHECK (MembershipTier IN (1, 2, 3)), -- 1: Basic, 2: Silver, 3: Gold
    CONSTRAINT FK_LoyaltyProgram_Account 
        FOREIGN KEY (AccountId) REFERENCES dbo.Account(AccountId)
);
GO

-- ========================================
-- Table: CarLimitedOption
-- ========================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CarLimitedOption](
	[CarLimitedOptionId] [uniqueidentifier] NOT NULL,
	[CarTypeId] [uniqueidentifier] NOT NULL,
	[EquipmentId] [uniqueidentifier] NOT NULL
) ON [PRIMARY]
GO

-- ========================================
-- Table: CarType
-- ========================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CarType](
	[CarTypeId] [uniqueidentifier] NOT NULL,
	[Code] [nvarchar](255) NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
	[Description] [nvarchar](511) NOT NULL,
	[Price] [decimal](18, 4) NOT NULL
) ON [PRIMARY]
GO

-- ========================================
-- Table: Equipment
-- ========================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Equipment](
	[EquipmentId] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
	[Description] [nvarchar](511) NOT NULL,
	[Price] [decimal](18, 4) NOT NULL,
	[Type] [int] NOT NULL
) ON [PRIMARY]
GO

INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'cf9310a7-fa8a-4111-9fc8-23c1e08aece7', N'b9643e30-1157-43c7-b972-032e8abc9017', N'41bc7042-4533-40f5-abd9-4da41b1e6c26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'c55ce673-cc2f-4aa3-9ded-cfc7fd327b72', N'b9643e30-1157-43c7-b972-032e8abc9017', N'bb5b40f9-a6d7-4ea0-9d2b-99f864375d26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'e7208075-406c-4414-9e4b-5fc5bc553f49', N'b9643e30-1157-43c7-b972-032e8abc9017', N'4561e8e0-1474-4892-9cec-31f99353f7b1')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'fd74073d-6e88-4536-930a-1740f35bcdf1', N'b9643e30-1157-43c7-b972-032e8abc9017', N'13ebc3fc-b0f8-4b1a-858e-f49ad0485396')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'306c231f-e0ba-486a-b9d3-4bc839fcfe20', N'b9643e30-1157-43c7-b972-032e8abc9017', N'c7377aa3-0f92-4640-8feb-b2966f7c90bd')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'd2489e12-1217-4da8-a925-92fcb2055c67', N'b9643e30-1157-43c7-b972-032e8abc9017', N'e4b35ab1-5033-4120-b6f2-92b4bac24499')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'404a07b6-aa7f-4169-ac99-a564fc6b55d2', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'41bc7042-4533-40f5-abd9-4da41b1e6c26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'9ac7022d-c866-4087-b586-a47c35fa6c71', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'bb5b40f9-a6d7-4ea0-9d2b-99f864375d26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'9ad49dd1-a7fe-44d6-bd2d-21a97577ea0e', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'4561e8e0-1474-4892-9cec-31f99353f7b1')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'f1b78b28-efb4-45b5-ab9a-f7e666109053', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'13ebc3fc-b0f8-4b1a-858e-f49ad0485396')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'731cd139-0237-452e-9c11-1b37a3733dfd', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'c7377aa3-0f92-4640-8feb-b2966f7c90bd')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'11fbe987-5d0f-4009-a611-0332cc0e45bc', N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'e4b35ab1-5033-4120-b6f2-92b4bac24499')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'9b9bda97-f054-4b75-ad99-d554d36b757b', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'41bc7042-4533-40f5-abd9-4da41b1e6c26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'895fcad0-048c-401c-b44b-b5d8a021707b', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'bb5b40f9-a6d7-4ea0-9d2b-99f864375d26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'98578501-5f14-4e6e-9230-2dd750a5832a', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'4561e8e0-1474-4892-9cec-31f99353f7b1')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'f4c47331-c6a3-49d5-ac42-775d41971f0d', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'13ebc3fc-b0f8-4b1a-858e-f49ad0485396')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'0a01a26a-5656-4f11-b880-62f64b0f188b', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'c7377aa3-0f92-4640-8feb-b2966f7c90bd')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'14c5f7a0-cc0a-4611-9ace-23f5ea583603', N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'e4b35ab1-5033-4120-b6f2-92b4bac24499')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'ea9e87e5-52ab-429b-b689-60182e573895', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'41bc7042-4533-40f5-abd9-4da41b1e6c26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'759f7784-827f-493d-8d3a-645ff46dbb7e', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'bb5b40f9-a6d7-4ea0-9d2b-99f864375d26')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'faf17bcc-afde-4e4c-8694-e4a00916062c', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'4561e8e0-1474-4892-9cec-31f99353f7b1')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'026e50df-4b02-4b4e-b497-2c1b1873e345', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'13ebc3fc-b0f8-4b1a-858e-f49ad0485396')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'90d1d9b2-080c-4685-a95a-69da3c13d740', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'c7377aa3-0f92-4640-8feb-b2966f7c90bd')
INSERT [dbo].[CarLimitedOption] ([CarLimitedOptionId], [CarTypeId], [EquipmentId]) VALUES (N'4cd25c4b-2020-4ec4-a59a-60f2131c6eac', N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'e4b35ab1-5033-4120-b6f2-92b4bac24499')
GO
INSERT [dbo].[CarType] ([CarTypeId], [Code], [Name], [Description], [Price]) VALUES (N'b9643e30-1157-43c7-b972-032e8abc9017', N'ZEV1', N'ZEV1', N'4-Seater Classic Model', CAST(30000.0000 AS Decimal(18, 4)))
INSERT [dbo].[CarType] ([CarTypeId], [Code], [Name], [Description], [Price]) VALUES (N'd469e1e1-5280-42bc-a328-ff4242b54b9d', N'ZEVX', N'ZEVX', N'7-Seater Classic Model', CAST(42000.0000 AS Decimal(18, 4)))
INSERT [dbo].[CarType] ([CarTypeId], [Code], [Name], [Description], [Price]) VALUES (N'6e40dab0-7ed9-4fe3-8346-2f09486b5f42', N'ATS1', N'ATS1', N'4-Seater Flagship Model', CAST(55000.0000 AS Decimal(18, 4)))
INSERT [dbo].[CarType] ([CarTypeId], [Code], [Name], [Description], [Price]) VALUES (N'a7891f67-8fc2-4f53-94e8-1b753c5276a5', N'ATSX', N'ATSX', N'7-Seater Flagship Model', CAST(64500.0000 AS Decimal(18, 4)))
GO
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'41bc7042-4533-40f5-abd9-4da41b1e6c26', N'Leather Seats', N'Leather Seats', CAST(3000.0000 AS Decimal(18, 4)), 1)
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'bb5b40f9-a6d7-4ea0-9d2b-99f864375d26', N'Harman Kardon Audio System', N'Harman Kardon Audio System', CAST(2000.0000 AS Decimal(18, 4)), 1)
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'4561e8e0-1474-4892-9cec-31f99353f7b1', N'Panoramic Sunroof', N'Panoramic Sunroof', CAST(3750.0000 AS Decimal(18, 4)), 1)
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'13ebc3fc-b0f8-4b1a-858e-f49ad0485396', N'Adjustable Interior Lighting', N'Adjustable Interior Lighting', CAST(1500.0000 AS Decimal(18, 4)), 1)
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'c7377aa3-0f92-4640-8feb-b2966f7c90bd', N'Autopilot Assist System', N'Autopilot Assist System', CAST(3750.0000 AS Decimal(18, 4)), 1)
INSERT [dbo].[Equipment] ([EquipmentId], [Name], [Description], [Price], [Type]) VALUES (N'e4b35ab1-5033-4120-b6f2-92b4bac24499', N'360-Degree Surround View Camera System', N'360-Degree Surround View Camera System', CAST(2500.0000 AS Decimal(18, 4)), 1)
GO
ALTER TABLE [dbo].[CarLimitedOption] ADD  CONSTRAINT [PK_CarLimitedOption] PRIMARY KEY NONCLUSTERED 
(
	[CarLimitedOptionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CarType] ADD  CONSTRAINT [PK_CarType] PRIMARY KEY NONCLUSTERED 
(
	[CarTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Equipment] ADD  CONSTRAINT [PK_Equipment] PRIMARY KEY NONCLUSTERED 
(
	[EquipmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CarLimitedOption] ADD  CONSTRAINT [DF_CarLimitedOption_CarLimitedOptionId]  DEFAULT (newid()) FOR [CarLimitedOptionId]
GO
ALTER TABLE [dbo].[CarType] ADD  CONSTRAINT [DF_CarType_CarTypeId]  DEFAULT (newid()) FOR [CarTypeId]
GO
ALTER TABLE [dbo].[Equipment] ADD  CONSTRAINT [DF_Equipment_EquipmentId]  DEFAULT (newid()) FOR [EquipmentId]
GO
ALTER TABLE [dbo].[CarLimitedOption]  WITH CHECK ADD  CONSTRAINT [FK_CarLimitedOption_CarType] FOREIGN KEY([CarTypeId])
REFERENCES [dbo].[CarType] ([CarTypeId])
GO
ALTER TABLE [dbo].[CarLimitedOption] CHECK CONSTRAINT [FK_CarLimitedOption_CarType]
GO
ALTER TABLE [dbo].[CarLimitedOption]  WITH CHECK ADD  CONSTRAINT [FK_CarLimitedOption_Equipment] FOREIGN KEY([EquipmentId])
REFERENCES [dbo].[Equipment] ([EquipmentId])
GO
ALTER TABLE [dbo].[CarLimitedOption] CHECK CONSTRAINT [FK_CarLimitedOption_Equipment]
GO

-- ========================================
-- Table: LuckyDrawCampaign
-- Description: Stores information about lucky draw campaigns
-- ========================================

CREATE TABLE dbo.LuckyDrawCampaign (
    CampaignId INT IDENTITY(1,1) PRIMARY KEY,
    CampaignName NVARCHAR(100) NOT NULL,
    AmountPerDraw DECIMAL(10,2) NOT NULL 
        CHECK (AmountPerDraw > 0),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    IsActive BIT NOT NULL DEFAULT (1),
    CONSTRAINT CHK_LuckyDrawCampaign_DateRange 
        CHECK (EndDate >= StartDate)
);
GO

-- ========================================
-- Table: LuckyDrawPrizeCarTypes
-- Description: Stores car types available as prizes in each campaign
-- ========================================

CREATE TABLE dbo.LuckyDrawPrizeCarTypes (
    PrizeCarId INT IDENTITY(1,1) PRIMARY KEY,
    CampaignId INT NOT NULL,
    CarTypeId UNIQUEIDENTIFIER NOT NULL,
    WinningProbability DECIMAL(5,4) NOT NULL 
        CHECK (WinningProbability >= 0 AND WinningProbability <= 1),
    RemainingQuantity INT NULL 
        CHECK (RemainingQuantity >= 0),
    CONSTRAINT FK_LuckyDrawPrizeCarTypes_Campaign 
        FOREIGN KEY (CampaignId) REFERENCES dbo.LuckyDrawCampaign(CampaignId),
    CONSTRAINT FK_LuckyDrawPrizeCarTypes_CarType 
        FOREIGN KEY (CarTypeId) REFERENCES dbo.CarType(CarTypeId)
);
GO