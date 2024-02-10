CREATE TABLE `friendships` (
	`id` INT(11) NOT NULL AUTO_INCREMENT,
	`creator` VARCHAR(11) NOT NULL COLLATE 'utf8mb4_general_ci',
	`target` VARCHAR(11) NOT NULL COLLATE 'utf8mb4_general_ci',
	`nick` TEXT NOT NULL COLLATE 'utf8_general_ci',
	PRIMARY KEY (`id`) USING BTREE,
	INDEX `fk_creator_citizenid` (`creator`) USING BTREE,
	INDEX `fk_target_citizenid` (`target`) USING BTREE,
	CONSTRAINT `fk_creator_citizenid` FOREIGN KEY (`creator`) REFERENCES `players` (`citizenid`) ON UPDATE CASCADE ON DELETE CASCADE,
	CONSTRAINT `fk_target_citizenid` FOREIGN KEY (`target`) REFERENCES `players` (`citizenid`) ON UPDATE CASCADE ON DELETE CASCADE
)
COLLATE='utf8_general_ci'
ENGINE=InnoDB
;