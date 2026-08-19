設問１
SELECT *
FROM `users`

設問２
SELECT *
FROM `users`
WHERE YEAR(`created_at`) = 2024;

設問３
SELECT *
FROM `users`
WHERE `age` < 30 
AND `gender` = 'female';

設問４
SELECT `product_name`,`price`
FROM `products`

設問５
SELECT `users`.`name`,`orders`.`order_date`
FROM `users` 
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`;

設問６
SELECT `product_name`,`quantity`,`price`,`price`*`quantity` AS `金額`
FROM `products` 
JOIN `order_items`
ON `order_items`.`product_id` = `products`.`id`;

設問７
SELECT `users`.`name`, COUNT(`orders`.`id`)
FROM `users`
LEFT JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
GROUP BY `users`.`name`;

設問８
SELECT `users`.`name`,SUM(`products`.`price`*`order_items`.`quantity`) AS `total_amount`
FROM `users` 
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
JOIN `order_items`
ON `order_items`.`order_id` = `orders`.`id`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`
GROUP BY `users`.`name`;

設問９
SELECT `users`.`name`,SUM(`products`.`price`*`order_items`.`quantity`) AS `total_amount`
FROM `users` 
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
JOIN `order_items`
ON `order_items`.`order_id` = `orders`.`id`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`
GROUP BY `users`.`name`
ORDER BY `total_amount` DESC LIMIT 1;

設問１０
SELECT `products`.`product_name`,SUM(`order_items`.`quantity`)
FROM `order_items`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`
GROUP BY `products`.`product_name`;

設問１１
SELECT `users`.`name`
FROM `users`
LEFT JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
WHERE `orders`.`id` IS NULL;

設問１２
SELECT `order_id`
FROM `order_items`
GROUP BY `order_id`
HAVING COUNT( DISTINCT `product_id`) >= 2;

設問１３
SELECT DISTINCT `users`.`name`
FROM `users`
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
JOIN `order_items`
ON `orders`.`id` = `order_items`.`order_id`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`
WHERE `products`.`product_name` = 'テレビ';

設問１４
SELECT `orders`.`order_date`,`users`.`name`,`products`.`product_name`,`order_items`.`quantity`,`products`.`price`*`order_items`.`quantity` AS `total_amount`
FROM `users`
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
JOIN `order_items`
ON `orders`.`id` = `order_items`.`order_id`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`

設問１５
SELECT `products`.`product_name`,SUM(`order_items`.`quantity`)
FROM `products`
JOIN `order_items`
ON `products`.`id` = `order_items`.`product_id`
GROUP BY `products`.`product_name`
ORDER BY SUM(`order_items`.`quantity`) DESC
LIMIT 1;

設問１６
SELECT YEAR(`order_date`), MONTH(`order_date`),COUNT(`id`)
FROM `orders`
GROUP BY YEAR(`order_date`), MONTH(`order_date`);

設問１７
SELECT `products`.`product_name`
FROM `products`
LEFT JOIN `order_items`
ON `products`.`id` = `order_items`.`product_id`
WHERE `order_items`.`product_id` IS NULL;

設問１８
CREATE INDEX `idx_name`
ON `order_items` (`product_id`);

設問１９
SELECT `users`.`name`, AVG(`order_total`)
FROM `users`
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
JOIN
(SELECT `order_items`.`order_id`,SUM(`products`.`price`*`order_items`.`quantity`) AS `order_total`
FROM `order_items`
JOIN `products`
ON `products`.`id` = `order_items`.`product_id`
GROUP BY `order_items`.`order_id`) AS `order_total`
ON `orders`.`id` = `order_total`.`order_id`
GROUP BY `users`.`name`;

設問２０
SELECT `users`.`name`,MAX(`orders`.`order_date`)
FROM `users`
JOIN `orders`
ON `users`.`id` = `orders`.`user_id`
GROUP BY `users`.`name`;

設問２１
INSERT INTO `users` (`id`,`name`,`age`,`gender`,`created_at`)
VALUES (6,'中村愛','25','female','2025-06-01');


設問２２
INSERT INTO `products` (`id`,`product_name`,`price`)
VALUES (6,'エアコン','60000');

設問２３
INSERT INTO `orders` (`id`,`user_id`,`order_date`)
VALUES (10,1,'2025-06-10');

設問２４
INSERT INTO `order_items` (`id`,`order_id`,`product_id`,`quantity`)
VALUES (10,10,6,1);

設問２５
UPDATE `users`
SET `age` = 24
WHERE `id` = 4;

設問２６
UPDATE `products`
SET `price` = `price` * 1.1;

設問２７
UPDATE `orders`
SET `order_date` = '2024-05-01'
WHERE `order_date` < '2024-05-01';

設問２８
DELETE FROM `users`
WHERE `name` = '高橋健一';

設問２９
DELETE FROM `order_items`
WHERE `order_items`.`order_id` = 5;

設問３０
DELETE FROM `products`
WHERE `id` NOT IN (
    SELECT `product_id` 
    FROM `order_items`
);