UPDATE `email_templates`
SET 
    `short_codes` = '[\"[[full_name]]\",\"[[email]]\",\"[[order_number]]\",\"[[delivery_date]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[delivery_items]]\",\"[[order_link]]\"]',
    `updated_at` = '2025-03-20 05:24:17'
WHERE `id` = 52;

UPDATE `email_templates`
SET 
    `short_codes` = '[\"[[seller_name]]\",\"[[order_number]]\",\"[[full_name]]\",\"[[email]]\",\"[[update_items_link]]\",\"[[site_title]]\",\"[[site_url]]\"]',
    `updated_at` = '2025-03-20 08:33:47'
WHERE `id` = 54;

UPDATE `email_templates`
SET 
    `short_codes` = '[\"[[full_name]]\",\"[[email]]\",\"[[order_number]]\",\"[[delivery_date]]\",\"[[site_title]]\",\"[[site_url]]\",\"[[delivery_items]]\",\"[[invoice_link]]\"]',
    `updated_at` = '2025-03-20 08:36:54'
WHERE `id` = 55;

UPDATE `email_templates`
SET 
    `short_codes` = '[\"[[seller_name]]\",\"[[buyer_name]]\",\"[[rating]]\",\"[[listing_title]]\",\"[[review]]\",\"[[order_number]]\",\"[[listing_url]]\",\"[[site_title]]\"]',
    `message_body` = 'Good news! [[buyer_name]] left a [[rating]]-star review on your listing \"[[listing_title]]\". Review message: \"[[review]]\"<br>Order: #[[order_number]]<br>Listing: [[listing_title]]',
    `updated_at` = '2025-08-26 10:18:34'
WHERE `id` = 58;

UPDATE `gateways` SET `credentials` = '{\"payment_key\":\"\",\"payout_key\":\"\",\"merchant_id\":\"\",\"to_currency\" : \"\",\"network\" : \"\"}' WHERE `gateways`.`gateway_code` = 'cryptomus';
