-- Live product and portfolio link corrections

UPDATE `products`
SET `live_url` = 'https://erp.inwora.com'
WHERE `slug` = 'unified-business-erp';

UPDATE `products`
SET `live_url` = 'https://factoryos.inwora.com'
WHERE `slug` = 'factory-management';

UPDATE `projects`
SET `live_url` = 'https://construction.inwora.com'
WHERE `slug` = 'construction-crm';

UPDATE `projects`
SET `live_url` = 'https://factoryos.inwora.com'
WHERE `slug` = 'factory-automation';

UPDATE `projects`
SET `is_published` = 0
WHERE `slug` IN ('balaji-jewellers', 'sri-abnaya');

INSERT INTO `projects`
  (`slug`, `title`, `category`, `short_desc`, `full_desc`, `icon`, `banner`,
   `video_type`, `video_url`, `video_file`, `pdf_url`, `live_url`, `sort_order`,
   `is_published`, `show_web_view`, `show_mobile_view`)
VALUES
  ('jewellery-ecommerce',
   'Jewellery E-Commerce',
   'E-commerce & Retail',
   'Jewellery e-commerce website for browsing collections, viewing product details and placing customer enquiries through a mobile-friendly storefront.',
   'The Jewellery E-Commerce platform is a modern online storefront built for jewellery businesses to showcase products and convert visitors into enquiries. It presents collections and detailed product information in a polished, responsive shopping experience for desktop and mobile customers.',
   'Gem',
   '/assets/projects/balaji-jewellers.svg',
   NULL, NULL, NULL, NULL,
   'https://jewellery.inwora.com',
   2, 1, 1, 0)
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `category` = VALUES(`category`),
  `short_desc` = VALUES(`short_desc`),
  `full_desc` = VALUES(`full_desc`),
  `icon` = VALUES(`icon`),
  `banner` = VALUES(`banner`),
  `live_url` = VALUES(`live_url`),
  `sort_order` = VALUES(`sort_order`),
  `is_published` = VALUES(`is_published`),
  `show_web_view` = VALUES(`show_web_view`),
  `show_mobile_view` = VALUES(`show_mobile_view`);

DELETE FROM `project_banners`
WHERE `project_id` = (SELECT `id` FROM `projects` WHERE `slug` = 'jewellery-ecommerce');

INSERT INTO `project_banners` (`project_id`, `image`, `sort_order`)
SELECT `id`, '/assets/projects/balaji-jewellers.svg', 0
FROM `projects` WHERE `slug` = 'jewellery-ecommerce';

INSERT INTO `project_banners` (`project_id`, `image`, `sort_order`)
SELECT `id`, '/assets/projects/balaji-jewellers-slide2.jpg', 1
FROM `projects` WHERE `slug` = 'jewellery-ecommerce';

INSERT INTO `project_banners` (`project_id`, `image`, `sort_order`)
SELECT `id`, '/assets/projects/balaji-jewellers-slide3.svg', 2
FROM `projects` WHERE `slug` = 'jewellery-ecommerce';

DELETE FROM `project_tags`
WHERE `project_id` = (SELECT `id` FROM `projects` WHERE `slug` = 'jewellery-ecommerce');

INSERT INTO `project_tags` (`project_id`, `tag`, `sort_order`)
SELECT `id`, 'Jewellery', 0 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_tags` (`project_id`, `tag`, `sort_order`)
SELECT `id`, 'E-commerce', 1 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_tags` (`project_id`, `tag`, `sort_order`)
SELECT `id`, 'Product Catalogue', 2 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_tags` (`project_id`, `tag`, `sort_order`)
SELECT `id`, 'Online Store', 3 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';

DELETE FROM `project_features`
WHERE `project_id` = (SELECT `id` FROM `projects` WHERE `slug` = 'jewellery-ecommerce');

INSERT INTO `project_features` (`project_id`, `feature`, `sort_order`)
SELECT `id`, 'High-resolution jewellery product catalogue', 0 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_features` (`project_id`, `feature`, `sort_order`)
SELECT `id`, 'Detailed product collections and specifications', 1 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_features` (`project_id`, `feature`, `sort_order`)
SELECT `id`, 'Mobile-friendly browsing and customer enquiry flows', 2 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
INSERT INTO `project_features` (`project_id`, `feature`, `sort_order`)
SELECT `id`, 'Responsive storefront for desktop, tablet and mobile', 3 FROM `projects` WHERE `slug` = 'jewellery-ecommerce';
