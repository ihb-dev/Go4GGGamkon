ALTER TABLE `listings` ADD `custom_fields` JSON NULL AFTER `avg_rating`;
ALTER TABLE `orders` ADD `custom_fields` JSON NULL AFTER `discount_amount`;
