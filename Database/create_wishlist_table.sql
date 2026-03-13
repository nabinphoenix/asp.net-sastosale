-- Create Wishlist Table for SastoSale Nepal
-- This table stores user wishlist items

-- Check if table exists, create if not
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Wishlist]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Wishlist] (
        [WishlistId] INT PRIMARY KEY IDENTITY(1,1),
        [UserId] INT NOT NULL,
        [ProductId] INT NOT NULL,
        [AddedDate] DATETIME DEFAULT GETDATE(),
        
        -- Foreign Keys
        CONSTRAINT [FK_Wishlist_Users] FOREIGN KEY ([UserId]) 
            REFERENCES [dbo].[Users]([UserId]) ON DELETE CASCADE,
        CONSTRAINT [FK_Wishlist_Products] FOREIGN KEY ([ProductId]) 
            REFERENCES [dbo].[Products]([ProductId]) ON DELETE CASCADE,
        
        -- Unique constraint to prevent duplicate entries
        CONSTRAINT [UQ_Wishlist_UserProduct] UNIQUE ([UserId], [ProductId])
    );
    
    PRINT 'Wishlist table created successfully!';
END
ELSE
BEGIN
    PRINT 'Wishlist table already exists.';
END
GO

-- Optional: Add some indexes for better performance
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Wishlist_UserId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_Wishlist_UserId] ON [dbo].[Wishlist]([UserId]);
    PRINT 'Index IX_Wishlist_UserId created.';
END
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Wishlist_ProductId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_Wishlist_ProductId] ON [dbo].[Wishlist]([ProductId]);
    PRINT 'Index IX_Wishlist_ProductId created.';
END
GO

-- Verify the table was created
SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Wishlist'
ORDER BY ORDINAL_POSITION;
GO

PRINT 'Wishlist table setup complete!';
