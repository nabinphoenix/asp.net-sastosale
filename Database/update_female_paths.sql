-- Migration script to update female product image paths
UPDATE Products 
SET ImageUrl = REPLACE(ImageUrl, '/Assets/images/', '/Assets/images/female/')
WHERE CategoryId = 2 
AND ImageUrl LIKE '/Assets/images/%' 
AND ImageUrl NOT LIKE '/Assets/images/female/%';

-- Update banner path in Home.aspx (already handled in code, but if there were DB entries for banners)
-- UPDATE Settings SET BannerUrl = REPLACE(BannerUrl, '/Assets/images/', '/Assets/images/banners/') ...
