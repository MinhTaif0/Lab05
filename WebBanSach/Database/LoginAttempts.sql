-- Create table for tracking login attempts
USE BookStoreDB;
GO

-- Drop table if exists
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[LoginAttempts]') AND type in (N'U'))
DROP TABLE [dbo].[LoginAttempts]
GO

-- Create LoginAttempts table
CREATE TABLE [dbo].[LoginAttempts](
	[AttemptID] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[AttemptTime] [datetime] DEFAULT GETDATE() NOT NULL,
	[IPAddress] [nvarchar](45) NULL,
	[Success] [bit] NOT NULL,
	[FailureReason] [nvarchar](200) NULL,
 CONSTRAINT [PK_LoginAttempts] PRIMARY KEY CLUSTERED ([AttemptID] ASC)
)
GO

-- Add column to KhachHang for tracking failed attempts
ALTER TABLE [dbo].[KhachHang] ADD [FailedLoginAttempts] [int] DEFAULT 0 NOT NULL;
GO

ALTER TABLE [dbo].[KhachHang] ADD [LastFailedLogin] [datetime] NULL;
GO

ALTER TABLE [dbo].[KhachHang] ADD [AccountLocked] [bit] DEFAULT 0 NOT NULL;
GO

-- Create index for performance
CREATE INDEX [IX_LoginAttempts_Username] ON [dbo].[LoginAttempts] ([Username]);
GO

CREATE INDEX [IX_LoginAttempts_AttemptTime] ON [dbo].[LoginAttempts] ([AttemptTime]);
GO

PRINT 'LoginAttempts table and tracking columns created successfully'
