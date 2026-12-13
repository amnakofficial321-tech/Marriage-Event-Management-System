USE [master]
GO
/****** Object:  Database [MarriageEventManagement]    Script Date: 12/05/2026 23:51:11 ******/
CREATE DATABASE [MarriageEventManagement] ON  PRIMARY 
( NAME = N'MarriageEventManagement', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL10_50.MSSQLSERVER\MSSQL\DATA\MarriageEventManagement.mdf' , SIZE = 2304KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'MarriageEventManagement_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL10_50.MSSQLSERVER\MSSQL\DATA\MarriageEventManagement_log.LDF' , SIZE = 504KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
GO
ALTER DATABASE [MarriageEventManagement] SET COMPATIBILITY_LEVEL = 100
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [MarriageEventManagement].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [MarriageEventManagement] SET ANSI_NULL_DEFAULT OFF
GO
ALTER DATABASE [MarriageEventManagement] SET ANSI_NULLS OFF
GO
ALTER DATABASE [MarriageEventManagement] SET ANSI_PADDING OFF
GO
ALTER DATABASE [MarriageEventManagement] SET ANSI_WARNINGS OFF
GO
ALTER DATABASE [MarriageEventManagement] SET ARITHABORT OFF
GO
ALTER DATABASE [MarriageEventManagement] SET AUTO_CLOSE OFF
GO
ALTER DATABASE [MarriageEventManagement] SET AUTO_CREATE_STATISTICS ON
GO
ALTER DATABASE [MarriageEventManagement] SET AUTO_SHRINK OFF
GO
ALTER DATABASE [MarriageEventManagement] SET AUTO_UPDATE_STATISTICS ON
GO
ALTER DATABASE [MarriageEventManagement] SET CURSOR_CLOSE_ON_COMMIT OFF
GO
ALTER DATABASE [MarriageEventManagement] SET CURSOR_DEFAULT  GLOBAL
GO
ALTER DATABASE [MarriageEventManagement] SET CONCAT_NULL_YIELDS_NULL OFF
GO
ALTER DATABASE [MarriageEventManagement] SET NUMERIC_ROUNDABORT OFF
GO
ALTER DATABASE [MarriageEventManagement] SET QUOTED_IDENTIFIER OFF
GO
ALTER DATABASE [MarriageEventManagement] SET RECURSIVE_TRIGGERS OFF
GO
ALTER DATABASE [MarriageEventManagement] SET  ENABLE_BROKER
GO
ALTER DATABASE [MarriageEventManagement] SET AUTO_UPDATE_STATISTICS_ASYNC OFF
GO
ALTER DATABASE [MarriageEventManagement] SET DATE_CORRELATION_OPTIMIZATION OFF
GO
ALTER DATABASE [MarriageEventManagement] SET TRUSTWORTHY OFF
GO
ALTER DATABASE [MarriageEventManagement] SET ALLOW_SNAPSHOT_ISOLATION OFF
GO
ALTER DATABASE [MarriageEventManagement] SET PARAMETERIZATION SIMPLE
GO
ALTER DATABASE [MarriageEventManagement] SET READ_COMMITTED_SNAPSHOT OFF
GO
ALTER DATABASE [MarriageEventManagement] SET HONOR_BROKER_PRIORITY OFF
GO
ALTER DATABASE [MarriageEventManagement] SET  READ_WRITE
GO
ALTER DATABASE [MarriageEventManagement] SET RECOVERY FULL
GO
ALTER DATABASE [MarriageEventManagement] SET  MULTI_USER
GO
ALTER DATABASE [MarriageEventManagement] SET PAGE_VERIFY CHECKSUM
GO
ALTER DATABASE [MarriageEventManagement] SET DB_CHAINING OFF
GO
EXEC sys.sp_db_vardecimal_storage_format N'MarriageEventManagement', N'ON'
GO
USE [MarriageEventManagement]
GO
/****** Object:  UserDefinedFunction [dbo].[calculatetax]    Script Date: 12/05/2026 23:51:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[calculatetax] (@amount FLOAT, @rate FLOAT)
RETURNS FLOAT
AS
BEGIN
    IF @amount IS NULL OR @amount < 0 OR @rate IS NULL OR @rate < 0
        RETURN NULL;
    RETURN @amount * @rate / 100;
END
GO
/****** Object:  Table [dbo].[Vendor]    Script Date: 12/05/2026 23:51:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Vendor](
	[vendor_id] [int] NOT NULL,
	[name] [varchar](50) NULL,
	[type] [varchar](50) NULL,
	[contact] [varchar](20) NULL,
	[address] [varchar](100) NULL,
	[rate] [float] NULL,
PRIMARY KEY CLUSTERED 
(
	[vendor_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (1, N'Royal Catering', N'Catering', N'03331234567', N'Lahore', 130000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (2, N'Dream Decorators', N'Decoration', N'03341234567', N'Lahore', 80000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (3, N'Star Photography', N'Photography', N'03351234567', N'Islamabad', 60000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (4, N'Elegant Bridal', N'Bridal Dress', N'03361234567', N'Lahore', 90000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (5, N'Sound Masters', N'Sound System', N'03371234567', N'Rawalpindi', 45000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (6, N'Flower World', N'Flowers', N'03381234567', N'Lahore', 50000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (7, N'Royal Cars', N'Transport', N'03391234567', N'Islamabad', 70000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (8, N'Taste Catering', N'Catering', N'03401234567', N'Karachi', 110000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (9, N'Perfect Clicks', N'Photography', N'03411234567', N'Lahore', 65000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (10, N'Event Experts', N'Decoration', N'03421234567', N'Faisalabad', 75000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (11, N'Food Masters', N'Catering', N'03431234567', N'Multan', 100000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (12, N'Creative Decor', N'Decoration', N'03441234567', N'Lahore', 85000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (13, N'Moments Studio', N'Photography', N'03451234567', N'Karachi', 70000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (14, N'Bridal House', N'Bridal Dress', N'03461234567', N'Islamabad', 95000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (15, N'Music World', N'Sound System', N'03471234567', N'Lahore', 50000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (16, N'Fresh Flowers', N'Flowers', N'03481234567', N'Rawalpindi', 55000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (17, N'Luxury Transport', N'Transport', N'03491234567', N'Lahore', 80000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (18, N'Royal Food', N'Catering', N'03501234567', N'Sialkot', 115000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (19, N'Click Studio', N'Photography', N'03511234567', N'Gujranwala', 62000)
INSERT [dbo].[Vendor] ([vendor_id], [name], [type], [contact], [address], [rate]) VALUES (20, N'Perfect Events', N'Decoration', N'03521234567', N'Lahore', 90000)
/****** Object:  Table [dbo].[User]    Script Date: 12/05/2026 23:51:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[User](
	[user_id] [int] NOT NULL,
	[name] [varchar](50) NULL,
	[password] [varchar](50) NULL,
	[role] [varchar](20) NULL,
	[email] [varchar](50) NULL,
	[contact_no] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[user_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (1, N'Ali Khan', N'ali123', N'Admin', N'ali@gmail.com', N'03001234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (2, N'Sara Ahmed', N'sara123', N'Staff', N'sara@gmail.com', N'03011234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (3, N'Usman Raza', N'usman123', N'Staff', N'usman@gmail.com', N'03021234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (4, N'Ayesha Malik', N'ayesha123', N'Admin', N'ayesha@gmail.com', N'03031234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (5, N'Hamza Ali', N'hamza123', N'Staff', N'hamza@gmail.com', N'03041234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (6, N'Hina Shah', N'hina123', N'Staff', N'hina@gmail.com', N'03051234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (7, N'Bilal Ahmed', N'bilal123', N'Staff', N'bilal@gmail.com', N'03061234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (8, N'Maham Khan', N'maham123', N'Staff', N'maham@gmail.com', N'03071234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (9, N'Zain Abbas', N'zain123', N'Admin', N'zain@gmail.com', N'03081234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (10, N'Noor Fatima', N'noor123', N'Staff', N'noor@gmail.com', N'03091234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (11, N'Fahad Khan', N'fahad123', N'Staff', N'fahad@gmail.com', N'03101234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (12, N'Maira Ali', N'maira123', N'Staff', N'maira@gmail.com', N'03111234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (13, N'Ahmed Raza', N'ahmed123', N'Admin', N'ahmed@gmail.com', N'03121234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (14, N'Sana Iqbal', N'sana123', N'Staff', N'sana@gmail.com', N'03131234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (15, N'Kamran Shah', N'kamran123', N'Staff', N'kamran@gmail.com', N'03141234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (16, N'Rabia Khan', N'rabia123', N'Staff', N'rabia@gmail.com', N'03151234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (17, N'Talha Ahmed', N'talha123', N'Admin', N'talha@gmail.com', N'03161234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (18, N'Areeba Malik', N'areeba123', N'Staff', N'areeba@gmail.com', N'03171234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (19, N'Saif Ullah', N'saif123', N'Staff', N'saif@gmail.com', N'03181234567')
INSERT [dbo].[User] ([user_id], [name], [password], [role], [email], [contact_no]) VALUES (20, N'Iqra Noor', N'iqra123', N'Staff', N'iqra@gmail.com', N'03191234567')
/****** Object:  Table [dbo].[Venue]    Script Date: 12/05/2026 23:51:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Venue](
	[venue_id] [int] NOT NULL,
	[name] [varchar](50) NULL,
	[location] [varchar](100) NULL,
	[capacity] [int] NULL,
	[cost] [float] NULL,
PRIMARY KEY CLUSTERED 
(
	[venue_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (1, N'Pearl Marquee', N'Lahore', 500, 150000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (2, N'Royal Palace Hall', N'Islamabad', 700, 200000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (3, N'Dream Garden', N'Rawalpindi', 600, 180000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (4, N'Grand Event Hall', N'Lahore', 800, 220000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (5, N'Rose Garden', N'Karachi', 500, 160000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (6, N'Crystal Banquet', N'Faisalabad', 400, 120000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (7, N'Royal Banquet', N'Multan', 600, 170000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (8, N'City Marquee', N'Lahore', 700, 190000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (9, N'Green Palace', N'Sialkot', 450, 130000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (10, N'Elite Marquee', N'Gujranwala', 650, 175000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (11, N'Royal Garden', N'Lahore', 550, 155000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (12, N'Diamond Hall', N'Islamabad', 750, 210000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (13, N'Sunshine Marquee', N'Karachi', 600, 165000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (14, N'Grand Palace', N'Rawalpindi', 900, 250000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (15, N'Rose Banquet', N'Multan', 500, 145000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (16, N'Crystal Hall', N'Faisalabad', 550, 140000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (17, N'Star Marquee', N'Sialkot', 650, 180000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (18, N'City Palace', N'Gujranwala', 700, 195000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (19, N'Royal Pearl Hall', N'Lahore', 850, 230000)
INSERT [dbo].[Venue] ([venue_id], [name], [location], [capacity], [cost]) VALUES (20, N'Dream Marquee', N'Islamabad', 800, 225000)
/****** Object:  Table [dbo].[Service]    Script Date: 12/05/2026 23:51:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Service](
	[service_id] [int] NOT NULL,
	[service_type] [varchar](50) NULL,
	[name] [varchar](50) NULL,
	[cost] [float] NULL,
	[description] [varchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[service_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (1, N'Catering', N'Dinner Package', 120000, N'Complete dinner service')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (2, N'Decoration', N'Stage Decoration', 80000, N'Wedding stage decoration')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (3, N'Photography', N'Wedding Photography', 60000, N'Complete photography package')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (4, N'Music', N'DJ Service', 40000, N'DJ and sound system')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (5, N'Flowers', N'Flower Decoration', 50000, N'Fresh flower decoration')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (6, N'Transport', N'Luxury Cars', 70000, N'Luxury cars for wedding')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (7, N'Catering', N'Lunch Package', 90000, N'Complete lunch service')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (8, N'Photography', N'Video Package', 55000, N'Wedding video recording')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (9, N'Decoration', N'Hall Decoration', 75000, N'Complete hall decoration')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (10, N'Music', N'Sound System', 35000, N'Professional sound system')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (11, N'Catering', N'Buffet Package', 100000, N'Complete buffet service')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (12, N'Decoration', N'Lighting Package', 60000, N'Wedding lighting service')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (13, N'Photography', N'Photo Album', 45000, N'Premium photo album')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (14, N'Bridal', N'Bridal Makeup', 50000, N'Professional bridal makeup')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (15, N'Music', N'Live Music', 65000, N'Live music performance')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (16, N'Flowers', N'Floral Stage', 55000, N'Floral stage decoration')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (17, N'Transport', N'Luxury Bus', 80000, N'Luxury transport service')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (18, N'Catering', N'Tea Package', 30000, N'Tea and snacks package')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (19, N'Photography', N'Drone Video', 70000, N'Drone wedding photography')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (20, N'Decoration', N'Complete Decoration', 110000, N'Complete wedding decoration')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (21, N'cateoring', N'dinner', 30000, N'complete dinner')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (22, N'catering', N'dinner', 20000, N'complete dinner')
INSERT [dbo].[Service] ([service_id], [service_type], [name], [cost], [description]) VALUES (23, N'catering', N'dinner', 30000, N'complete dinner')
/****** Object:  StoredProcedure [dbo].[Update_vendor_rate]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Update_vendor_rate]
    @vendor_id INT, @new_rate FLOAT
AS
BEGIN
    DECLARE @old_rate FLOAT;
    SELECT @old_rate = rate FROM vendor WHERE vendor_id = @vendor_id;
 
    IF @new_rate = @old_rate
        PRINT ' new rate is same as the old rate.';
    ELSE
    BEGIN
        UPDATE vendor SET rate = @new_rate WHERE vendor_id = @vendor_id;
        PRINT 'Vendor rate updated successfully.';
    END
END
GO
/****** Object:  Trigger [trg_Venue_Capacity]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Venue_Capacity]
ON [dbo].[Venue]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE capacity <= 0 OR capacity IS NULL
    )
    BEGIN
        RAISERROR('Venue capacity must be greater than zero', 16, 1);
    END
END;
GO
/****** Object:  Trigger [trg_Vendor_Rate]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Vendor_Rate]
ON [dbo].[Vendor]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE rate < 0 OR rate IS NULL
    )
    BEGIN
        RAISERROR('Vendor rate cannot be negative', 16, 1);
    END
END;
GO
/****** Object:  Trigger [trg_User_Role]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_User_Role]
ON [dbo].[User]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE role NOT IN ('Admin', 'Staff')
           OR role IS NULL
    )
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'Only Admin and Staff roles are allowed';
    END
END;
GO
/****** Object:  Trigger [trg_Service_Cost]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Service_Cost]
ON [dbo].[Service]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE cost < 0 OR cost IS NULL
    )
    BEGIN
        RAISERROR('Service cost cannot be negative', 16, 1);
    END
END;
GO
/****** Object:  UserDefinedFunction [dbo].[vendorsbytype]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[vendorsbytype](@type VARCHAR(50))
RETURNS TABLE
AS
RETURN
(
    SELECT vendor_id, name, [type], contact, rate
    FROM vendor
    WHERE [type] = @type
)
GO
/****** Object:  UserDefinedFunction [dbo].[vendorsbyrate]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[vendorsbyrate] (@min_rate FLOAT)
RETURNS @result TABLE
(
    vendor_id   INT,
    vendor_name VARCHAR(50),
    rate        FLOAT,
    rate_level  VARCHAR(10)
)
AS
BEGIN
    IF @min_rate IS NULL
        SET @min_rate = 0;

    INSERT INTO @result (vendor_id, vendor_name, rate, rate_level)
    SELECT vendor_id, name, rate, '' FROM vendor WHERE rate >= @min_rate;

    UPDATE @result SET rate_level = 'High'   WHERE rate >= 100000
    UPDATE @result SET rate_level = 'Medium' WHERE rate >= 60000 AND rate < 100000
    UPDATE @result SET rate_level = 'Low'    WHERE rate < 60000

    RETURN
    END
GO
/****** Object:  Table [dbo].[Client]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Client](
	[client_id] [int] NOT NULL,
	[name] [varchar](50) NULL,
	[phone] [varchar](20) NULL,
	[address] [varchar](100) NULL,
	[detail] [varchar](200) NULL,
	[user_id] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[client_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (1, N'Ahmed and Family', N'03111234567', N'Lahore', N'Wedding of Ahmed', 1)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (2, N'Usman and Family', N'03121234567', N'Islamabad', N'Wedding of Usman', 2)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (3, N'Hamza and Family', N'03131234567', N'Rawalpindi', N'Wedding of Hamza', 3)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (4, N'Bilal and Family', N'03141234567', N'Lahore', N'Wedding of Bilal', 4)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (5, N'Ali and Family', N'03151234567', N'Karachi', N'Wedding of Ali', 5)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (6, N'Zain and Family', N'03161234567', N'Faisalabad', N'Wedding of Zain', 6)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (7, N'Hassan and Family', N'03171234567', N'Multan', N'Wedding of Hassan', 7)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (8, N'Danish and Family', N'03181234567', N'Lahore', N'Wedding of Danish', 8)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (9, N'Saad and Family', N'03191234567', N'Sialkot', N'Wedding of Saad', 9)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (10, N'Omer and Family', N'03201234567', N'Gujranwala', N'Wedding of Omer', 10)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (11, N'Fahad and Family', N'03211234567', N'Lahore', N'Wedding of Fahad', 11)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (12, N'Maira and Family', N'03221234567', N'Islamabad', N'Wedding of Maira', 12)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (13, N'Ahmed Raza Family', N'03231234567', N'Karachi', N'Wedding of Ahmed Raza', 13)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (14, N'Sana and Family', N'03241234567', N'Lahore', N'Wedding of Sana', 14)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (15, N'Kamran and Family', N'03251234567', N'Multan', N'Wedding of Kamran', 15)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (16, N'Rabia and Family', N'03261234567', N'Faisalabad', N'Wedding of Rabia', 16)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (17, N'Talha and Family', N'03271234567', N'Rawalpindi', N'Wedding of Talha', 17)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (18, N'Areeba and Family', N'03281234567', N'Sialkot', N'Wedding of Areeba', 18)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (19, N'Saif and Family', N'03291234567', N'Gujranwala', N'Wedding of Saif', 19)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (20, N'Iqra and Family', N'03301234567', N'Lahore', N'Wedding of Iqra', 20)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (21, N'Waqas and Family', N'03401234599', N'Karachi', N'Wedding of Waqas', 1)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (22, N'sara', N'02224626722', N'rawalpindi', N'wedding', 1)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (23, N'ambar', N'02467123457', N'rawalpindi', N'wedding-ambar', 1)
INSERT [dbo].[Client] ([client_id], [name], [phone], [address], [detail], [user_id]) VALUES (24, N'amaan', N'0333225753', N'islamabad', N'wedding', 1)
/****** Object:  StoredProcedure [dbo].[add_vendor]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[add_vendor]
    @vendor_id INT, @name VARCHAR(50), @contact VARCHAR(20),
    @address VARCHAR(100), @vendor_type VARCHAR(50), @rate DECIMAL(10,2)
AS
BEGIN
    IF @rate <= 0
        PRINT 'rate must be greater than 0.';
    ELSE
    BEGIN
        INSERT INTO vendor (vendor_id, name, contact, address, type, rate)
        VALUES (@vendor_id, @name, @contact, @address, @vendor_type, @rate);
        PRINT 'Vendor added successfully.';
    END
END
GO
/****** Object:  UserDefinedFunction [dbo].[getvenuecost]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE function [dbo].[getvenuecost](@venue_id INT)
RETURNS FLOAT
AS
BEGIN
    DECLARE @cost FLOAT;
    SELECT @cost = cost FROM venue WHERE venue_id = @venue_id
    RETURN @cost
END
GO
/****** Object:  UserDefinedFunction [dbo].[getclientname]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[getclientname](@client_id INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @name VARCHAR(50);
    SELECT @name = name FROM client WHERE client_id = @client_id;
    IF @name IS NULL
        SET @name = 'Client Not Found';
    RETURN @name;
END
GO
/****** Object:  Table [dbo].[Event]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Event](
	[event_id] [int] NOT NULL,
	[name] [varchar](50) NULL,
	[date] [date] NULL,
	[venue_id] [int] NULL,
	[client_id] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[event_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (1, N'Mehndi - Ahmed', CAST(0x314A0B00 AS Date), 1, 1)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (2, N'Barat - Usman', CAST(0x354A0B00 AS Date), 2, 2)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (3, N'Walima - Hamza', CAST(0x3A4A0B00 AS Date), 3, 3)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (4, N'Mehndi - Bilal', CAST(0x3F4A0B00 AS Date), 4, 4)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (5, N'Barat - Ali', CAST(0x444A0B00 AS Date), 5, 5)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (6, N'Walima - Zain', CAST(0x494A0B00 AS Date), 6, 6)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (7, N'Mehndi - Hassan', CAST(0x504A0B00 AS Date), 7, 7)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (8, N'Barat - Danish', CAST(0x544A0B00 AS Date), 8, 8)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (9, N'Walima - Saad', CAST(0x594A0B00 AS Date), 9, 9)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (10, N'Mehndi - Omer', CAST(0x5E4A0B00 AS Date), 10, 10)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (11, N'Barat - Fahad', CAST(0x634A0B00 AS Date), 11, 11)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (12, N'Walima - Maira', CAST(0x684A0B00 AS Date), 12, 12)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (13, N'Mehndi - Ahmed Raza', CAST(0x6E4A0B00 AS Date), 13, 13)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (14, N'Barat - Sana', CAST(0x724A0B00 AS Date), 14, 14)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (15, N'Walima - Kamran', CAST(0x774A0B00 AS Date), 15, 15)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (16, N'Mehndi - Rabia', CAST(0x7C4A0B00 AS Date), 16, 16)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (17, N'Barat - Talha', CAST(0x814A0B00 AS Date), 17, 17)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (18, N'Walima - Areeba', CAST(0x864A0B00 AS Date), 18, 18)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (19, N'Mehndi - Saif', CAST(0x894A0B00 AS Date), 19, 19)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (20, N'Barat - Iqra', CAST(0x8B4A0B00 AS Date), 20, 20)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (21, N'Mehndi - Waqas', CAST(0x184B0B00 AS Date), 1, 21)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (23, N'Mendi', CAST(0x604A0B00 AS Date), 2, 22)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (24, N'Mendi', CAST(0x684A0B00 AS Date), 2, 23)
INSERT [dbo].[Event] ([event_id], [name], [date], [venue_id], [client_id]) VALUES (25, N'Barat', CAST(0x6E4A0B00 AS Date), 3, 24)
/****** Object:  StoredProcedure [dbo].[updateclient]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[updateclient]
    @client_id INT, @phone VARCHAR(20), @address VARCHAR(100)
AS
BEGIN
    DECLARE @phone_count INT;
    SELECT @phone_count = COUNT(*) FROM client WHERE phone = @phone AND client_id <> @client_id;
 
    IF @phone_count > 0
        PRINT 'Error: phone number already used.';
    ELSE
    BEGIN
        UPDATE client SET phone = @phone, address = @address WHERE client_id = @client_id;
        PRINT 'Client updated successfully.';
    END
END
GO
/****** Object:  Trigger [trg_Client_Phone]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Client_Phone]
ON [dbo].[Client]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE phone IS NULL OR LTRIM(RTRIM(phone)) = ''
    )
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'Client phone number cannot be empty';
    END
END;
GO
/****** Object:  StoredProcedure [dbo].[addclient]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[addclient]
    @client_id INT, @name VARCHAR(50), @phone VARCHAR(20),
    @address VARCHAR(100), @detail VARCHAR(200), @user_id INT
AS
BEGIN
    DECLARE @id_count INT;
    SELECT @id_count = COUNT(*) FROM client WHERE client_id = @client_id;
 
    IF @id_count > 0
        PRINT 'client id already exists.';
    ELSE
    BEGIN
        INSERT INTO client VALUES (@client_id, @name, @phone, @address, @detail, @user_id);
        PRINT 'Client added successfully.';
    END
END
GO
/****** Object:  Trigger [trg_Event_Date]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Event_Date]
ON [dbo].[Event]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE [date] IS NULL
    )
    BEGIN
        RAISERROR('Event date is required', 16, 1);
    END
END;
GO
/****** Object:  Table [dbo].[Report]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Report](
	[report_id] [int] NOT NULL,
	[event_id] [int] NULL,
	[client_id] [int] NULL,
	[type] [varchar](50) NULL,
	[date] [date] NULL,
	[user_id] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[report_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (1, 1, 1, N'Event Report', CAST(0x314A0B00 AS Date), 1)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (2, 2, 2, N'Booking Report', CAST(0x354A0B00 AS Date), 2)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (3, 3, 3, N'Payment Report', CAST(0x3A4A0B00 AS Date), 3)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (4, 4, 4, N'Event Report', CAST(0x3F4A0B00 AS Date), 4)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (5, 5, 5, N'Booking Report', CAST(0x444A0B00 AS Date), 5)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (6, 6, 6, N'Payment Report', CAST(0x494A0B00 AS Date), 6)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (7, 7, 7, N'Event Report', CAST(0x504A0B00 AS Date), 7)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (8, 8, 8, N'Booking Report', CAST(0x544A0B00 AS Date), 8)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (9, 9, 9, N'Payment Report', CAST(0x594A0B00 AS Date), 9)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (10, 10, 10, N'Event Report', CAST(0x5E4A0B00 AS Date), 10)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (11, 11, 11, N'Booking Report', CAST(0x634A0B00 AS Date), 11)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (12, 12, 12, N'Payment Report', CAST(0x684A0B00 AS Date), 12)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (13, 13, 13, N'Event Report', CAST(0x6E4A0B00 AS Date), 13)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (14, 14, 14, N'Booking Report', CAST(0x724A0B00 AS Date), 14)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (15, 15, 15, N'Payment Report', CAST(0x774A0B00 AS Date), 15)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (16, 16, 16, N'Event Report', CAST(0x7C4A0B00 AS Date), 16)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (17, 17, 17, N'Booking Report', CAST(0x814A0B00 AS Date), 17)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (18, 18, 18, N'Payment Report', CAST(0x864A0B00 AS Date), 18)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (19, 19, 19, N'Event Report', CAST(0x894A0B00 AS Date), 19)
INSERT [dbo].[Report] ([report_id], [event_id], [client_id], [type], [date], [user_id]) VALUES (20, 20, 20, N'Booking Report', CAST(0x8B4A0B00 AS Date), 20)
/****** Object:  Table [dbo].[Booking]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Booking](
	[booking_id] [int] NOT NULL,
	[event_id] [int] NULL,
	[client_id] [int] NULL,
	[vendor_id] [int] NULL,
	[venue_id] [int] NULL,
	[date] [date] NULL,
	[advance_payment] [float] NULL,
	[remaining_amount] [float] NULL,
	[status] [varchar](30) NULL,
PRIMARY KEY CLUSTERED 
(
	[booking_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (1, 1, 1, 1, 1, CAST(0x134A0B00 AS Date), 50000, 70000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (2, 2, 2, 2, 2, CAST(0x174A0B00 AS Date), 40000, 40000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (3, 3, 3, 3, 3, CAST(0x1C4A0B00 AS Date), 30000, 30000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (4, 4, 4, 4, 4, CAST(0x214A0B00 AS Date), 20000, 20000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (5, 5, 5, 5, 5, CAST(0x264A0B00 AS Date), 25000, 25000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (6, 6, 6, 6, 6, CAST(0x2B4A0B00 AS Date), 35000, 35000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (7, 7, 7, 7, 7, CAST(0x314A0B00 AS Date), 30000, 60000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (8, 8, 8, 8, 8, CAST(0x354A0B00 AS Date), 30000, 25000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (9, 9, 9, 9, 9, CAST(0x3A4A0B00 AS Date), 30000, 45000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (10, 10, 10, 10, 10, CAST(0x3F4A0B00 AS Date), 20000, 55000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (11, 11, 11, 11, 11, CAST(0x444A0B00 AS Date), 40000, 60000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (12, 12, 12, 12, 12, CAST(0x494A0B00 AS Date), 50000, 50000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (13, 13, 13, 13, 13, CAST(0x504A0B00 AS Date), 30000, 70000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (14, 14, 14, 14, 14, CAST(0x544A0B00 AS Date), 45000, 50000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (15, 15, 15, 15, 15, CAST(0x594A0B00 AS Date), 35000, 60000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (16, 16, 16, 16, 16, CAST(0x5E4A0B00 AS Date), 25000, 30000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (17, 17, 17, 17, 17, CAST(0x634A0B00 AS Date), 40000, 40000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (18, 18, 18, 18, 18, CAST(0x684A0B00 AS Date), 30000, 50000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (19, 19, 19, 19, 19, CAST(0x6E4A0B00 AS Date), 35000, 35000, N'Pending')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (20, 20, 20, 20, 20, CAST(0x724A0B00 AS Date), 50000, 60000, N'Confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (21, 21, 21, 4, 1, CAST(0x474A0B00 AS Date), 50000, 100000, N'Cancelled')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (23, 23, 23, 5, 3, CAST(0x3A4A0B00 AS Date), 30000, 2000, N'confirmed')
INSERT [dbo].[Booking] ([booking_id], [event_id], [client_id], [vendor_id], [venue_id], [date], [advance_payment], [remaining_amount], [status]) VALUES (24, 6, 8, 3, 7, CAST(0xA74B0B00 AS Date), 50000, 1000, N'confirmed')
/****** Object:  StoredProcedure [dbo].[add_event]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[add_event]
    @event_id INT, @name VARCHAR(50), @date DATE, @venue_id INT, @client_id INT
AS
BEGIN
    DECLARE @venue_count INT;
    SELECT @venue_count = COUNT(*) FROM venue WHERE venue_id = @venue_id;
 
    IF @venue_count = 0
        PRINT 'venue id does not exist.';
    ELSE
    BEGIN
        INSERT INTO event (event_id, name, [date], venue_id, client_id)
        VALUES (@event_id, @name, @date, @venue_id, @client_id);
        PRINT 'Event added successfully.';
    END
END
GO
/****** Object:  StoredProcedure [dbo].[delete_client]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[delete_client]
    @client_id INT
AS
BEGIN
    DECLARE @COUNT INT;
    SELECT @COUNT = (SELECT COUNT(*) FROM event   WHERE client_id = @client_id)
                    
 
    IF @COUNT > 0
        PRINT ' client has related records.';
    ELSE
    BEGIN
        DELETE FROM client WHERE client_id = @client_id;
        PRINT 'Client deleted successfully.';
    END
END
GO
/****** Object:  UserDefinedFunction [dbo].[clientevents]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[clientevents](@client_id INT)
RETURNS @result TABLE
(
    event_id   INT,
    event_name VARCHAR(50),
    event_date DATE
)
AS
BEGIN
    INSERT INTO @result (event_id, event_name, event_date)
    SELECT event_id, name, [date] FROM event WHERE client_id = @client_id

    RETURN
END
GO
/****** Object:  Table [dbo].[EventService]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EventService](
	[event_service_id] [int] NOT NULL,
	[event_id] [int] NULL,
	[service_id] [int] NULL,
	[vendor_id] [int] NULL,
	[quantity] [int] NULL,
	[cost] [float] NULL,
PRIMARY KEY CLUSTERED 
(
	[event_service_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (1, 1, 1, 1, 300, 120000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (2, 2, 2, 2, 1, 80000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (3, 3, 3, 3, 1, 60000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (4, 4, 4, 5, 1, 40000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (5, 5, 5, 6, 1, 50000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (6, 6, 6, 7, 2, 70000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (7, 7, 7, 8, 250, 90000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (8, 8, 8, 9, 1, 55000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (9, 9, 9, 10, 1, 75000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (10, 10, 10, 5, 1, 35000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (11, 11, 11, 11, 300, 100000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (12, 12, 12, 12, 1, 60000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (13, 13, 13, 13, 1, 45000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (14, 14, 14, 14, 1, 50000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (15, 15, 15, 15, 1, 65000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (16, 16, 16, 16, 1, 55000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (17, 17, 17, 17, 2, 80000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (18, 18, 18, 18, 200, 30000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (19, 19, 19, 19, 1, 70000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (20, 20, 20, 20, 1, 110000)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (21, 10, 21, NULL, NULL, NULL)
INSERT [dbo].[EventService] ([event_service_id], [event_id], [service_id], [vendor_id], [quantity], [cost]) VALUES (22, 8, 23, NULL, NULL, NULL)
/****** Object:  UserDefinedFunction [dbo].[eventsbyvenue]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[eventsbyvenue](@venue_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT event_id, name AS event_name, [date] AS event_date, client_id
    FROM event
    WHERE venue_id = @venue_id
)
GO
/****** Object:  StoredProcedure [dbo].[update_event_date]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE  [dbo].[update_event_date]
    @event_id INT, @new_date DATE
AS
BEGIN
    IF @new_date < CAST(GETDATE() AS DATE)
        PRINT 'new date cannot be in the past.';
    ELSE
    BEGIN
        UPDATE event SET [date] = @new_date WHERE event_id = @event_id;
        PRINT 'Event date updated successfully.';
    END
END
GO
/****** Object:  Trigger [trg_EventService_Quantity]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_EventService_Quantity]
ON [dbo].[EventService]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE quantity <= 0 OR quantity IS NULL
        OR cost < 0 OR cost IS NULL
    )
    BEGIN
        RAISERROR('Quantity must be positive and cost cannot be negative', 16, 1);
    END
END;
GO
/****** Object:  StoredProcedure [dbo].[get_event_details]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[get_event_details]
    @event_id INT
AS
BEGIN
    IF @event_id <= 0
        PRINT ' event id must be greater than zero.';
    ELSE
    BEGIN
        SELECT e.event_id, e.name AS event_name, e.[date] AS event_date,
               c.name AS client_name, v.name AS venue_name, v.location, v.cost AS venue_cost
        FROM event e
        JOIN client c ON c.client_id = e.client_id
        JOIN venue v ON v.venue_id = e.venue_id
        WHERE e.event_id = @event_id;
 
        SELECT s.name AS service_name, vd.name AS vendor_name, es.quantity, es.cost
        FROM eventservice es
        JOIN service s ON s.service_id = es.service_id
        JOIN vendor vd ON vd.vendor_id = es.vendor_id
        WHERE es.event_id = @event_id;
    END
END
GO
/****** Object:  UserDefinedFunction [dbo].[bookingsbystatus]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[bookingsbystatus](@status VARCHAR(30))
RETURNS TABLE
AS
RETURN
(
    SELECT booking_id, event_id, client_id, advance_payment, remaining_amount, status FROM booking WHERE status = @status
)
GO
/****** Object:  StoredProcedure [dbo].[cancel_booking]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[cancel_booking]
    @booking_id INT
AS
BEGIN
    DECLARE @status VARCHAR(30);
    SELECT @status = status FROM booking WHERE booking_id = @booking_id;
 
    IF @status = 'Cancelled'
        PRINT ' booking is already cancelled.';
    ELSE
    BEGIN
        UPDATE booking SET status = 'Cancelled' WHERE booking_id = @booking_id;
        PRINT 'Booking cancelled successfully.';
    END
END
GO
/****** Object:  StoredProcedure [dbo].[add_event_service]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[add_event_service]
    @event_service_id INT, @event_id INT, @service_id INT,
    @vendor_id INT, @quantity INT, @cost FLOAT
AS
BEGIN
    IF @quantity <= 0
        PRINT 'quantity must be greater than zero.';
    ELSE
    BEGIN
        INSERT INTO eventservice
        VALUES (@event_service_id, @event_id, @service_id, @vendor_id, @quantity, @cost);
        PRINT 'Service added to event successfully.';
    END
END
GO
/****** Object:  StoredProcedure [dbo].[add_booking]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[add_booking]
    @booking_id INT, @event_id INT, @client_id INT, @vendor_id INT,
    @advance_payment FLOAT, @remaining_amount FLOAT
AS
BEGIN
    DECLARE @venue_id INT, @status VARCHAR(30);
    SELECT @venue_id = venue_id FROM event WHERE event_id = @event_id;
 
    IF @advance_payment IS NULL
        PRINT 'advance payment cannot be empty.';
    ELSE
    BEGIN
        IF @advance_payment > 0
            SET @status = 'Confirmed';
        ELSE
            SET @status = 'Pending';
 
        INSERT INTO booking (booking_id, event_id, client_id, vendor_id, venue_id,
                             [date], advance_payment, remaining_amount, status)
        VALUES (@booking_id, @event_id, @client_id, @vendor_id, @venue_id,
                GETDATE(), @advance_payment, @remaining_amount, @status);
        PRINT 'Booking added with status ' + @status + '.';
    END
END
GO
/****** Object:  UserDefinedFunction [dbo].[pendingbookings]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[pendingbookings] ()
RETURNS @result TABLE
(
    booking_id       INT,
    client_name      VARCHAR(50),
    event_name       VARCHAR(50),
    remaining_amount FLOAT
)
AS
BEGIN
    INSERT INTO @result (booking_id, client_name, event_name, remaining_amount)
    SELECT b.booking_id, c.name, e.name, b.remaining_amount FROM booking b JOIN client c ON c.client_id = b.client_id JOIN event  e ON e.event_id  = b.event_id WHERE b.status = 'Pending'

    RETURN
END
GO
/****** Object:  Table [dbo].[Payment]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Payment](
	[payment_id] [int] NOT NULL,
	[booking_id] [int] NULL,
	[client_id] [int] NULL,
	[vendor_id] [int] NULL,
	[amount] [float] NULL,
	[payment_date] [date] NULL,
	[payment_type] [varchar](30) NULL,
	[status] [varchar](30) NULL,
PRIMARY KEY CLUSTERED 
(
	[payment_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (1, 1, 1, 1, 50000, CAST(0x134A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (2, 2, 2, 2, 40000, CAST(0x174A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (3, 3, 3, 3, 30000, CAST(0x1C4A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (4, 4, 4, 4, 20000, CAST(0x214A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (5, 5, 5, 5, 25000, CAST(0x264A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (6, 6, 6, 6, 35000, CAST(0x2B4A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (7, 7, 7, 7, 30000, CAST(0x314A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (8, 8, 8, 8, 30000, CAST(0x354A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (9, 9, 9, 9, 30000, CAST(0x3A4A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (10, 10, 10, 10, 20000, CAST(0x3F4A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (11, 11, 11, 11, 40000, CAST(0x444A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (12, 12, 12, 12, 50000, CAST(0x494A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (13, 13, 13, 13, 30000, CAST(0x504A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (14, 14, 14, 14, 45000, CAST(0x544A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (15, 15, 15, 15, 35000, CAST(0x594A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (16, 16, 16, 16, 25000, CAST(0x5E4A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (17, 17, 17, 17, 40000, CAST(0x634A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (18, 18, 18, 18, 30000, CAST(0x684A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (19, 19, 19, 19, 35000, CAST(0x6E4A0B00 AS Date), N'Cash', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (20, 20, 20, 20, 50000, CAST(0x724A0B00 AS Date), N'Bank', N'Paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (21, 10, 10, 10, 2000, CAST(0x3A4A0B00 AS Date), N'bank', N'paid')
INSERT [dbo].[Payment] ([payment_id], [booking_id], [client_id], [vendor_id], [amount], [payment_date], [payment_type], [status]) VALUES (22, 7, 5, 3, 40000, CAST(0x3A4A0B00 AS Date), N'BANK', N'PAID')
/****** Object:  Trigger [trg_Booking_Amount]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Booking_Amount]
ON [dbo].[Booking]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE advance_payment < 0
        OR remaining_amount < 0
        OR advance_payment IS NULL
        OR remaining_amount IS NULL
    )
    BEGIN
        RAISERROR('Booking amounts cannot be negative', 16, 1);
    END
END;
GO
/****** Object:  Trigger [trg_Report_Type]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Report_Type]
ON [dbo].[Report]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE type NOT IN
        ('Event Report', 'Booking Report', 'Payment Report')
        OR type IS NULL
    )
    BEGIN
        RAISERROR('Invalid report type', 16, 1);
    END
END;
GO
/****** Object:  Trigger [trg_Payment_Amount]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Payment_Amount]
ON [dbo].[Payment]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM inserted
        WHERE amount <= 0 OR amount IS NULL
    )
    BEGIN
        RAISERROR('Payment amount must be greater than zero', 16, 1);
    END
END;
GO
/****** Object:  UserDefinedFunction [dbo].[totalpaidbybooking]    Script Date: 12/05/2026 23:51:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[totalpaidbybooking](@booking_id INT)
RETURNS FLOAT
AS
BEGIN
    DECLARE @total FLOAT;
    SELECT @total = SUM(amount)
    FROM payment
    WHERE booking_id = @booking_id AND status = 'Paid';
    IF @total IS NULL
        SET @total = 0;
    RETURN @total;
END
GO
/****** Object:  ForeignKey [FK_Client_User]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Client]  WITH CHECK ADD  CONSTRAINT [FK_Client_User] FOREIGN KEY([user_id])
REFERENCES [dbo].[User] ([user_id])
GO
ALTER TABLE [dbo].[Client] CHECK CONSTRAINT [FK_Client_User]
GO
/****** Object:  ForeignKey [FK_Event_Client]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Event]  WITH CHECK ADD  CONSTRAINT [FK_Event_Client] FOREIGN KEY([client_id])
REFERENCES [dbo].[Client] ([client_id])
GO
ALTER TABLE [dbo].[Event] CHECK CONSTRAINT [FK_Event_Client]
GO
/****** Object:  ForeignKey [FK_Event_Venue]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Event]  WITH CHECK ADD  CONSTRAINT [FK_Event_Venue] FOREIGN KEY([venue_id])
REFERENCES [dbo].[Venue] ([venue_id])
GO
ALTER TABLE [dbo].[Event] CHECK CONSTRAINT [FK_Event_Venue]
GO
/****** Object:  ForeignKey [FK_Report_Client]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Report]  WITH CHECK ADD  CONSTRAINT [FK_Report_Client] FOREIGN KEY([client_id])
REFERENCES [dbo].[Client] ([client_id])
GO
ALTER TABLE [dbo].[Report] CHECK CONSTRAINT [FK_Report_Client]
GO
/****** Object:  ForeignKey [FK_Report_Event]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Report]  WITH CHECK ADD  CONSTRAINT [FK_Report_Event] FOREIGN KEY([event_id])
REFERENCES [dbo].[Event] ([event_id])
GO
ALTER TABLE [dbo].[Report] CHECK CONSTRAINT [FK_Report_Event]
GO
/****** Object:  ForeignKey [FK_Report_User]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Report]  WITH CHECK ADD  CONSTRAINT [FK_Report_User] FOREIGN KEY([user_id])
REFERENCES [dbo].[User] ([user_id])
GO
ALTER TABLE [dbo].[Report] CHECK CONSTRAINT [FK_Report_User]
GO
/****** Object:  ForeignKey [FK_Booking_Client]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Booking]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Client] FOREIGN KEY([client_id])
REFERENCES [dbo].[Client] ([client_id])
GO
ALTER TABLE [dbo].[Booking] CHECK CONSTRAINT [FK_Booking_Client]
GO
/****** Object:  ForeignKey [FK_Booking_Event]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Booking]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Event] FOREIGN KEY([event_id])
REFERENCES [dbo].[Event] ([event_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Booking] CHECK CONSTRAINT [FK_Booking_Event]
GO
/****** Object:  ForeignKey [FK_Booking_Vendor]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Booking]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Vendor] FOREIGN KEY([vendor_id])
REFERENCES [dbo].[Vendor] ([vendor_id])
GO
ALTER TABLE [dbo].[Booking] CHECK CONSTRAINT [FK_Booking_Vendor]
GO
/****** Object:  ForeignKey [FK_Booking_Venue]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Booking]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Venue] FOREIGN KEY([venue_id])
REFERENCES [dbo].[Venue] ([venue_id])
GO
ALTER TABLE [dbo].[Booking] CHECK CONSTRAINT [FK_Booking_Venue]
GO
/****** Object:  ForeignKey [FK_EventService_Event]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[EventService]  WITH CHECK ADD  CONSTRAINT [FK_EventService_Event] FOREIGN KEY([event_id])
REFERENCES [dbo].[Event] ([event_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[EventService] CHECK CONSTRAINT [FK_EventService_Event]
GO
/****** Object:  ForeignKey [FK_EventService_Service]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[EventService]  WITH CHECK ADD  CONSTRAINT [FK_EventService_Service] FOREIGN KEY([service_id])
REFERENCES [dbo].[Service] ([service_id])
GO
ALTER TABLE [dbo].[EventService] CHECK CONSTRAINT [FK_EventService_Service]
GO
/****** Object:  ForeignKey [FK_EventService_Vendor]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[EventService]  WITH CHECK ADD  CONSTRAINT [FK_EventService_Vendor] FOREIGN KEY([vendor_id])
REFERENCES [dbo].[Vendor] ([vendor_id])
GO
ALTER TABLE [dbo].[EventService] CHECK CONSTRAINT [FK_EventService_Vendor]
GO
/****** Object:  ForeignKey [FK_Payment_Booking]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Booking] FOREIGN KEY([booking_id])
REFERENCES [dbo].[Booking] ([booking_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Booking]
GO
/****** Object:  ForeignKey [FK_Payment_Client]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Client] FOREIGN KEY([client_id])
REFERENCES [dbo].[Client] ([client_id])
GO
ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Client]
GO
/****** Object:  ForeignKey [FK_Payment_Vendor]    Script Date: 12/05/2026 23:51:13 ******/
ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Vendor] FOREIGN KEY([vendor_id])
REFERENCES [dbo].[Vendor] ([vendor_id])
GO
ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Vendor]
GO
