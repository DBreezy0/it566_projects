USE expense_tracker;

CREATE TABLE IF NOT EXISTS `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(25) NOT NULL
);

ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

CREATE TABLE IF NOT EXISTS `expenses` (
  `id` int(11) NOT NULL,
  `expense_date` varchar(25) NOT NULL,
  `category_id` int(11) NOT NULL,
  `description` varchar(100) NOT NULL,
  `amount` varchar(25) NOT NULL
);

ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_ibfk_1`
  FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
  ON UPDATE CASCADE;