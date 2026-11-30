USE BelleCroissantLyonnais
GO

-- 1) Add Latitude/Longitude columns if not exists (numeric(10,7))
ALTER TABLE [dbo].[Store] ADD [Latitude] [numeric](10,7) NULL;
ALTER TABLE [dbo].[Store] ADD [Longitude] [numeric](10,7) NULL;
GO

-- 2) Update 55 random stores (ChannelType <> 2) with Flagship coords (no name changes)
IF OBJECT_ID('tempdb..#RandomStores') IS NOT NULL DROP TABLE #RandomStores;

SELECT TOP (55)

    s.StoreId,

    ROW_NUMBER() OVER (ORDER BY NEWID()) AS rn

INTO #RandomStores

FROM dbo.Store s

WHERE ISNULL(s.ChannelType, 1) <> 2

ORDER BY NEWID();

IF OBJECT_ID('tempdb..#Flagship') IS NOT NULL DROP TABLE #Flagship;

CREATE TABLE #Flagship (rn INT IDENTITY(1,1), Latitude [numeric](10,7) NULL, Longitude [numeric](10,7) NULL);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9068930, 121.1397920);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9565110, 121.1504460);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.4287020, 120.6591780);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1999420, 120.6550960);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1124740, 120.6521240);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1714420, 120.6598860);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.4385740, 118.4051940);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.3248830, 121.3237540);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9751510, 121.3233730);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9409610, 121.3565090);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0569070, 121.3646690);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.9775580, 120.7055000);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1972460, 120.7024790);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1114900, 120.7064870);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0084520, 121.6429320);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.9902050, 120.1809610);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.9069040, 120.1840300);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.0080560, 120.1861650);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9083860, 121.1578650);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0736420, 121.2600680);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0638850, 121.2635920);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9463940, 121.3528130);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.1899550, 120.5800960);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.0143530, 120.5654130);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.1217450, 121.4989990);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0751140, 121.4897720);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0327520, 121.4921540);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.5652500, 120.3458420);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.6607600, 120.3640760);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.6099350, 120.3664260);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.4481340, 120.5038460);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.5398800, 120.4097490);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.4883310, 120.4003340);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.6088760, 120.3947280);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.8568220, 121.2293240);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9404210, 121.2232630);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9846280, 121.2379880);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.7462800, 120.7518970);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.9688280, 120.9721170);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.8050990, 120.9606690);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.4657120, 120.2599470);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.0473000, 120.2625270);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.9755730, 121.5764770);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0569600, 121.5847550);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (25.0675240, 121.6179070);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.4915040, 120.5388860);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.7036760, 120.5391490);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.7080610, 120.5210330);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.4965860, 120.3809580);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.5261790, 120.3696010);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (22.6589820, 120.3801850);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.2086560, 120.5606710);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (23.6511430, 120.5608210);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.7786690, 121.0420740);

INSERT INTO #Flagship (Latitude, Longitude) VALUES (24.9888540, 121.0302030);


UPDATE s
SET s.Latitude = f.Latitude,
    s.Longitude = f.Longitude
FROM dbo.Store s
JOIN #RandomStores r ON r.StoreId = s.StoreId
JOIN #Flagship f ON f.rn = r.rn;

DROP TABLE #RandomStores;
DROP TABLE #Flagship;

GO


-- 3) Insert remaining CSV rows as new stores (ChannelType = 1)

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 371', 1, 23.6849260, 120.4949250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 966', 1, 24.8067690, 120.9307030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 508', 1, 22.7567760, 120.2953470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 85', 1, 23.5477700, 120.4338620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1570', 1, 25.0656730, 121.5759350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1586', 1, 25.0641670, 121.6063890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 86', 1, 23.5078420, 120.4364420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 48', 1, 23.2737900, 120.7192700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 100', 1, 25.0555900, 121.6212110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 819', 1, 24.8587200, 120.9952590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 538', 1, 24.9375270, 121.2013060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 304', 1, 22.6548590, 120.3174810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 655', 1, 24.2415060, 120.6761990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 487', 1, 23.0668310, 120.2891940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 347', 1, 23.4520850, 120.4786870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 201', 1, 25.0103770, 121.9885670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 302', 1, 23.0008710, 120.3086510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 882', 1, 24.9334650, 121.3873490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1262', 1, 23.2264500, 120.1830970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 928', 1, 25.0494520, 121.5443440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1407', 1, 25.2598000, 121.4952870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 423', 1, 22.8528550, 120.2288390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 104', 1, 24.1099380, 121.6260820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 142', 1, 23.8996890, 120.4646590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1443', 1, 25.1211720, 121.8237180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1574', 1, 23.9749840, 121.6118400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 673', 1, 23.9888010, 120.6847020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 138', 1, 23.5062620, 120.4642560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 56', 1, 25.0715280, 121.4742210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1615', 1, 23.6726640, 120.5366710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1003', 1, 25.1264950, 121.7188970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 73', 1, 22.9869010, 120.1665040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 485', 1, 23.0787350, 120.2924180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1653', 1, 24.1597250, 120.5433330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1035', 1, 23.9595190, 120.3366100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1192', 1, 25.0543500, 121.3762880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 409', 1, 23.0230110, 120.2127350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 776', 1, 24.0352650, 120.4199090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 686', 1, 24.2157650, 120.6944170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1697', 1, 24.1408550, 120.5489020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1324', 1, 24.9571670, 121.2595850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 260', 1, 24.8856190, 121.0783590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 844', 1, 22.9733200, 120.2441280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 749', 1, 24.9716010, 121.5189120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 308', 1, 22.6687000, 120.3036890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 258', 1, 24.1416140, 120.6411370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 53', 1, 24.4439560, 118.3881030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 354', 1, 23.0804330, 120.4887450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1084', 1, 23.6461700, 120.4341350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 848', 1, 23.1763940, 120.2467290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1276', 1, 22.9295830, 120.1853500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 262', 1, 22.8196910, 121.0899140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 668', 1, 24.0979700, 120.6838700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 274', 1, 24.7644270, 121.0857620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 854', 1, 22.7926460, 120.2449160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 953', 1, 24.8582670, 121.0093560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 476', 1, 24.7226310, 121.0965120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 857', 1, 23.7907790, 120.2467130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 541', 1, 25.0141880, 121.2219800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1206', 1, 23.9774940, 120.7088040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 637', 1, 22.9690770, 120.2094090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 70', 1, 25.0055350, 121.4767420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 407', 1, 23.0733900, 120.2137010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 981', 1, 23.9027540, 120.9289440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 661', 1, 24.0955120, 120.6803240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1027', 1, 22.6169620, 120.3263960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 343', 1, 23.9677150, 120.4798880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1108', 1, 22.6979610, 120.5004720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1540', 1, 22.9959780, 120.2572110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1214', 1, 24.3130080, 120.6963530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 722', 1, 25.0491700, 121.2913960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1362', 1, 23.9089430, 120.5829170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1106', 1, 22.6547650, 120.5199820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1498', 1, 21.9885520, 120.7487960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1185', 1, 25.0016460, 121.3552000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 941', 1, 23.9814400, 121.0128220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1647', 1, 23.9023170, 120.3734210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 982', 1, 24.7150290, 120.9215190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 390', 1, 24.1875720, 120.6183550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 261', 1, 24.8246390, 121.0879240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 660', 1, 24.2482700, 120.6930700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1447', 1, 24.6678780, 121.8168300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 312', 1, 22.6095740, 120.3135750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 68', 1, 25.0053160, 121.4836510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 514', 1, 22.7903170, 120.2808680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 143', 1, 23.6605480, 120.4736280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 617', 1, 22.0054730, 120.8119670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 135', 1, 23.1208740, 120.4652600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 42', 1, 24.3582690, 120.7339740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 398', 1, 24.3562890, 120.6206610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 643', 1, 23.1124720, 120.2034330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 59', 1, 22.6607300, 121.4752190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1269', 1, 22.9792360, 120.1787670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 71', 1, 23.7170510, 120.4247960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1115', 1, 22.9823920, 121.1387460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 497', 1, 22.8305090, 120.2873970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 452', 1, 24.8876580, 121.2868040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 48', 1, 24.9338060, 121.0931750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 680', 1, 24.1947550, 120.6868100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 550', 1, 24.9644570, 121.2045510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1360', 1, 23.9925500, 120.5835240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 85', 1, 24.4948670, 120.8007820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 828', 1, 23.4666270, 120.2547010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 60', 1, 22.6607000, 121.4750790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1436', 1, 22.7925320, 120.3501770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 7', 1, 25.0069300, 121.4327110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1321', 1, 24.9571580, 121.2509480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1700', 1, 24.6874150, 121.0255030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 736', 1, 25.0850980, 121.5118090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1533', 1, 22.8799660, 120.2696510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 790', 1, 24.6855680, 121.7668340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1629', 1, 23.5910530, 120.5371860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 507', 1, 22.5913440, 120.2847950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 766', 1, 23.9547590, 120.4175320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 34', 1, 24.3155060, 120.7238080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1368', 1, 23.9615920, 120.5858460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 821', 1, 24.9067180, 120.9832750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1079', 1, 23.7089170, 120.4324830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 602', 1, 24.7474740, 121.7826480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 910', 1, 25.1687180, 121.4454300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 858', 1, 23.7975430, 120.2419170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 55', 1, 24.9652060, 121.2044440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1261', 1, 23.2354210, 120.1759240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 762', 1, 23.4851130, 120.4196460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 804', 1, 24.8779590, 120.9940520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1263', 1, 23.2295600, 120.1824900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1118', 1, 24.9454650, 121.1474850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 388', 1, 24.3419550, 120.6174700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 914', 1, 23.8050770, 121.4507300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1299', 1, 23.0435730, 121.1626710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1064', 1, 23.4531040, 120.4421010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1623', 1, 23.8864560, 120.5246700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1022', 1, 22.6406250, 120.3343250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 370', 1, 23.6936260, 120.4774310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 977', 1, 23.8720830, 120.9170780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 211', 1, 24.9801060, 121.4142840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 930', 1, 24.9791240, 121.5445860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1238', 1, 24.1424700, 120.7015300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1528', 1, 23.4380440, 120.2765550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 621', 1, 23.0357380, 120.2030520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 925', 1, 24.9892820, 121.5424510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 91', 1, 22.7059780, 120.5190540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1591', 1, 23.4423650, 120.5389020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1642', 1, 22.5776340, 120.3716290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1081', 1, 23.7076790, 120.4490270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 420', 1, 23.0099910, 120.2239570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1048', 1, 23.1645530, 120.3412020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1341', 1, 24.2747140, 120.7815300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1274', 1, 23.0084710, 120.1859660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1713', 1, 24.9888640, 121.0302240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 665', 1, 24.0963930, 120.6953130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1377', 1, 22.6997280, 120.5645170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1680', 1, 22.5897490, 120.5536120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 307', 1, 22.6714770, 120.3106300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1153', 1, 23.9385950, 120.6645050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1111', 1, 22.4426250, 120.5083890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 101', 1, 25.0602350, 121.6398040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 976', 1, 23.8716760, 120.9173300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 238', 1, 24.0930100, 120.6481160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 718', 1, 22.9659010, 121.2998070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 695', 1, 24.1707570, 120.6940040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1473', 1, 23.4198810, 120.3892620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 158', 1, 24.6706910, 120.8820530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1082', 1, 23.7177140, 120.4408250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 647', 1, 24.5824410, 121.8677170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 670', 1, 23.0975760, 120.6827170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 677', 1, 23.9117430, 120.6940900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 436', 1, 22.9497000, 120.2183460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 751', 1, 24.9743930, 121.5189980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 613', 1, 24.5670250, 120.8101920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 616', 1, 24.6425850, 120.8090540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 822', 1, 24.7629800, 120.9865740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 483', 1, 24.4433800, 118.3256880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 838', 1, 22.8139150, 120.2422290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 191', 1, 22.6694070, 120.5926750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1554', 1, 22.7243360, 120.2766520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 35', 1, 22.6853650, 120.4946670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1413', 1, 22.6182200, 120.3546290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 926', 1, 25.0653860, 121.5365500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1116', 1, 22.9137580, 121.1361770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 205', 1, 25.1458870, 121.4009640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1257', 1, 25.2095130, 121.6497820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 572', 1, 23.8108730, 120.8503980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 991', 1, 22.3424250, 120.8956360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 669', 1, 24.0967120, 120.6845140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 57', 1, 24.5702550, 120.8257860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 874', 1, 23.4934270, 121.3771410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 676', 1, 23.9115960, 120.6943740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 21', 1, 24.9842540, 121.4250610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1162', 1, 24.1311520, 120.6657980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 154', 1, 22.2945560, 120.8864740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 358', 1, 24.0016360, 120.4797810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 682', 1, 23.9554210, 120.6754210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 997', 1, 24.6983430, 121.7281130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 62', 1, 25.0285330, 121.4714740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 12', 1, 22.6615020, 120.4695510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1459', 1, 23.4901950, 120.3970300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 533', 1, 23.1226800, 121.2160100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1072', 1, 23.1383180, 120.4348330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 26', 1, 22.6531010, 120.3088120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 443', 1, 24.8856340, 121.2799050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 454', 1, 25.0400230, 121.2837460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1306', 1, 24.8747760, 121.2630610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1298', 1, 23.0436470, 121.1625480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 998', 1, 25.1039090, 121.7233710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 839', 1, 23.1242290, 120.2493850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1530', 1, 23.2384970, 120.2699460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1163', 1, 24.4518520, 120.6580510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1212', 1, 23.7657970, 120.7055640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 18', 1, 23.1021300, 120.1318770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 86', 1, 24.4879590, 120.7870550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1001', 1, 25.1464890, 121.7258980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 900', 1, 25.0234390, 121.4602360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1006', 1, 25.1447120, 121.7224110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1150', 1, 22.2636110, 120.6529070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 581', 1, 24.7973220, 121.0546050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 484', 1, 23.0677240, 120.2806160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 474', 1, 22.8528000, 121.0923600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1382', 1, 25.0186170, 121.9333720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 309', 1, 22.6555120, 120.3163490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1644', 1, 23.8990660, 120.3870520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1252', 1, 24.6673280, 121.6576890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1679', 1, 23.6270780, 120.5492990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 278', 1, 25.0825910, 121.5643480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 424', 1, 22.9221720, 120.2238770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 54', 1, 24.9845750, 121.2071530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 799', 1, 22.9912220, 120.1602230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 30', 1, 24.2589770, 120.7330080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1358', 1, 24.0894690, 120.5664000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1691', 1, 23.6511240, 120.5606600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 678', 1, 23.9067460, 120.6906240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 64', 1, 25.0433910, 121.4705890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1137', 1, 24.0615810, 120.6634210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1142', 1, 23.9226790, 120.6719670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 891', 1, 24.9552800, 121.3884760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 438', 1, 22.9470960, 120.2189680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 860', 1, 23.1134440, 120.2351530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 337', 1, 23.2700650, 120.3130980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 84', 1, 23.5024650, 120.4494350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1140', 1, 23.9884630, 120.6710650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 974', 1, 24.8274530, 120.9271790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1606', 1, 24.0539930, 120.5340260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 273', 1, 24.7529310, 121.0746090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1329', 1, 25.0121470, 121.3476150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 35', 1, 24.3292220, 120.7292480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1139', 1, 23.9937810, 120.6663290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 993', 1, 24.1689950, 120.9036080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 771', 1, 23.5513300, 120.4204880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 532', 1, 25.0782620, 121.2080490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1633', 1, 24.0244320, 120.5411500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 521', 1, 22.7174140, 120.2901380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 305', 1, 22.6594770, 120.3161720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 23', 1, 24.1096590, 120.6451020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 78', 1, 24.5309560, 120.8020860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1410', 1, 22.6370600, 120.3626380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 542', 1, 25.0249220, 121.2132790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1119', 1, 22.9253790, 121.1442610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 46', 1, 24.1852570, 120.7191040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 823', 1, 23.4343180, 120.2469170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1090', 1, 23.0752010, 120.5193060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 856', 1, 23.3205480, 120.2556660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 47', 1, 24.1768740, 120.7279340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 177', 1, 24.3256880, 120.6075610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 652', 1, 24.1603370, 120.6915150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1683', 1, 23.5145360, 120.5476030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 49', 1, 23.0668560, 120.2890920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 905', 1, 24.9959870, 121.4559820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1555', 1, 23.3623550, 119.5075120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 448', 1, 25.0707800, 121.2750510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1524', 1, 24.8557850, 120.9615270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1132', 1, 24.2321680, 120.6618230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 523', 1, 23.1200250, 120.2943970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1134', 1, 24.0701090, 120.6626700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 603', 1, 24.4619110, 121.7906620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 765', 1, 23.4886550, 120.4098560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 963', 1, 24.5467670, 120.9245290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1315', 1, 24.8961780, 121.2617090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 20', 1, 25.0177910, 121.4187260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1400', 1, 25.0003480, 121.4923420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1355', 1, 24.2505060, 120.5822950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 984', 1, 23.6037600, 119.5112940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 111', 1, 22.4716080, 120.4549650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 852', 1, 23.0494470, 120.2413760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1446', 1, 24.6138390, 121.8309170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 315', 1, 22.9639450, 120.3081730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 757', 1, 23.4821120, 120.4186160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 17', 1, 23.0538200, 120.1397200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1489', 1, 24.9071170, 121.2307510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1572', 1, 24.5960070, 121.8470420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1326', 1, 23.5652360, 119.5684630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1681', 1, 23.9360500, 120.5561330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 899', 1, 25.0350220, 121.4453230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 54', 1, 25.0771400, 121.4688560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1662', 1, 22.5713480, 120.5423250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 539', 1, 24.9308140, 121.2143790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 61', 1, 25.0439500, 121.4680090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 922', 1, 25.0385360, 121.5332030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1378', 1, 23.7204200, 120.5788350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 74', 1, 22.8804060, 120.2507360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 567', 1, 24.9584170, 121.1930930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 72', 1, 25.1280350, 121.7592000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 566', 1, 24.9575420, 121.1948960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1539', 1, 23.7503850, 120.2613530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1463', 1, 23.6847450, 120.4090670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 311', 1, 22.5977920, 120.3075940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1060', 1, 23.4743280, 120.4500680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 428', 1, 22.9772360, 120.2263340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 544', 1, 25.0005620, 121.2173190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 473', 1, 25.0342540, 121.0957240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 618', 1, 23.0777920, 120.1941370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 842', 1, 22.9278930, 120.2432210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1300', 1, 22.7787290, 121.1774340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 159', 1, 24.6779980, 120.8842960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 588', 1, 24.8274190, 121.0492030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 301', 1, 23.1264980, 120.3202220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1409', 1, 24.9577750, 121.5043530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 709', 1, 24.7475380, 121.7311070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1171', 1, 23.3335130, 121.3123710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 126', 1, 23.6776900, 120.4618320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1553', 1, 22.9468000, 120.2775100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 226', 1, 22.7276610, 121.1189570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1582', 1, 24.6713050, 121.6043450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 940', 1, 24.8755160, 121.0232450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1507', 1, 23.9762980, 120.9703250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 805', 1, 24.8726110, 121.0001190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 826', 1, 23.1835690, 120.2474430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1367', 1, 24.2784500, 120.5754390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 163', 1, 23.6287340, 120.8882870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 865', 1, 24.8182900, 120.9557440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1449', 1, 24.8644390, 121.8285080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 314', 1, 22.7623460, 120.3079640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 83', 1, 24.5876420, 120.7962390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 632', 1, 23.0120160, 120.2085290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1176', 1, 24.9596330, 121.3192960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 793', 1, 24.7240050, 121.7688720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1527', 1, 22.5316690, 120.9595370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 500', 1, 22.8027790, 120.2913560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1575', 1, 23.9716460, 121.6080790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 918', 1, 25.0840780, 121.5505240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 681', 1, 23.9534600, 120.6805280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 656', 1, 24.0851790, 120.6875400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 758', 1, 23.4690380, 120.4290870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1177', 1, 24.9634170, 121.3147470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1251', 1, 25.0690500, 121.6548840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1504', 1, 22.0091090, 120.7434800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 499', 1, 22.8085750, 120.2985710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1268', 1, 23.1510790, 120.1846470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 105', 1, 24.1136540, 121.6340800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1328', 1, 24.8231970, 121.3539720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 327', 1, 23.6467750, 120.3133450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1417', 1, 22.6870430, 120.3553160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 92', 1, 24.8401930, 121.7985700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 440', 1, 23.7977630, 120.2290430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 233', 1, 24.2339140, 120.6371520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 410', 1, 23.0230850, 120.2186090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1131', 1, 24.2391140, 120.6716770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 674', 1, 24.3148800, 120.6857000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 225', 1, 24.9720580, 121.1288270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1649', 1, 23.7912790, 120.3740270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 413', 1, 23.4974220, 120.2284900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 931', 1, 24.9785500, 121.5422580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 22', 1, 24.3548480, 120.6319430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 560', 1, 25.0699540, 121.1976150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 824', 1, 23.4364000, 120.2472340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1124', 1, 24.9173140, 121.1396630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1147', 1, 24.2713450, 120.6607820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1402', 1, 25.0053840, 121.4894020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 88', 1, 23.5662000, 120.4352130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 968', 1, 24.7868120, 120.9262130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1508', 1, 23.9744940, 120.9797560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1669', 1, 24.0950710, 120.5421320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1556', 1, 23.9823320, 121.5847380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 679', 1, 23.9096840, 120.6900340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1339', 1, 24.4121990, 120.7702700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 902', 1, 24.9904150, 121.4607780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1113', 1, 24.1464350, 120.5081800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1389', 1, 25.1193310, 121.5022930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1682', 1, 22.5947020, 120.5574200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1689', 1, 23.7073850, 120.5561760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1394', 1, 23.8537550, 121.4996590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 378', 1, 23.7896500, 120.4799260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 418', 1, 22.9082380, 120.2274660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 355', 1, 23.7738330, 120.4792770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 63', 1, 25.0313330, 121.3001240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1264', 1, 22.8864650, 120.1865830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 427', 1, 22.9730630, 120.2297670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 716', 1, 25.0086270, 121.2940030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 687', 1, 23.8645630, 120.6930330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 431', 1, 23.1783030, 120.2249440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1514', 1, 24.8211380, 120.9806670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1170', 1, 25.0004400, 121.3111800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 10', 1, 23.6776900, 120.4632530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 818', 1, 24.8658070, 120.9962890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1628', 1, 24.2898530, 120.5402060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 469', 1, 24.7295740, 121.0916300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 606', 1, 24.5398180, 120.8139410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 524', 1, 23.1059590, 120.2949770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 16', 1, 25.0571980, 121.4361070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 775', 1, 23.8968830, 120.4277190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 77', 1, 25.1646340, 121.4579290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1664', 1, 24.0585490, 120.5452220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 703', 1, 25.1525050, 121.7363800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1656', 1, 24.0847430, 120.5536600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 252', 1, 24.1232060, 120.6299420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1437', 1, 22.7920630, 120.3500750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 919', 1, 23.9443950, 121.5491190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 589', 1, 24.8278080, 121.0685800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1711', 1, 24.8955600, 121.0355080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 51', 1, 24.1349510, 120.7308300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 569', 1, 24.4283710, 120.8679880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 688', 1, 23.7583780, 120.6850240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 146', 1, 22.5240240, 120.4631410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1002', 1, 24.6697460, 121.7173420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1707', 1, 22.6910620, 121.0468750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1457', 1, 22.6399870, 120.4056770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 442', 1, 23.2253950, 121.2836550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 182', 1, 23.9530480, 120.5923320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 742', 1, 24.9923640, 121.5119000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1296', 1, 24.9238190, 121.1719410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 2', 1, 23.6738430, 121.4228190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 470', 1, 24.7372480, 121.0923600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 641', 1, 23.0431480, 120.1957570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 123', 1, 23.5012640, 120.4567950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 57', 1, 25.0851230, 121.4732930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 534', 1, 23.1208540, 121.2126030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 813', 1, 24.8177640, 120.9917830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 42', 1, 22.8769560, 120.2212590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 33', 1, 24.2549710, 120.7302030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1015', 1, 24.5741480, 120.8491530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1200', 1, 24.1578350, 120.7126130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 139', 1, 22.9214010, 120.4550990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 458', 1, 24.9938620, 121.2767570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 563', 1, 24.9877400, 121.1816350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1677', 1, 23.8697780, 120.5561380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 174', 1, 24.2488720, 120.6021650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 705', 1, 25.1336830, 121.7452690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 623', 1, 23.0909090, 120.2102570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1566', 1, 25.0682390, 121.5841050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 944', 1, 24.7909080, 121.0040720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1180', 1, 25.0750460, 121.3723450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1040', 1, 23.5604760, 120.3230060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1104', 1, 22.6563930, 120.5171120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 256', 1, 24.1804370, 120.6326400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 923', 1, 25.0256990, 121.5352030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1010', 1, 24.1902680, 120.8400820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 769', 1, 22.6591800, 120.4252140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 384', 1, 24.1509530, 120.6090900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 150', 1, 24.6920950, 120.8927180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 405', 1, 24.1360090, 120.6120680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1050', 1, 23.7198010, 120.3275170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1121', 1, 22.7398870, 121.1431500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1256', 1, 25.2116970, 121.6475670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 806', 1, 23.9787190, 120.9927320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 356', 1, 23.7754680, 120.4790030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1493', 1, 24.9633680, 121.2330850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 741', 1, 25.0035520, 121.5117560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1160', 1, 24.1311080, 120.6675030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 415', 1, 22.9825210, 120.2260070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 2', 1, 25.0141690, 121.4232860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 855', 1, 22.9572620, 120.2529200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 3', 1, 24.9658480, 121.4320140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1004', 1, 25.1308760, 121.7192780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 777', 1, 24.0294980, 120.4134390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1213', 1, 23.7753750, 120.7097480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1019', 1, 23.0607750, 120.3307630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1167', 1, 22.9876420, 121.3121890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1610', 1, 24.2607860, 120.5320570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 50', 1, 24.1377860, 120.7326380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 756', 1, 23.0603360, 120.4159230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1622', 1, 23.8938080, 120.5315530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 586', 1, 24.7716850, 121.0509040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 593', 1, 24.9106050, 121.0502230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 36', 1, 22.6735950, 120.4924680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 243', 1, 24.4393850, 120.6497260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 270', 1, 25.0347690, 121.0853380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1191', 1, 25.0610320, 121.3707680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 219', 1, 22.7410300, 121.1317880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1166', 1, 25.0776750, 121.3171560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 731', 1, 25.0955580, 121.5283100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 76', 1, 25.2595380, 121.4773370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 958', 1, 22.6090980, 121.0056660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 631', 1, 23.0044460, 120.1935680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 663', 1, 24.1021860, 120.6869170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 967', 1, 24.7880540, 120.9272380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1613', 1, 24.0916090, 120.5337850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1220', 1, 24.1882270, 120.7079890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 704', 1, 24.3167870, 121.7438200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 245', 1, 24.2180640, 120.6485460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1502', 1, 23.7480030, 120.7523950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 889', 1, 23.1019970, 121.3783640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 251', 1, 24.3551510, 120.6320550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1270', 1, 22.9901360, 120.1809560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 912', 1, 25.1335860, 121.4589160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1602', 1, 22.5351780, 120.5352920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 987', 1, 24.6904810, 120.9125450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 255', 1, 24.1808090, 120.6470440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 1', 1, 25.1570070, 121.4359350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1608', 1, 22.6923340, 120.5383770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 298', 1, 23.9075400, 120.3088170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 866', 1, 24.8232120, 120.9580890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 868', 1, 24.6819900, 120.9424190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 917', 1, 25.0726260, 121.5520370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1374', 1, 23.9347310, 120.5769570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 215', 1, 24.6292150, 121.1187850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 44', 1, 22.9196420, 120.2325990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 45', 1, 24.9815510, 121.2892130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 591', 1, 24.8966650, 121.0477710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 10', 1, 25.0132260, 121.4239400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1070', 1, 23.9532780, 120.4356690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 605', 1, 24.5324250, 120.8171650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 5', 1, 25.0264670, 121.4344330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 394', 1, 23.8056020, 120.6208380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 562', 1, 24.9316990, 121.1979750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 25', 1, 24.9618610, 121.4228080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 773', 1, 23.5550770, 120.4260990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 84', 1, 23.5044870, 120.7925430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 411', 1, 23.0232930, 120.2174450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 340', 1, 22.6370510, 120.4851880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1595', 1, 24.2423180, 120.5335430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 341', 1, 22.6531360, 120.4946730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1316', 1, 25.0225500, 121.2605670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 648', 1, 24.4788930, 120.6754110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1620', 1, 23.8657160, 120.5266070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 395', 1, 22.3457100, 120.6105660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 915', 1, 25.1920200, 121.4463420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1670', 1, 23.9918010, 120.5502960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1579', 1, 23.9916730, 121.6042970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 93', 1, 24.6204170, 121.8145930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 689', 1, 23.9267580, 120.6741610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 565', 1, 25.0633650, 121.1992620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 96', 1, 23.9974510, 121.6314200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1384', 1, 24.9715960, 121.9280290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 120', 1, 23.4597330, 120.4711600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1603', 1, 23.4712130, 120.5378780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 921', 1, 25.0310070, 121.5378160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 950', 1, 24.8411620, 121.0050810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 6', 1, 23.9864780, 121.6219300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1614', 1, 23.6759800, 120.5375560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 849', 1, 23.3392960, 120.2493580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1245', 1, 24.9355910, 121.7049340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 439', 1, 22.9508800, 120.2187590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1183', 1, 23.5160220, 121.3762240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1361', 1, 23.9242870, 120.5810400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 570', 1, 24.6719340, 120.8544800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 836', 1, 23.0353190, 120.2434190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1551', 1, 23.2822760, 120.2767700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 117', 1, 23.4689540, 120.4540100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 800', 1, 23.0022640, 120.1674380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 774', 1, 22.6119850, 120.4129190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1485', 1, 24.9404310, 121.2232890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1419', 1, 23.7611180, 120.3590870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 349', 1, 23.4945590, 120.4980360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 353', 1, 23.1603610, 120.4893940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1302', 1, 24.9474790, 121.1653270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 56', 1, 24.7065350, 120.8672480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 880', 1, 24.9414570, 121.3977890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 61', 1, 24.1170520, 120.6892670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1523', 1, 23.9630090, 120.9655770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 948', 1, 24.7848010, 121.0131110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1228', 1, 23.9015670, 120.7098290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 462', 1, 25.0535050, 121.2844060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1255', 1, 25.0616740, 121.6528830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 939', 1, 24.8743530, 121.0174140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 702', 1, 25.0985020, 121.7486380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1181', 1, 25.0733110, 121.3667980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 95', 1, 24.1515560, 121.6253790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1164', 1, 24.4906050, 118.4100170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 90', 1, 22.6935070, 120.5031970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1398', 1, 25.0219520, 121.4986400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 303', 1, 22.6573090, 120.3218200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 198', 1, 24.1123420, 120.5944450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 546', 1, 24.9261970, 121.2130810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1471', 1, 22.5003510, 120.4019810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1202', 1, 24.2435900, 120.7029030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1028', 1, 23.4529810, 120.3364170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1247', 1, 25.1415110, 121.7053950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 644', 1, 23.1162460, 120.2042970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 87', 1, 24.4946030, 120.8015390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1152', 1, 23.9309310, 120.6675410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 148', 1, 24.1069850, 120.4564940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 186', 1, 23.8761160, 120.5873910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1342', 1, 24.2749340, 120.7720720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1359', 1, 23.6840470, 120.5723870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 441', 1, 25.0936250, 121.2677930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1168', 1, 24.9455090, 121.3162230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1199', 1, 24.1483350, 120.7061920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1334', 1, 23.3821850, 121.3526790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 938', 1, 24.8824270, 121.0113360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1065', 1, 23.5024450, 120.4495040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 545', 1, 24.9207590, 121.2143950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1156', 1, 24.1125130, 120.6521290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1651', 1, 22.5000680, 120.3862680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 802', 1, 23.0539190, 120.1605340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1501', 1, 23.7463040, 120.7519560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 352', 1, 22.6936550, 120.4905050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1062', 1, 23.4806310, 120.4436730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1205', 1, 24.0766910, 120.7156170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 989', 1, 24.6859090, 120.9036880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1414', 1, 22.5717240, 120.3477630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 607', 1, 24.5118440, 120.8252500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 642', 1, 22.9552570, 120.1950540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1344', 1, 23.8219890, 120.7725230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1624', 1, 23.7142320, 120.5337150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 209', 1, 25.0088410, 121.4161940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1038', 1, 23.6335850, 120.3247710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 727', 1, 24.9626090, 121.3070010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 504', 1, 22.9796070, 120.2944190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1625', 1, 24.0411930, 120.5350130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1494', 1, 24.9653820, 121.2382560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1071', 1, 23.5310970, 120.4374400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1032', 1, 23.1445630, 120.3279840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1578', 1, 24.0005040, 121.5979890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 197', 1, 24.1103590, 120.6027820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1031', 1, 22.5652550, 120.3417710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 271', 1, 22.7716950, 121.0768570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1631', 1, 22.4923270, 120.5385270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 959', 1, 22.6129560, 121.0070980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 50', 1, 23.5820070, 120.2984640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1237', 1, 24.1335610, 120.7160570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 317', 1, 22.9734780, 120.3154690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 8', 1, 23.4775110, 120.4708220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 561', 1, 25.0713190, 121.1981140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 446', 1, 24.8463510, 121.2850070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1704', 1, 24.8166240, 121.0326760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 294', 1, 22.6783320, 120.3197120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1529', 1, 23.1891420, 120.2688040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 650', 1, 24.1593920, 120.6755180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1068', 1, 24.0477570, 120.4449930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 66', 1, 25.0193510, 121.4808830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1051', 1, 22.7892730, 120.3253230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1086', 1, 23.6036230, 120.4481630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 112', 1, 23.6100180, 120.4611340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 725', 1, 24.9802280, 121.3051990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 172', 1, 24.0826960, 120.5880030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 264', 1, 24.7746750, 121.0719700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 832', 1, 23.4486350, 120.2449480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1646', 1, 23.9031220, 120.3739890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 210', 1, 24.9838210, 121.4117250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 896', 1, 23.7550840, 121.4522590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 597', 1, 24.6823370, 121.7802820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 520', 1, 22.7154690, 120.2990160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 392', 1, 23.8558990, 120.6292280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1667', 1, 24.0978480, 120.5590080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1592', 1, 23.4251780, 120.5201160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 985', 1, 24.7296230, 120.9069550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1102', 1, 23.8587250, 120.5044410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 414', 1, 23.1390330, 120.2165380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 962', 1, 24.7030990, 120.9221680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 640', 1, 23.0452760, 120.1937020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 872', 1, 24.7605150, 120.9581530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 344', 1, 22.8848890, 120.4823240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1036', 1, 23.1259210, 120.3242450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 577', 1, 24.5775490, 120.8566150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 265', 1, 24.7780460, 121.0774040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 754', 1, 24.9636110, 121.5219640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 622', 1, 23.0272570, 120.1907140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1496', 1, 24.3774820, 120.7497720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 118', 1, 23.4823870, 120.4593640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 23', 1, 24.9839870, 121.4252110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 634', 1, 23.0036270, 120.2045380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1568', 1, 23.9272440, 121.5922540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 638', 1, 22.9688100, 120.2102570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 886', 1, 25.0495540, 121.3822800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 543', 1, 25.0011550, 121.2073890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1189', 1, 25.0580340, 121.3550560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 250', 1, 24.3662440, 120.6423500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 509', 1, 22.9606700, 120.2962640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 249', 1, 24.3549600, 120.6319480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1085', 1, 23.6461510, 120.4347840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1380', 1, 24.1197400, 120.5746290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 3', 1, 23.7292600, 121.4404890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 579', 1, 24.8773020, 121.0499380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 69', 1, 23.7735780, 120.4175480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 121', 1, 23.4516470, 120.4747710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1597', 1, 24.0741890, 120.5321380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1688', 1, 23.7122770, 120.5572750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 604', 1, 23.2405280, 120.8130670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 263', 1, 24.7753910, 121.0736060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1548', 1, 22.7536100, 120.2620120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1488', 1, 24.9123320, 121.2410400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 39', 1, 24.3505520, 120.6277640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1420', 1, 22.5844050, 120.3585720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 79', 1, 23.6756410, 120.7952730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1044', 1, 22.7422670, 120.3393730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1294', 1, 23.0966480, 121.1759810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1693', 1, 23.6503910, 120.5602690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 203', 1, 26.1478880, 119.9417620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 43', 1, 24.1198670, 120.7212550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 288', 1, 22.6425860, 120.3114620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1008', 1, 24.2304900, 120.8370830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1273', 1, 22.9838840, 120.1745080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1313', 1, 24.8960710, 121.2621600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 447', 1, 25.0733400, 121.2805060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 601', 1, 25.1286420, 121.7792420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1346', 1, 23.0626360, 120.5710620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 721', 1, 25.0472650, 121.2997060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1054', 1, 23.3176710, 120.3334500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 781', 1, 24.7355230, 121.7619410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 59', 1, 23.9747830, 120.6800940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 697', 1, 24.1725140, 120.6858020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1043', 1, 22.9605720, 120.3254570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 240', 1, 24.1951610, 120.6442380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 144', 1, 23.7909360, 120.4698680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1242', 1, 25.1485140, 121.6997030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1634', 1, 23.4413420, 120.3793970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 571', 1, 24.6385280, 120.8630530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 952', 1, 24.6862410, 121.0219250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1141', 1, 23.9242430, 120.6715270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 737', 1, 25.0459870, 121.5239600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1538', 1, 23.1294780, 120.2651080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1045', 1, 22.7034490, 120.3441950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 610', 1, 24.2617110, 120.8239780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 664', 1, 24.1011290, 120.6881990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 503', 1, 23.1323780, 120.2927560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 373', 1, 22.7381700, 120.4900270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 9', 1, 23.4907660, 120.4616710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 954', 1, 24.8512240, 121.0046680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1482', 1, 24.9443460, 121.2301930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1611', 1, 24.2527850, 120.5377440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 479', 1, 24.7521760, 121.0950690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 951', 1, 24.8411470, 121.0051610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1305', 1, 25.0892860, 121.2493230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 797', 1, 23.6102590, 120.1630070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 246', 1, 22.9912860, 120.6360520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 627', 1, 22.9852170, 120.1977740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1221', 1, 24.2113810, 120.7052100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 149', 1, 24.1389210, 120.4667130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1435', 1, 23.3382660, 120.3525750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 13', 1, 22.4983830, 120.4606250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1308', 1, 25.1111220, 121.2519250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1301', 1, 24.7549770, 121.1722630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 332', 1, 22.7220750, 120.3015110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 779', 1, 23.3453290, 120.4119640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1323', 1, 24.9560970, 121.2661300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 639', 1, 23.1662940, 120.1946300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 328', 1, 23.6460870, 120.3128400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1712', 1, 22.7098680, 121.0419610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1143', 1, 24.3271740, 120.6583840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1179', 1, 23.3577700, 121.3238020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 625', 1, 22.9930690, 120.1929720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1157', 1, 24.1105590, 120.6654810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1136', 1, 23.9770530, 120.6720310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 254', 1, 24.1792230, 120.6342440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 279', 1, 25.0778010, 121.5685160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 502', 1, 23.1265620, 120.2938180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 377', 1, 23.7886430, 120.4763100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1175', 1, 24.9580480, 121.3185240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1017', 1, 24.0242510, 120.8279800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 393', 1, 23.7521570, 120.6106460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 525', 1, 23.5820220, 120.2986250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 32', 1, 24.2629040, 120.7202790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1259', 1, 23.1895210, 120.0859420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 883', 1, 25.0145530, 121.3950740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 70', 1, 23.6952570, 120.4210350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 330', 1, 23.3041230, 120.3022130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1388', 1, 25.0887910, 121.4932430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1424', 1, 23.5058340, 120.3647840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1107', 1, 23.6864300, 120.4983370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 691', 1, 24.1081110, 120.6902110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 817', 1, 24.8405870, 120.9851630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1347', 1, 23.0763710, 120.5816940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1178', 1, 24.9607420, 121.3216030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 16', 1, 23.1368870, 120.1347790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1564', 1, 25.0690400, 121.5752270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1309', 1, 24.2546430, 121.2465920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 326', 1, 22.7860340, 120.3134520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 433', 1, 23.0591660, 120.2135130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1687', 1, 23.7186810, 120.5475870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 653', 1, 24.1611440, 120.6945830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 41', 1, 23.0202910, 120.2159320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1663', 1, 22.5611580, 120.5540080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 451', 1, 24.9293550, 121.2826040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 310', 1, 22.5969300, 120.3178880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1138', 1, 24.1055700, 120.6720740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 988', 1, 24.6878590, 120.9059790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 313', 1, 23.6848770, 120.3206620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1440', 1, 23.1059890, 120.3509490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 20', 1, 24.9723060, 121.4345030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 734', 1, 23.8676190, 121.5087090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1573', 1, 23.9776210, 121.6009120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 419', 1, 23.0171610, 120.2148160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1042', 1, 22.6048690, 120.3368090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1652', 1, 22.4698080, 120.5483220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1127', 1, 24.9650070, 121.1561000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1577', 1, 23.9727930, 121.6046300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 720', 1, 24.9161710, 121.2899210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 557', 1, 24.8024790, 121.1956950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1645', 1, 23.8987960, 120.3854210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1499', 1, 24.2694670, 120.7502820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1033', 1, 23.1418840, 120.3244330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1433', 1, 23.2162990, 120.3497690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 366', 1, 23.9411200, 120.4824200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 78', 1, 25.1416960, 121.4479940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1454', 1, 23.4351750, 120.3936770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1074', 1, 23.5475830, 120.4337760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1531', 1, 22.6479920, 120.2768720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 913', 1, 23.3189170, 121.4566630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 788', 1, 24.7704670, 121.7566840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 346', 1, 23.4513520, 120.4810520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1103', 1, 23.7560700, 120.5044410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 27', 1, 24.2309690, 120.7241840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 505', 1, 22.6607790, 120.2964790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1240', 1, 24.1336200, 120.7160090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 850', 1, 23.0415290, 120.2471260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1701', 1, 24.8799840, 121.0366400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1348', 1, 24.2326420, 120.5640130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1584', 1, 24.9978880, 121.6128320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 286', 1, 23.1994960, 120.3160380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 338', 1, 23.6042080, 120.4919150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1371', 1, 24.2112100, 120.5816250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1487', 1, 24.9158400, 121.2249850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 547', 1, 25.0471680, 121.2233050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1639', 1, 23.4968320, 120.3801320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1658', 1, 22.5454880, 120.5555270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 408', 1, 23.0285700, 120.2232330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 763', 1, 23.4854570, 120.4228590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1018', 1, 23.0641560, 120.3368030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1182', 1, 24.9391320, 121.3659350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1353', 1, 24.2497970, 120.5820970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 715', 1, 25.0300640, 121.3009230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1594', 1, 23.8314500, 120.5389180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 72', 1, 25.0034150, 121.4851270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 171', 1, 24.0824170, 120.5947240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 488', 1, 22.6488730, 120.2923430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 165', 1, 24.6607020, 120.8763830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 990', 1, 24.6766290, 120.8951530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 224', 1, 22.7775710, 121.1266060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 481', 1, 24.4359560, 118.3273670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1630', 1, 22.5129190, 120.5316600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 657', 1, 23.9698130, 120.6826790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 63', 1, 25.0446990, 121.4688780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1331', 1, 25.0000460, 121.3462690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 583', 1, 24.7877520, 121.0643310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 692', 1, 24.1151770, 120.6749870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1510', 1, 24.8014320, 120.9601810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 685', 1, 23.8719950, 120.6929040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 231', 1, 24.1629310, 120.6501330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1363', 1, 24.1869890, 120.5846340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 73', 1, 25.0468950, 121.4725310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1467', 1, 23.2849170, 120.3989450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1067', 1, 23.4903480, 120.4523470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1638', 1, 23.4974710, 120.3759420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1637', 1, 22.6315740, 120.3861080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 556', 1, 24.7935230, 121.1798110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 491', 1, 23.4604960, 120.2932230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 291', 1, 22.6304800, 120.3104160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1404', 1, 24.9993800, 121.5078880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1057', 1, 22.7323670, 120.3413250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1021', 1, 22.6386400, 120.3293840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1219', 1, 24.1881390, 120.7077260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 786', 1, 25.1515580, 121.7674930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1284', 1, 23.1652630, 120.1779520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1122', 1, 22.7517750, 121.1493140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 242', 1, 24.4307110, 120.6456650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 693', 1, 24.1696160, 120.6855760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1354', 1, 24.2475120, 120.5753860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 189', 1, 22.3949940, 120.5884320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1365', 1, 24.1919170, 120.5793550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 733', 1, 25.1019560, 121.5287930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 89', 1, 21.9463840, 120.7929400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1101', 1, 23.8770380, 120.5197410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1475', 1, 24.8724110, 121.2279400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1095', 1, 24.0650780, 120.5177070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1053', 1, 23.3179910, 120.3329680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1690', 1, 24.2934320, 120.5514660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 495', 1, 23.4960590, 120.2934270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 760', 1, 22.5609550, 120.4115560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 801', 1, 23.1705900, 120.1681890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1408', 1, 24.9575130, 121.5019820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1005', 1, 25.1352950, 121.7220730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1546', 1, 22.9289110, 120.2777730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 67', 1, 23.4763500, 120.4284170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 548', 1, 24.9625750, 121.2231120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 334', 1, 23.5993710, 120.3045790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 169', 1, 24.1608060, 120.6020630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1041', 1, 23.9448070, 120.3297490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 342', 1, 23.9685090, 120.4891370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1448', 1, 24.6804360, 121.8270440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 549', 1, 24.9481060, 121.2107960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1395', 1, 25.0270360, 121.5007320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1207', 1, 24.0538810, 120.6958440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 825', 1, 23.1839000, 120.2381300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 68', 1, 23.4525480, 120.4317800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 884', 1, 25.0491020, 121.3852360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 558', 1, 24.8119110, 121.1994660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 115', 1, 22.5374020, 120.4597820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 486', 1, 23.0674330, 120.2906690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1209', 1, 24.0951150, 120.7169630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 71', 1, 24.9942020, 121.4677350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 719', 1, 24.9920390, 121.3000650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 633', 1, 23.0016120, 120.2057020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 399', 1, 22.5272350, 120.6227320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 559', 1, 24.8310120, 121.1929370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 933', 1, 24.9804180, 121.5337010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 316', 1, 22.9644930, 120.3079000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1275', 1, 23.0073890, 120.1857790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 698', 1, 24.1334580, 120.6938590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1525', 1, 24.6428780, 120.9733340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1020', 1, 22.6366990, 120.3408910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 649', 1, 24.1645460, 120.6937250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 827', 1, 23.4657510, 120.2557250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 712', 1, 25.0322420, 121.3001560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1320', 1, 24.9797270, 121.2469680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1671', 1, 24.0009600, 120.5573130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1544', 1, 23.0006690, 120.2735510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1618', 1, 23.7307130, 120.5348840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1547', 1, 22.7602240, 120.2624680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 785', 1, 25.1487760, 121.7633470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 897', 1, 25.2252910, 121.4522110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 44', 1, 24.1124840, 120.7308040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 898', 1, 25.0447130, 121.4603220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1293', 1, 24.7802570, 121.1787220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1333', 1, 24.9716110, 121.3365320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1627', 1, 22.7792980, 120.5299220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 58', 1, 22.9988710, 120.1961110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 34', 1, 23.4496980, 120.4887340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 275', 1, 25.2911020, 121.5613280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1292', 1, 24.0626190, 121.1672310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1445', 1, 24.6148530, 121.8189540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1322', 1, 24.9579990, 121.2490490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1383', 1, 25.0609690, 121.9290970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1674', 1, 24.2853840, 120.5502100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 195', 1, 24.1133410, 120.5901490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1196', 1, 23.8416070, 120.7000230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 284', 1, 25.0494570, 121.5581470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 468', 1, 24.7375110, 121.0943230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 871', 1, 24.7543240, 120.9542850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1076', 1, 23.5196770, 120.4349450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 450', 1, 23.0045500, 121.2867610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 357', 1, 23.6821750, 120.4815350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 893', 1, 25.1190690, 121.4563040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 772', 1, 23.5498400, 120.4260670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 445', 1, 24.8856040, 121.2798140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1239', 1, 24.1404440, 120.7020290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 536', 1, 24.8616010, 121.2068420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 594', 1, 25.1029470, 121.7853090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1406', 1, 25.0615330, 121.4929430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 364', 1, 22.5932260, 120.4885630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 77', 1, 24.4806800, 120.7861430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1203', 1, 22.0700710, 120.7135190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 216', 1, 22.7750880, 121.1285050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 109', 1, 22.4719250, 120.4641380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 710', 1, 24.8774140, 121.2936330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1253', 1, 25.0087830, 121.6443850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 654', 1, 24.1555590, 120.6772510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1135', 1, 24.0723570, 120.6623700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 76', 1, 22.9594110, 120.2402330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 90', 1, 25.1068670, 121.8014400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1266', 1, 23.0341090, 120.1897270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 970', 1, 24.8204460, 120.9262720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 7', 1, 22.5382350, 120.4596970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 136', 1, 23.8493840, 120.4575990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 318', 1, 22.9730330, 120.3219490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1661', 1, 22.5620100, 120.5534510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1581', 1, 25.0719800, 121.6083960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 361', 1, 23.9568180, 120.4820180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1495', 1, 24.9561170, 121.2236600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 714', 1, 25.0278770, 121.2928070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 151', 1, 24.7017880, 120.8856800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1335', 1, 24.9503680, 121.3522230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 853', 1, 22.7905250, 120.2456670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1607', 1, 24.0664840, 120.5235220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1087', 1, 23.6040550, 120.4470470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 22', 1, 24.9681050, 121.4385040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 750', 1, 24.9818910, 121.5175870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 14', 1, 23.5293120, 119.5997160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 47', 1, 23.5840330, 119.6548190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1695', 1, 24.1762130, 120.5435800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 471', 1, 24.8212640, 121.0959600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1130', 1, 24.2296290, 120.6544410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 512', 1, 23.2964810, 120.2927560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 482', 1, 24.4300370, 118.3374900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 708', 1, 24.7482100, 121.7313590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1589', 1, 24.0225010, 121.6086640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 280', 1, 25.0328010, 121.5555610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1453', 1, 23.4258030, 120.3928880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1343', 1, 24.5934020, 120.7770180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1289', 1, 23.3746160, 120.1747280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1532', 1, 22.6217850, 120.2750270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1567', 1, 23.9300340, 121.5941580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 283', 1, 25.0538600, 121.5702650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 833', 1, 23.4619320, 120.2364620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 385', 1, 24.1560390, 120.6089130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 375', 1, 23.1705750, 120.4880640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 376', 1, 26.3690040, 120.4885630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 213', 1, 23.6534870, 121.4178570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 38', 1, 24.2721520, 120.7216790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 527', 1, 24.7059020, 121.2029580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1091', 1, 24.0751440, 120.5180510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1465', 1, 22.5919080, 120.4030860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1159', 1, 24.1309370, 120.6676000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1478', 1, 22.8707090, 121.2254300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 986', 1, 24.7455260, 120.9061500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 49', 1, 24.1343690, 120.7339630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1231', 1, 23.7937970, 120.7101720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1332', 1, 25.0624850, 121.3541110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1216', 1, 24.3116590, 120.7067660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1248', 1, 23.5638990, 119.4830720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1542', 1, 23.0003230, 120.2591370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 732', 1, 25.0927700, 121.5273450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1666', 1, 24.0979360, 120.5602100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1184', 1, 23.5155790, 121.3765880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 537', 1, 24.8664980, 121.2215670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1421', 1, 23.5507050, 120.3470600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 789', 1, 24.6719730, 121.7635720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 587', 1, 24.8272380, 121.0478140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 140', 1, 23.6935770, 120.4680650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 46', 1, 24.9602990, 121.2828400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 728', 1, 24.9540890, 121.2989010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 662', 1, 24.0886660, 120.6956990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 227', 1, 24.0194340, 121.1312950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 11', 1, 24.9993750, 121.4302430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 876', 1, 25.0837720, 121.3773980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1519', 1, 24.8138830, 120.9671120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 949', 1, 24.7720740, 121.0097480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 214', 1, 24.9371130, 121.1238120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 812', 1, 24.8183870, 120.9954680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 132', 1, 23.5248070, 120.4563010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1058', 1, 23.4357160, 120.4359860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 955', 1, 24.8574350, 121.0189270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1557', 1, 23.9831110, 121.5894220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 345', 1, 23.4510030, 120.4807090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 28', 1, 24.2431050, 120.7184600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 517', 1, 23.3067390, 120.2940810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 350', 1, 24.0499320, 120.4929510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 31', 1, 23.3200650, 120.3146700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1609', 1, 24.2600140, 120.5400880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 81', 1, 24.2106520, 120.7956380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1369', 1, 23.9510870, 120.5660840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1024', 1, 22.6195170, 120.3223940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1500', 1, 24.2670850, 120.7484470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 108', 1, 23.8273960, 120.4636450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1668', 1, 24.0977450, 120.5602040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 40', 1, 24.3014110, 120.7226180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1439', 1, 23.3630390, 120.3598490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 235', 1, 24.0815840, 120.6476070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 421', 1, 23.0048460, 120.2152350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 133', 1, 23.5244870, 120.4706670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1678', 1, 24.2127120, 120.5565730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 501', 1, 23.1329650, 120.2827350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 237', 1, 24.1060690, 120.6340940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 232', 1, 24.2298250, 120.6413630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1291', 1, 23.0795940, 121.1758040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1052', 1, 22.7898170, 120.3330110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1093', 1, 23.4443490, 120.5062170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 498', 1, 23.0962580, 120.2870370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 200', 1, 25.0242070, 121.9717440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 516', 1, 23.3094930, 120.2819410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1657', 1, 22.4829290, 120.5430330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 578', 1, 24.7054920, 121.0628400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 267', 1, 24.0030870, 121.0858370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 412', 1, 22.8768280, 120.2210280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 110', 1, 22.4600720, 120.4709620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1648', 1, 22.3322780, 120.3719240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1009', 1, 24.2283670, 120.8371420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1224', 1, 23.7623840, 120.6963370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 904', 1, 24.9940030, 121.4479190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1672', 1, 23.9100950, 120.5426900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 600', 1, 25.1279860, 121.7811940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 629', 1, 22.9829060, 120.2114470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 787', 1, 24.8114580, 121.7675310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1288', 1, 22.9505740, 120.1786710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 847', 1, 22.9740560, 120.2438430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1088', 1, 22.4958360, 120.4440700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 4', 1, 25.0703810, 121.4358220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 28', 1, 22.5901110, 120.3151790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 879', 1, 24.6783740, 121.3860400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 161', 1, 24.6837600, 120.8744950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1145', 1, 24.2014440, 120.6609160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 367', 1, 23.9370110, 120.4825600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 478', 1, 24.9708480, 121.1104490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1506', 1, 24.5691960, 120.7578990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 272', 1, 25.0253740, 121.0864430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1476', 1, 22.8808010, 121.2325270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1366', 1, 24.2778290, 120.5784110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 947', 1, 24.7795510, 121.0046300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1319', 1, 25.0635450, 121.2651690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 51', 1, 24.8550210, 121.2202750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 435', 1, 23.0538050, 120.2188990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1229', 1, 23.8086890, 120.7119580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 585', 1, 24.7843630, 121.0485650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 55', 1, 25.0707510, 121.4754490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1659', 1, 22.6294160, 120.5472220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 107', 1, 23.4425430, 120.4556570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 740', 1, 25.0207120, 121.5259440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 296', 1, 22.6838950, 120.3089890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1025', 1, 22.6280940, 120.3425220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1411', 1, 23.9757730, 120.3528700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 887', 1, 24.9728170, 121.3951980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1512', 1, 24.8030680, 120.9798790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 185', 1, 23.7285920, 120.5906580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 206', 1, 25.1529130, 121.4115800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 127', 1, 24.0039980, 120.4614450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 202', 1, 23.1881010, 120.1332990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 920', 1, 25.0442320, 121.5366250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 18', 1, 25.0578250, 121.4351790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1516', 1, 24.8126610, 120.9808230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1208', 1, 24.2487790, 120.6965300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 780', 1, 23.3451370, 120.4288350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1357', 1, 24.0982250, 120.5733950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1187', 1, 24.9247380, 121.3714920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 942', 1, 24.7894030, 121.0199030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1621', 1, 23.6957480, 120.5203200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1590', 1, 24.0070270, 121.6149940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 628', 1, 22.9978990, 120.2092430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1541', 1, 22.9059950, 120.2668140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 996', 1, 25.0728980, 121.6830200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1470', 1, 23.6023300, 120.4004310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 14', 1, 25.0640160, 121.4385900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1265', 1, 23.2441700, 120.1893620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1375', 1, 23.9411250, 120.5760830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 783', 1, 24.6975820, 121.7692800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1698', 1, 24.1329880, 120.5536120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1466', 1, 23.5586470, 120.4083320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 748', 1, 25.0509000, 121.5302570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 803', 1, 23.3795110, 120.1668750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 526', 1, 23.5751040, 120.2988610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1225', 1, 23.7620410, 120.6971260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1356', 1, 24.0945720, 120.5697800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1643', 1, 23.5223130, 120.3832810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 52', 1, 24.1378200, 120.7325470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1675', 1, 24.2864450, 120.5498890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1026', 1, 22.6300440, 120.3263850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1039', 1, 22.6729470, 120.3316530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 894', 1, 25.1643480, 121.4569580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1123', 1, 22.7529670, 121.1479780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 422', 1, 23.6361850, 120.2256950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1699', 1, 24.0102660, 120.5529620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 810', 1, 24.8011300, 121.0024950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1559', 1, 23.9882420, 121.5882790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 961', 1, 24.7024170, 120.9209940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1468', 1, 23.3297600, 120.4072000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1455', 1, 23.0624230, 120.3896590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1279', 1, 22.9728850, 120.1834240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 128', 1, 24.0044640, 120.4605870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 592', 1, 25.0269000, 121.0643150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1429', 1, 22.7598730, 120.3644840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1097', 1, 24.1064560, 120.5000000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 983', 1, 24.4282780, 118.2428670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 184', 1, 23.7349020, 120.5972560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 295', 1, 22.6820790, 120.3104050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1055', 1, 22.7237330, 120.3301620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 204', 1, 25.9731360, 119.9294560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 862', 1, 24.8729070, 120.9542370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 348', 1, 23.4450080, 120.4952410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 809', 1, 24.8004780, 120.9901300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 147', 1, 23.1155010, 120.4712410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 244', 1, 24.2079610, 120.6512060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1511', 1, 24.8034330, 120.9742780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 700', 1, 24.1467340, 120.6829800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1098', 1, 24.1025000, 120.5180560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1258', 1, 24.1243960, 121.6479960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1100', 1, 23.8821490, 120.5010990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1233', 1, 24.1151420, 120.7038960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 753', 1, 24.9648220, 121.5172110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 599', 1, 24.6415470, 121.7870680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 230', 1, 24.1468220, 120.6419960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1310', 1, 25.0736420, 121.2600790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1277', 1, 22.9782340, 120.1843460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1303', 1, 23.1825780, 121.2522200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 820', 1, 24.6056990, 121.0014600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 834', 1, 23.4611210, 120.2421860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1676', 1, 23.9461700, 120.5631600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1612', 1, 24.0948750, 120.5203470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1640', 1, 23.4960450, 120.3862790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 38', 1, 24.1184080, 120.4950590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1218', 1, 24.3296530, 120.7115940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 168', 1, 24.1621520, 120.6059090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1450', 1, 24.6374070, 121.8336210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1456', 1, 22.6390560, 120.4011820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1692', 1, 23.6511730, 120.5605750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 477', 1, 24.9695640, 121.1004070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 518', 1, 23.3081190, 120.2936300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1673', 1, 24.1906150, 120.5454470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1117', 1, 22.9156500, 121.1371850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 157', 1, 24.6706330, 120.8856850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 994', 1, 25.0661930, 121.6706930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 635', 1, 23.5492400, 120.1948660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1099', 1, 23.9534890, 120.5004660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 885', 1, 25.0515510, 121.3803540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1484', 1, 24.9405230, 121.2232950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 965', 1, 23.9727740, 120.9261860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1215', 1, 24.3109200, 120.7087290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 724', 1, 24.9739020, 121.3073070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 94', 1, 25.1447120, 121.7947660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 995', 1, 25.0683940, 121.6835350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 351', 1, 22.6835040, 120.4842070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 999', 1, 25.1043900, 121.7260430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 26', 1, 24.1501650, 120.7311680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1325', 1, 23.6594380, 119.5628790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 187', 1, 23.8798530, 120.5871280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1561', 1, 23.9641320, 121.5896630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 494', 1, 23.0357290, 120.2948160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1114', 1, 22.9878490, 121.1412510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1317', 1, 25.0032740, 121.2509430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1425', 1, 23.5073640, 120.3646340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 455', 1, 25.0187630, 121.2839450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 460', 1, 24.9985290, 121.2877800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 475', 1, 22.7736840, 121.0982610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1338', 1, 23.8261160, 120.7755160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1458', 1, 23.4882910, 120.4003500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1576', 1, 23.9747740, 121.5975650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 814', 1, 24.8188150, 120.9957150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 540', 1, 24.8890890, 121.2128450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1513', 1, 24.8067110, 120.9786880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1520', 1, 24.7857170, 120.9677770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 374', 1, 22.6959710, 120.4958260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 978', 1, 23.8720050, 120.9170830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 241', 1, 24.1983660, 120.6424680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 845', 1, 22.9739910, 120.2480540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1318', 1, 24.9149350, 121.2472310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1155', 1, 24.4016280, 120.6647460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1014', 1, 24.0276260, 120.8409670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 25', 1, 23.8967850, 121.5559370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1304', 1, 25.0902190, 121.2523380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1474', 1, 24.0175570, 120.3945730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 425', 1, 22.9190450, 120.2260760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1390', 1, 25.1166160, 121.5039770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1600', 1, 22.6347730, 120.5405440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 102', 1, 25.0556280, 121.6323260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1034', 1, 23.9200500, 120.3268680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 794', 1, 25.1430070, 121.7654390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1552', 1, 23.0467220, 120.2623450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1486', 1, 24.9899380, 121.2356540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1569', 1, 25.0397710, 121.5776630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 444', 1, 24.8725810, 121.2862780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 8', 1, 25.0206930, 121.4342560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1593', 1, 23.4422820, 120.5207650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1399', 1, 25.0068870, 121.4944980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 194', 1, 23.3015320, 120.5985920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1267', 1, 23.1519520, 120.1845720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 36', 1, 24.3295840, 120.7289310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 493', 1, 23.0318580, 120.2794520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 784', 1, 24.8020600, 121.7654170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 598', 1, 24.6336180, 121.7897450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1418', 1, 23.7661110, 120.3591080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1151', 1, 22.2523260, 120.6565920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 21', 1, 24.9598520, 121.4081100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 463', 1, 25.0576110, 121.2889440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 609', 1, 24.2575880, 120.8246590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 13', 1, 25.0019670, 121.4265950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 906', 1, 23.3237700, 121.4592000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 234', 1, 24.0772500, 120.6478480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 519', 1, 23.3090600, 120.2858410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1272', 1, 22.9871180, 120.1870020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1416', 1, 22.8768180, 120.3518930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 190', 1, 23.8625030, 120.5934530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 80', 1, 24.6162820, 120.7923660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 713', 1, 25.0303510, 121.3009070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1686', 1, 22.6956000, 120.5538900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1379', 1, 24.1114260, 120.5842370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 553', 1, 23.1948270, 119.4221220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 795', 1, 24.7552690, 121.7576010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1083', 1, 24.0363430, 120.4361150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 404', 1, 24.1395870, 120.6146480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1432', 1, 22.7511320, 120.3524670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1193', 1, 25.0615960, 121.3703500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1543', 1, 23.0178710, 120.2625270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 895', 1, 23.7668280, 121.4561690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 873', 1, 25.0906810, 121.3836530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1517', 1, 24.8095450, 120.9611300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1287', 1, 22.9460540, 120.1802160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 336', 1, 23.2704490, 120.3150610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 173', 1, 22.6251770, 120.5871820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1023', 1, 22.6503830, 120.3245990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 239', 1, 24.3416570, 120.6386800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1029', 1, 23.4525920, 120.3390990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1397', 1, 25.0316540, 121.5071210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 530', 1, 24.8709800, 121.2157200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 402', 1, 24.1829770, 120.6145620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1340', 1, 23.9844150, 120.7752160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1430', 1, 22.7595810, 120.3652940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1536', 1, 22.8667050, 120.2563740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1616', 1, 23.9495470, 120.5226270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 830', 1, 22.8783700, 120.2521420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1583', 1, 24.9990160, 121.6087340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1133', 1, 24.0850170, 120.6600360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 39', 1, 24.2138180, 120.7229130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 33', 1, 24.1598720, 120.4857410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 867', 1, 23.9559010, 120.9414320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 134', 1, 23.5273050, 120.4560700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1563', 1, 25.0661640, 121.5784620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 40', 1, 24.4277460, 118.4294630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 511', 1, 22.9738930, 120.2880510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 391', 1, 24.2055730, 120.6288420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1337', 1, 24.1850710, 121.3420630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 285', 1, 25.0597010, 121.5637480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1049', 1, 23.2915840, 120.3256930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 723', 1, 24.9706190, 121.2903770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1571', 1, 25.0531400, 121.5900920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1198', 1, 24.1499110, 120.7131220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1442', 1, 25.1207590, 121.8225320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1694', 1, 23.5898390, 120.5452910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 464', 1, 24.9834230, 121.2777010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1000', 1, 25.1176360, 121.7259730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1480', 1, 24.8526160, 121.2238580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 103', 1, 25.2238880, 121.6310550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 369', 1, 23.6855550, 120.4838420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 24', 1, 25.0851230, 121.5600840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1423', 1, 23.5074040, 120.3553370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1558', 1, 23.9889240, 121.5841700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 513', 1, 23.0536080, 120.2995040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 764', 1, 23.4840850, 120.4140940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 9', 1, 25.0085690, 121.4305330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1650', 1, 22.5295290, 120.3702560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1', 1, 25.1587550, 121.4229740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1534', 1, 22.8800200, 120.2746940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 430', 1, 22.9751220, 120.2139260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 66', 1, 25.0036340, 121.5116270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 932', 1, 24.9674630, 121.5371290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 619', 1, 23.4597030, 120.1987550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 615', 1, 24.5932950, 120.8246220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1472', 1, 23.3492840, 120.4075760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 472', 1, 22.8019290, 121.0936960);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 222', 1, 24.7257690, 121.1308660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1481', 1, 24.9382610, 121.2318400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 690', 1, 24.4981710, 120.6928130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 69', 1, 24.9882950, 121.4693340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 416', 1, 22.9979480, 120.2343910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 362', 1, 23.8520280, 120.4890610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 67', 1, 25.0039450, 121.4849870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1226', 1, 22.0626530, 120.7159010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1013', 1, 22.0163700, 120.8374160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 580', 1, 24.8784560, 121.0548250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1311', 1, 24.9461360, 121.2566780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1186', 1, 25.0012910, 121.3628930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 767', 1, 23.8586960, 120.4306910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 979', 1, 24.6853390, 120.9306660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1096', 1, 22.6916850, 120.5030090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1444', 1, 24.5204240, 121.8333520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 289', 1, 22.6377680, 120.3108560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 113', 1, 22.6539030, 120.4737030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 329', 1, 23.3070000, 120.3158500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 957', 1, 24.6313160, 121.0118190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1386', 1, 25.9626560, 119.9774460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1128', 1, 24.1562990, 120.6588020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 321', 1, 22.6969460, 120.3016500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 98', 1, 25.2248690, 121.6338820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 324', 1, 23.3403000, 120.3134250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 437', 1, 22.9574300, 120.2170690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1560', 1, 23.9960690, 121.5948400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1350', 1, 23.9830860, 120.5678000);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1330', 1, 25.0020010, 121.3442460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 401', 1, 24.1821790, 120.6116490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 386', 1, 24.4122280, 120.6157800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 614', 1, 24.5599750, 120.8217570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1158', 1, 24.1192990, 120.6665750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1412', 1, 22.6279850, 120.3486800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1112', 1, 22.4495370, 120.5026980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 137', 1, 22.6558090, 120.4678080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1307', 1, 25.1143530, 121.2591510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 735', 1, 25.0829020, 121.5120880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 480', 1, 24.4392870, 118.3342340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 522', 1, 22.7210850, 120.2902290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 141', 1, 23.6978510, 120.4608550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 383', 1, 24.1659160, 120.6185590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1550', 1, 23.1646170, 120.2706330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1604', 1, 22.5568880, 120.5401150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 12', 1, 24.9942170, 121.4320830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 119', 1, 23.4587290, 120.4724050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 717', 1, 25.0104010, 121.3102140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 400', 1, 24.1093350, 120.6241110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1451', 1, 24.6337110, 121.8314430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1073', 1, 23.5544180, 120.4342910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 453', 1, 25.0418940, 121.2851200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 331', 1, 22.7223220, 120.3168690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1094', 1, 24.0615810, 120.5174980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1278', 1, 22.9616190, 120.1890460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 595', 1, 24.8301210, 121.7777500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1427', 1, 23.7040550, 120.3653740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 746', 1, 25.0565420, 121.5281490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1605', 1, 22.5599690, 120.5401680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1243', 1, 25.0838790, 121.7044240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 908', 1, 25.2142790, 121.4508430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 17', 1, 25.0514690, 121.4387670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1188', 1, 24.9098900, 121.3655540);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1172', 1, 24.9659940, 121.3280830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1469', 1, 23.3281780, 120.4064230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1601', 1, 22.4902300, 120.5399640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 945', 1, 24.8240300, 121.0150750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 60', 1, 24.0046160, 120.6764780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 645', 1, 23.2638750, 120.2102990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 808', 1, 24.7871050, 120.9853990);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 212', 1, 24.9806900, 121.4120360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 465', 1, 24.9843660, 121.2684200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1537', 1, 22.8188700, 120.2723230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 179', 1, 22.3800250, 120.5966290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1393', 1, 25.0719120, 121.4927010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1426', 1, 22.9305220, 120.3520810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1169', 1, 24.9911490, 121.3165770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 228', 1, 23.8325730, 120.6411800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 220', 1, 24.9122400, 121.1157490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1685', 1, 23.6999630, 120.5477640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 223', 1, 24.7262900, 121.1285110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1204', 1, 24.0694920, 120.6964450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1092', 1, 23.4448210, 120.4991890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 829', 1, 23.4654850, 120.2551350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 964', 1, 23.9717000, 120.9281340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 815', 1, 24.8083370, 120.9819550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1641', 1, 22.5763060, 120.3710230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 153', 1, 24.0641970, 120.8764900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1387', 1, 25.0932310, 121.4980820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 840', 1, 22.9988420, 120.2496210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 466', 1, 24.9598760, 121.2755120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1415', 1, 22.5622130, 120.3492380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 730', 1, 25.0923760, 121.5274200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1105', 1, 22.6741740, 120.5107390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1223', 1, 23.8515330, 120.6962940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 6', 1, 25.0323540, 121.4205930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1144', 1, 24.1897100, 120.6620210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 934', 1, 25.1354940, 121.5458300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 152', 1, 24.7043130, 120.8883400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 924', 1, 24.9963320, 121.5407660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 937', 1, 24.8749710, 121.0181110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 99', 1, 25.0557110, 121.6322400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 29', 1, 22.9735270, 120.3164290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1352', 1, 23.9713870, 120.5712340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1254', 1, 25.0616880, 121.6513860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 162', 1, 24.6374410, 120.8828690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1146', 1, 24.2007590, 120.6569570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 333', 1, 22.7165430, 120.3096160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 176', 1, 24.0913890, 120.5883350);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1364', 1, 24.1982830, 120.5808140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 363', 1, 22.6612400, 120.4879300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1660', 1, 22.6230780, 120.5572110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 816', 1, 24.8429100, 120.9933970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 199', 1, 24.1271770, 120.6074970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1250', 1, 24.1562500, 121.6503780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1336', 1, 24.9572600, 121.3541700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 759', 1, 23.4686540, 120.4287230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 596', 1, 24.6833700, 121.7883930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1059', 1, 24.0729640, 120.4404170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 379', 1, 22.7280420, 120.4890190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1244', 1, 25.0825870, 121.6850320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 861', 1, 23.5723360, 120.2487840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1235', 1, 24.1372180, 120.7055320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 929', 1, 24.9807580, 121.5342110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 322', 1, 23.2919530, 120.3127280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 535', 1, 24.8544460, 121.2030710);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 835', 1, 23.0322680, 120.2481400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 811', 1, 24.8148330, 120.9851520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 15', 1, 23.1559860, 120.1343390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 927', 1, 25.0627620, 121.5505780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1396', 1, 25.0383850, 121.5033280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1477', 1, 25.1079360, 121.2432930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1173', 1, 23.3676780, 121.3265060);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1515', 1, 24.8138100, 120.9744820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 711', 1, 24.9409460, 121.2977100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 221', 1, 24.7258270, 121.1307690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 659', 1, 24.0612280, 120.6950340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 160', 1, 24.6718420, 120.8830080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 87', 1, 23.5990660, 120.4501160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 387', 1, 24.3332210, 120.6146850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 403', 1, 24.1457350, 120.6228450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 506', 1, 22.6711550, 120.2862440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1462', 1, 23.4870910, 120.4019330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 434', 1, 23.0579760, 120.2183250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1705', 1, 24.8110880, 121.0433610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 360', 1, 23.9525920, 120.4808380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1491', 1, 24.9803010, 121.2381430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 306', 1, 22.6656160, 120.3037100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 178', 1, 24.3433430, 120.5889470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1211', 1, 24.1017850, 120.7171300);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 43', 1, 22.9814590, 120.2293270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 684', 1, 23.8848710, 120.6910640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1403', 1, 24.9995700, 121.5058390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 738', 1, 25.0314690, 121.5272530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 651', 1, 24.1648000, 120.6945290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 74', 1, 25.0609350, 121.4649400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 696', 1, 24.1707960, 120.6906720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 946', 1, 24.8131190, 121.0227250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1703', 1, 24.8111120, 121.0433560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1696', 1, 22.4472310, 120.5586810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 752', 1, 23.6024480, 121.5202050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 943', 1, 24.7953060, 121.0127790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 980', 1, 23.9051720, 120.9267870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 626', 1, 22.9921950, 120.1908160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1708', 1, 24.7786110, 121.0316080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 253', 1, 24.1713680, 120.6438030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1011', 1, 24.6017280, 120.8300240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1012', 1, 24.4965210, 120.8282320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 975', 1, 23.9653130, 120.9357670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 582', 1, 24.7924720, 121.0592290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 667', 1, 24.1022060, 120.6869440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 798', 1, 23.4589850, 120.1532110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 266', 1, 24.7709350, 121.0767230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 528', 1, 24.8708340, 121.2175170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 658', 1, 23.4646640, 120.6893210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1217', 1, 24.3289340, 120.7153110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1089', 1, 23.3485160, 120.4476110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 167', 1, 23.8341290, 120.6024120);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 207', 1, 24.9347590, 121.4013610);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 782', 1, 24.7301540, 121.7656210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1290', 1, 23.5818840, 120.1852050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1148', 1, 23.9529500, 120.6627770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 281', 1, 25.0061090, 121.5577500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 890', 1, 24.9623760, 121.3916410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 297', 1, 23.0844250, 120.3045680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1370', 1, 23.9466500, 120.5758260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 791', 1, 24.6859040, 121.7670910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1545', 1, 23.5127660, 120.2578500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 236', 1, 23.9704550, 120.6436910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 37', 1, 22.5753550, 120.4815780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 878', 1, 25.0778790, 121.3969950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 406', 1, 24.0186260, 120.6274580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1428', 1, 23.8950050, 120.3649340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1492', 1, 24.9638350, 121.2338140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1080', 1, 23.7090060, 120.4466880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 888', 1, 23.1164040, 121.3894580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1503', 1, 24.3901810, 120.7593850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 755', 1, 23.4342440, 120.4154620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1522', 1, 23.9600090, 120.9726420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 877', 1, 25.0785390, 121.3970910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 62', 1, 24.1715490, 120.6938530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1078', 1, 23.7071100, 120.4360660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 467', 1, 23.5695480, 119.5832260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1047', 1, 22.7015590, 120.3239230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 875', 1, 24.4389210, 121.3788680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 729', 1, 23.2697450, 121.3072690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 320', 1, 23.2138780, 120.3077760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 29', 1, 23.9829150, 120.7353850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 706', 1, 25.1268640, 121.7377690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 837', 1, 22.8666310, 120.2562940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1120', 1, 22.7662890, 121.1375770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 248', 1, 24.3965810, 120.6470270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 325', 1, 22.7868450, 120.3145780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1349', 1, 24.2313260, 120.5728160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 936', 1, 24.9611160, 121.5309980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1497', 1, 21.9791300, 120.7524970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 24', 1, 24.9631490, 121.4253190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1210', 1, 24.0952380, 120.7063740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 82', 1, 22.8864300, 120.3336810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 768', 1, 23.8580280, 120.4293230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 901', 1, 25.0090260, 121.4635080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 19', 1, 24.9791440, 121.4398400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 180', 1, 22.3744490, 120.6019560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 175', 1, 24.0874220, 120.5944130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1392', 1, 25.0753710, 121.4895200);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1246', 1, 25.1844130, 121.6870220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1636', 1, 23.3909640, 120.3773900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1709', 1, 24.8439610, 121.0343760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 269', 1, 24.8873270, 121.0842600);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1327', 1, 23.5702320, 119.5715580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1280', 1, 23.1656090, 120.1885900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1230', 1, 24.2965320, 120.7160570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 335', 1, 23.4089380, 120.3189670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1526', 1, 24.9065910, 120.9754750);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1109', 1, 24.0361370, 120.5015390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1312', 1, 24.9451490, 121.2452410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1434', 1, 23.3330800, 120.3626760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 620', 1, 23.0223740, 120.2112380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1345', 1, 24.4486830, 120.7794480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1232', 1, 24.5699480, 120.7129780);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1165', 1, 23.3828400, 121.3301220);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 359', 1, 23.9547930, 120.4898550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 247', 1, 24.3881240, 120.6508680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 574', 1, 24.6567100, 120.8604940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 584', 1, 22.6932400, 121.0486080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1479', 1, 23.1246380, 121.2281870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 417', 1, 22.9864570, 120.2200090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 909', 1, 25.1735780, 121.4579830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 892', 1, 23.5693370, 121.3829930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1580', 1, 23.9624110, 121.6044740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 449', 1, 24.8597760, 121.2824210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 492', 1, 23.4466870, 120.2872520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 744', 1, 25.0047180, 121.5195290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 432', 1, 23.1792300, 120.2289410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1599', 1, 22.6351250, 120.5410910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1295', 1, 24.9119920, 121.1746930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 339', 1, 24.0844780, 120.4851830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 31', 1, 24.2597540, 120.7347040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1075', 1, 23.5508480, 120.4333790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1619', 1, 23.8803190, 120.5214040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1149', 1, 23.9587350, 120.6724280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 807', 1, 23.9787980, 120.9941640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 576', 1, 24.0358280, 120.8518680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 268', 1, 22.8124320, 121.0895440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 80', 1, 24.7793850, 120.9151410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1016', 1, 24.0142790, 120.8487460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 630', 1, 22.9966440, 120.1913090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1297', 1, 24.9237990, 121.1767420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1598', 1, 22.6428040, 120.5336340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 699', 1, 24.1303490, 120.6875930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1654', 1, 23.6101360, 120.5451360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 843', 1, 22.9590550, 120.2526460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 672', 1, 23.9949810, 120.6889080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1007', 1, 24.7636870, 121.7277160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 461', 1, 24.9110090, 121.2795570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 554', 1, 23.2134440, 119.4255230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1373', 1, 23.8491190, 120.5710240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1438', 1, 22.7307540, 120.3598430);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 45', 1, 24.1824190, 120.7191680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1190', 1, 25.0583400, 121.3655110);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 796', 1, 24.7502560, 121.7718870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 106', 1, 23.4418780, 120.4558450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1617', 1, 23.7267160, 120.5236460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1037', 1, 23.8638030, 120.3296360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1464', 1, 22.5911800, 120.4027860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 531', 1, 24.8270830, 121.2055390);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 196', 1, 24.1082580, 120.5970470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 552', 1, 24.9650070, 121.2038590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1197', 1, 23.8390500, 120.7017820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 30', 1, 22.6997380, 120.3029640);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1236', 1, 24.1267900, 120.7108160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1505', 1, 21.9441900, 120.7448480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1626', 1, 24.0359360, 120.5355440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1452', 1, 24.6276590, 121.8329770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 792', 1, 24.6683460, 121.7720260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 707', 1, 25.1361690, 121.7330700);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 319', 1, 22.9747720, 120.3198950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1125', 1, 25.0528050, 121.1530690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1565', 1, 25.0697250, 121.5751250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 259', 1, 24.0134270, 120.6348770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 15', 1, 25.0644140, 121.4267670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1227', 1, 24.4961800, 120.7006290);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1596', 1, 24.0684530, 120.5265270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 515', 1, 23.3074390, 120.2800480);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 675', 1, 22.1992910, 120.6893740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 426', 1, 22.9188670, 120.2130030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 32', 1, 23.5854530, 120.3015210);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 11', 1, 23.6274810, 120.4686820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 293', 1, 23.0360400, 120.3008880);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 831', 1, 22.8835940, 120.2476890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 287', 1, 23.0780740, 120.3026100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1241', 1, 25.0953740, 121.7058670);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1351', 1, 23.9832290, 120.5685140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 277', 1, 23.7798910, 121.5605660);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 671', 1, 23.9871540, 120.6793050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1706', 1, 22.6771440, 121.0414680);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 81', 1, 22.6470470, 120.3316800);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1066', 1, 23.4921240, 120.4331050);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1376', 1, 23.9045240, 120.5836520);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1684', 1, 23.5159240, 120.5477860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1154', 1, 23.9372610, 120.6652400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1174', 1, 24.9632170, 121.3116310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 389', 1, 24.3331720, 120.6146370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 218', 1, 22.7542980, 121.1309460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 65', 1, 22.0556080, 121.5095080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1632', 1, 24.1183100, 120.5263230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 611', 1, 24.3192650, 120.8233770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 956', 1, 24.8483030, 121.0243870);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1521', 1, 24.7679970, 120.9784090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 130', 1, 23.8788720, 120.4591440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 496', 1, 22.6768720, 120.2993380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 145', 1, 23.5966720, 120.4599170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1635', 1, 23.0788530, 120.3678260);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 91', 1, 24.7897350, 121.8150010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 575', 1, 23.7081800, 120.8534130);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 156', 1, 24.6846910, 120.8832930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1285', 1, 23.0507700, 120.1896410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 747', 1, 25.0627280, 121.5144160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 870', 1, 24.6483430, 120.9547360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 372', 1, 23.8887810, 120.4804460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1710', 1, 24.8910160, 121.0404860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1585', 1, 25.0542340, 121.6045650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 646', 1, 24.9056710, 121.8707370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 124', 1, 24.0489230, 120.4739980);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 701', 1, 24.1318620, 120.6899910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1077', 1, 23.5172270, 120.4532380);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 666', 1, 24.0952870, 120.6941970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 365', 1, 22.5899320, 120.4840830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 122', 1, 23.4919170, 120.4719490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 193', 1, 22.8392990, 120.6056360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 292', 1, 22.6182450, 120.3166760);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 992', 1, 22.3416810, 120.8949490);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1222', 1, 24.5505000, 120.6993630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 683', 1, 23.9550480, 120.6803730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 155', 1, 24.6143360, 120.8918010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 903', 1, 24.9921500, 121.4494910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 694', 1, 24.1669200, 120.6776580);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1283', 1, 23.1640850, 120.1809080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 125', 1, 22.8247040, 120.4623040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 529', 1, 24.8689650, 121.2212830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 129', 1, 23.9133080, 120.4705330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 290', 1, 22.6306390, 120.3170570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 429', 1, 22.9645380, 120.2272240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 568', 1, 24.6936050, 120.8603010);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1588', 1, 24.0086490, 121.6094150);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 82', 1, 24.5946020, 120.7903920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1056', 1, 22.7193880, 120.3253930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1422', 1, 23.5507840, 120.3458910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1286', 1, 23.0541070, 120.1898450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1372', 1, 23.8618160, 120.5796500);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 846', 1, 22.9710870, 120.2545450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 229', 1, 24.1655200, 120.6451930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 75', 1, 25.1270730, 121.4661470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 381', 1, 24.1181140, 120.4854620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 170', 1, 24.0773280, 120.6073090);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 739', 1, 23.8878590, 121.5246950);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 183', 1, 23.7289700, 120.5904170);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 192', 1, 23.9298970, 120.6031360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 564', 1, 24.9217410, 121.1942410);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 636', 1, 22.9361640, 120.1957510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1385', 1, 26.2207560, 119.9852940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 19', 1, 26.1600120, 119.9434630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 397', 1, 24.3504490, 120.6276460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 624', 1, 23.0803240, 120.1948340);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1063', 1, 23.4676010, 120.4340330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1314', 1, 24.9012290, 121.2643650);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 555', 1, 24.7067590, 121.1806420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 490', 1, 23.4590440, 120.2987910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 459', 1, 24.9965550, 121.2882470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 612', 1, 24.3104660, 120.8228890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 166', 1, 24.4490300, 120.8737440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 960', 1, 24.7597410, 121.0054030);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1030', 1, 22.5681380, 120.3436590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1195', 1, 24.9567050, 121.3642930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 276', 1, 23.9706170, 121.5702810);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 761', 1, 23.4854470, 120.4202250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 58', 1, 24.9400130, 121.4710240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1110', 1, 24.1067550, 120.5027460);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 299', 1, 22.8117690, 120.3005720);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 41', 1, 24.2978180, 120.7238190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 368', 1, 23.6888810, 120.4804840);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 510', 1, 22.9673190, 120.2923970);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 743', 1, 25.0049660, 121.5197590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 489', 1, 22.6304850, 120.2826440);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 864', 1, 23.9700090, 120.9538560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1234', 1, 24.1795710, 120.7013530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 257', 1, 24.1318620, 120.6468080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 972', 1, 24.8395650, 120.9291320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1587', 1, 24.0396980, 121.6035940);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 973', 1, 24.8458600, 120.9280370);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 916', 1, 23.9246940, 121.5357510);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1129', 1, 24.1510510, 120.6527250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 164', 1, 24.6582110, 120.8820100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 608', 1, 24.2602730, 120.8157550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 457', 1, 24.9957000, 121.2847820);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1535', 1, 23.0298000, 120.2737930);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1161', 1, 24.1289150, 120.6691770);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1702', 1, 24.8249310, 121.0318550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 770', 1, 22.5901150, 120.4200590);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1260', 1, 23.1851130, 120.1854730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1441', 1, 23.4111090, 120.3542860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1401', 1, 24.9994000, 121.4958550);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 75', 1, 22.9894640, 120.2429900);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 65', 1, 25.0166000, 121.4720320);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1271', 1, 22.9967480, 120.1851890);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 217', 1, 22.7683070, 121.1213280);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 863', 1, 23.9665830, 120.9438190);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 590', 1, 24.8986790, 121.0575180);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1509', 1, 23.9679990, 120.9617630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1460', 1, 23.4904410, 120.4038420);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 907', 1, 25.0480040, 121.4525910);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 851', 1, 23.0423580, 120.2476730);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 79', 1, 24.9165020, 121.5474400);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 323', 1, 23.3016350, 120.3171530);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 52', 1, 24.9402360, 121.2228920);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1381', 1, 24.1776820, 120.5822310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 935', 1, 24.9607910, 121.5313040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 37', 1, 24.2771200, 120.7224080);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1194', 1, 23.1006650, 121.3677690);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1046', 1, 22.7118820, 120.3252270);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 131', 1, 23.5286920, 120.4564240);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 859', 1, 23.1148100, 120.2370040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1201', 1, 24.2315070, 120.7084230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 116', 1, 22.5472170, 120.4637630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1518', 1, 24.8215860, 120.9809140);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 869', 1, 24.6427700, 120.9553310);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 881', 1, 24.9460630, 121.3854450);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1549', 1, 22.7407180, 120.2635790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 88', 1, 23.8222730, 120.7850860);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1069', 1, 23.9524600, 120.4403850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1405', 1, 25.0004110, 121.4962470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 573', 1, 23.8069860, 120.8544160);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 282', 1, 24.9885130, 121.5641020);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 911', 1, 25.1405160, 121.4600100);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1665', 1, 22.4172670, 120.5443790);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1126', 1, 24.9626090, 121.1560360);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1281', 1, 23.1652730, 120.1779250);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 726', 1, 24.9511850, 121.2910470);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 97', 1, 23.9960300, 121.6381570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 89', 1, 24.2282490, 120.5140330);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 551', 1, 24.9574150, 121.2031620);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 778', 1, 23.3561540, 120.4202630);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 456', 1, 23.2129710, 121.2780230);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 382', 1, 24.1293850, 120.4904560);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 1431', 1, 22.9635800, 120.3647040);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 5', 1, 25.0446740, 121.4650850);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 188', 1, 23.8720200, 120.5878740);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 300', 1, 23.1286050, 120.3145570);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Attached Bakery - 181', 1, 24.2795600, 120.6000830);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 53', 1, 25.0141840, 121.2220070);

INSERT INTO dbo.Store (StoreId, DisplayName, ChannelType, Latitude, Longitude)

VALUES (NEWID(), N'Belle Croissant Flagship Bakery - 27', 1, 23.7582600, 120.3079480);
GO

-- 4) Ensure uniqueness for DisplayName and (Latitude, Longitude)
ALTER TABLE [dbo].[Store] ADD CONSTRAINT [UQ_Store_DisplayName] UNIQUE ([DisplayName]);
ALTER TABLE [dbo].[Store] ADD CONSTRAINT [UQ_Store_LatLon] UNIQUE ([Latitude], [Longitude]);
GO

-- =============================================
-- Driver Table
-- =============================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Driver](
	[DriverId] [UNIQUEIDENTIFIER] NOT NULL,
	[Username] [VARCHAR](50) NOT NULL,
	[Password] [VARCHAR](64) NOT NULL,
	[FirstName] [NVARCHAR](50) NOT NULL,
	[LastName] [NVARCHAR](50) NOT NULL,
	[PhoneNumber] [NVARCHAR](20) NULL,
	[Email] [NVARCHAR](100) NULL,
	[LicenseNumber] [VARCHAR](20) NOT NULL,
	[LicenseExpiryDate] [DATE] NULL,
	[Status] [TINYINT] NOT NULL,
	[HireDate] [DATE] NOT NULL,
	[VehicleTagNumber] [VARCHAR](20) NULL,
 CONSTRAINT [PK_Driver] PRIMARY KEY CLUSTERED 
(
	[DriverId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- =============================================
-- Vehicle Table
-- =============================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Vehicle](
	[VehicleId] [UNIQUEIDENTIFIER] NOT NULL,
	[TagNumber] [VARCHAR](20) NOT NULL,
	[Model] [NVARCHAR](50) NOT NULL,
	[Manufacturer] [NVARCHAR](50) NULL,
	[Year] [INT] NULL,
	[Capacity] [DECIMAL](10, 2) NULL,
	[Status] [TINYINT] NOT NULL,
	[LastMaintenanceDate] [DATE] NULL,
	[PurchaseDate] [DATE] NULL,
	[Mileage] [DECIMAL](10, 2) NULL,
 CONSTRAINT [PK_Vehicle] PRIMARY KEY CLUSTERED 
(
	[VehicleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

-- =============================================
-- Indexes
-- =============================================

-- Unique constraint on Driver.Username
CREATE UNIQUE NONCLUSTERED INDEX [UQ_Driver_Username] ON [dbo].[Driver]
(
	[Username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

-- Unique constraint on Driver.LicenseNumber
CREATE UNIQUE NONCLUSTERED INDEX [UQ_Driver_LicenseNumber] ON [dbo].[Driver]
(
	[LicenseNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

-- Unique constraint on Vehicle.TagNumber
CREATE UNIQUE NONCLUSTERED INDEX [UQ_Vehicle_TagNumber] ON [dbo].[Vehicle]
(
	[TagNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

-- Index on Driver.VehicleTagNumber for foreign key relationship
CREATE NONCLUSTERED INDEX [IX_Driver_VehicleTagNumber] ON [dbo].[Driver]
(
	[VehicleTagNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

-- =============================================
-- Foreign Key Constraints
-- =============================================

ALTER TABLE [dbo].[Driver]  WITH CHECK ADD  CONSTRAINT [FK_Driver_Vehicle] FOREIGN KEY([VehicleTagNumber])
REFERENCES [dbo].[Vehicle] ([TagNumber])
GO

ALTER TABLE [dbo].[Driver] CHECK CONSTRAINT [FK_Driver_Vehicle]
GO

-- =============================================
-- Default Constraints
-- =============================================

ALTER TABLE [dbo].[Driver] ADD  CONSTRAINT [DF_Driver_DriverId]  DEFAULT (NEWID()) FOR [DriverId]
GO

ALTER TABLE [dbo].[Driver] ADD  CONSTRAINT [DF_Driver_Status]  DEFAULT ((1)) FOR [Status]
GO

ALTER TABLE [dbo].[Vehicle] ADD  CONSTRAINT [DF_Vehicle_VehicleId]  DEFAULT (NEWID()) FOR [VehicleId]
GO

ALTER TABLE [dbo].[Vehicle] ADD  CONSTRAINT [DF_Vehicle_Status]  DEFAULT ((1)) FOR [Status]
GO

-- =============================================
-- Check Constraints
-- =============================================

ALTER TABLE [dbo].[Driver]  WITH CHECK ADD  CONSTRAINT [CK_Driver_Status] CHECK  (([Status]>=(0) AND [Status]<=(2)))
GO

ALTER TABLE [dbo].[Driver] CHECK CONSTRAINT [CK_Driver_Status]
GO

ALTER TABLE [dbo].[Vehicle]  WITH CHECK ADD  CONSTRAINT [CK_Vehicle_Status] CHECK  (([Status]>=(0) AND [Status]<=(2)))
GO

ALTER TABLE [dbo].[Vehicle] CHECK CONSTRAINT [CK_Vehicle_Status]
GO

ALTER TABLE [dbo].[Vehicle]  WITH CHECK ADD  CONSTRAINT [CK_Vehicle_Capacity] CHECK  (([Capacity]>(0)))
GO

ALTER TABLE [dbo].[Vehicle] CHECK CONSTRAINT [CK_Vehicle_Capacity]
GO

ALTER TABLE [dbo].[Vehicle]  WITH CHECK ADD  CONSTRAINT [CK_Vehicle_Year] CHECK  (([Year]>=(1900) AND [Year]<=(2100)))
GO

ALTER TABLE [dbo].[Vehicle] CHECK CONSTRAINT [CK_Vehicle_Year]
GO

-- =============================================
-- Driver and Vehicle Data
-- =============================================

INSERT INTO [dbo].[Vehicle] ([VehicleId], [TagNumber], [Model], [Manufacturer], [Year], [Capacity], [Status], [LastMaintenanceDate], [PurchaseDate], [Mileage])
VALUES 
('7F89B3AF-0130-42DD-8CBB-35D511F5C3B6', 'RAA-1234', 'Sprinter', 'Mercedes-Benz', 2022, 1500.00, 1, '2025-09-15', '2022-03-10', 45230.50),
('020B9CF5-420D-497A-8030-CF0039675C4A', 'RBB-5678', 'Transit', 'Ford', 2021, 1200.00, 1, '2025-08-20', '2021-06-15', 62180.30),
('16A535CC-D44B-427B-9F75-07388C0F0DC6', 'RCC-9012', 'Daily', 'Iveco', 2023, 1800.00, 1, '2025-10-01', '2023-01-20', 28450.00),
('DAEBA898-E432-4D99-BC11-1368F47DD2A5', 'RDD-3456', 'Boxer', 'Peugeot', 2020, 1300.00, 1, '2025-07-12', '2020-05-08', 78920.75),
('B4D9A56C-4DDE-4351-9419-EBF91DD6533B', 'REE-7890', 'Master', 'Renault', 2022, 1400.00, 1, '2025-09-28', '2022-11-03', 38650.25)
GO

INSERT INTO [dbo].[Driver] ([DriverId], [Username], [Password], [FirstName], [LastName], [PhoneNumber], [Email], [LicenseNumber], [LicenseExpiryDate], [Status], [HireDate], [VehicleTagNumber])
VALUES 
('33973F92-8296-40E4-89D2-26922A95857C', 'driver001', 'password123', N'Xiaoming', N'Wang', '+886912345678', 'wang.xiaoming@bellecroissant.com', 'AB12345678', '2027-12-31', 1, '2022-01-15', 'RAA-1234'),
('FF6F547E-A1A0-4D64-A788-1782E77C107F', 'driver002', 'password123', N'Zhiming', N'Chen', '+886923456789', 'chen.zhiming@bellecroissant.com', 'CD23456789', '2026-08-20', 1, '2021-03-20', 'RBB-5678'),
('037EF728-9763-423B-B7E5-5AE0BEBC37D7', 'driver003', 'password123', N'Jianguo', N'Lee', '+886934567890', 'li.jianguo@bellecroissant.com', 'EF34567890', '2028-05-15', 1, '2023-02-10', 'RCC-9012'),
('4B0CE9C9-8934-41EA-9E77-23D7B67E4B0D', 'driver004', 'password123', N'Shufen', N'Lin', '+886945678901', 'lin.shufen@bellecroissant.com', 'GH45678901', '2027-03-22', 1, '2020-06-05', 'RDD-3456'),
('3FFCFA73-9B0F-4583-B271-28A8369B14E5', 'driver005', 'password123', N'Meiling', N'Zhang', '+886956789012', 'zhang.meiling@bellecroissant.com', 'IJ56789012', '2029-11-10', 1, '2022-09-18', 'REE-7890')
GO

-- =============================================
-- Comments / Documentation
-- =============================================

-- Driver.Status: 0=Inactive, 1=Active, 2=On Leave
-- Vehicle.Status: 0=Out of Service, 1=Active, 2=Under Maintenance
-- Vehicle.Capacity: Load capacity in kilograms
-- Vehicle.Mileage: Total mileage in kilometers