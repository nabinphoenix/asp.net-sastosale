-- Add Men's Fashion Category if not exists
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = 'Men''s Fashion')
    INSERT INTO Categories (CategoryName) VALUES ('Men''s Fashion');

DECLARE @CategoryId INT;
SELECT @CategoryId = CategoryId FROM Categories WHERE CategoryName = 'Men''s Fashion';

-- Pants
INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Federal Slim Straight Leg Jeans - Ice', 'Premium ice-washed denim with a modern slim straight fit.', 4500, 50, '/Assets/images/male/pants/Federal Slim Straight Leg Jeans Ice.jpg', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Federal Slim Straight Leg Jeans', 'Classic dark-washed slim straight leg jeans for everyday wear.', 4200, 45, '/Assets/images/male/pants/Federal Slim Straight Leg Jeans.jpg', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Slim Fit Straight Leg Jeans', 'Tailored slim fit denim that combines style and comfort.', 3800, 60, '/Assets/images/male/pants/Slim Fit Straight Leg Jeans.jpg', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Straight Leg Jeans - White', 'Crisp white straight leg jeans for a clean, sophisticated look.', 3900, 30, '/Assets/images/male/pants/Straight Leg Jeans White.jpg', 1, GETDATE());

-- Shoes
INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Exclusive Motive Leather Shoes', 'Handcrafted premium leather shoes for formal occasions.', 8500, 20, '/Assets/images/male/Shoes/Exclusive Motive Leather Shoes.jpg', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Men''s Patterned Oxford', 'Sophisticated patterned oxford shoes with detailed stitching.', 7200, 25, '/Assets/images/male/Shoes/Men''s Patterned Oxford.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Premium Motive Leather Shoes', 'Elegant leather shoes featuring a timeless motive design.', 7800, 22, '/Assets/images/male/Shoes/Premium Motive Leather Shoes.jpg', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Premium Semi Leather Shoes', 'Versatile semi-leather shoes blending durability and style.', 5500, 35, '/Assets/images/male/Shoes/Premium Semi Leather Shoesjpg.jpg', 1, GETDATE());

-- Suits
INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Slim Fit Business Suit', 'Sophisticated slim fit suit perfect for professional settings.', 18500, 15, '/Assets/images/male/suit/1_4b7b1d1a-5153-4fae-857e-74ca6aa253c1_300x300.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Modern Blue Executive Suit', 'Contemporary navy blue suit with a tailored finish.', 17200, 12, '/Assets/images/male/suit/1_597c4121-e7bc-4109-bd78-85ee920a192f_600x600.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Burgundy Glen Plaid - Grey', 'Striking burgundy and grey plaid suit for the bold gentleman.', 18500, 10, '/Assets/images/male/suit/Burgundy Regular Fit Glen Plaid Grey.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Burgundy Glen Plaid - Black', 'Elegant black plaid suit with subtle burgundy highlights.', 17500, 8, '/Assets/images/male/suit/Burgundy Regular Fit Glen Plaid_Black.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Modern Gentleman Suit', 'A timeless classic suit designed for the modern executive.', 15500, 18, '/Assets/images/male/suit/Modern Gentleman.png', 1, GETDATE());

-- Male Root Items
INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Classic Fit Summer Jacket & Jogger', 'Breathable summer jacket paired with comfortable joggers.', 6500, 40, '/Assets/images/male/Classic Fit Summer Jacket and Jgger.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Men''s Track Suit - Black', 'Sleek black track suit for athletic performance and leisure.', 4200, 55, '/Assets/images/male/Men''s Track Suit Black.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Men''s Track Suit - Blue', 'Cool blue track suit designed for comfort and style.', 4200, 50, '/Assets/images/male/Men''s Track Suit Blue.png', 1, GETDATE());

INSERT INTO Products (CategoryId, Name, Description, Price, StockQuantity, ImageUrl, IsActive, CreatedAt)
VALUES (@CategoryId, 'Nirvana Half Tshirt & Track Set', 'Casual Nirvana branded tshirt and track pants set.', 3500, 45, '/Assets/images/male/Nirvana Half Tshirt and Track Set.png', 1, GETDATE());
