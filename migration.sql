CREATE TABLE `bookings` (
	`id` int AUTO_INCREMENT NOT NULL,
	`bookingCode` varchar(20) NOT NULL,
	`userId` int NOT NULL,
	`routeId` int NOT NULL,
	`vehicleType` enum('economy','mpv','van','premium') NOT NULL,
	`bookingDate` datetime NOT NULL,
	`travelDate` datetime NOT NULL,
	`travelTime` varchar(5),
	`passengerName` varchar(255) NOT NULL,
	`passengerPhone` varchar(20) NOT NULL,
	`passengerEmail` varchar(320) NOT NULL,
	`numberOfPassengers` int NOT NULL,
	`numberOfLuggage` int NOT NULL DEFAULT 0,
	`flightNumber` varchar(20),
	`specialRequests` text,
	`pickupAddress` text,
	`dropoffAddress` text,
	`pickupLat` decimal(10,8),
	`pickupLng` decimal(11,8),
	`dropoffLat` decimal(10,8),
	`dropoffLng` decimal(11,8),
	`priceTHB` decimal(10,2) NOT NULL,
	`priceUSD` decimal(10,2) NOT NULL,
	`currency` enum('THB','USD') NOT NULL,
	`status` enum('pending','confirmed','in_progress','completed','cancelled') NOT NULL DEFAULT 'pending',
	`paymentStatus` enum('unpaid','paid','refunded') NOT NULL DEFAULT 'unpaid',
	`paymentMethod` enum('credit_card','promptpay','wallet','bank_transfer'),
	`driverId` int,
	`driverName` varchar(255),
	`driverPhone` varchar(20),
	`vehicleNumber` varchar(20),
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	`cancelledAt` timestamp,
	`completedAt` timestamp,
	CONSTRAINT `bookings_id` PRIMARY KEY(`id`),
	CONSTRAINT `bookings_bookingCode_unique` UNIQUE(`bookingCode`)
);

CREATE TABLE `chatMessages` (
	`id` int AUTO_INCREMENT NOT NULL,
	`bookingId` int,
	`userId` int,
	`senderType` enum('user','support','driver') NOT NULL,
	`message` text NOT NULL,
	`attachmentUrl` varchar(255),
	`isRead` boolean NOT NULL DEFAULT false,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `chatMessages_id` PRIMARY KEY(`id`)
);

CREATE TABLE `payments` (
	`id` int AUTO_INCREMENT NOT NULL,
	`bookingId` int NOT NULL,
	`amount` decimal(10,2) NOT NULL,
	`currency` enum('THB','USD') NOT NULL,
	`paymentMethod` enum('credit_card','promptpay','wallet','bank_transfer') NOT NULL,
	`status` enum('pending','processing','completed','failed','refunded') NOT NULL DEFAULT 'pending',
	`transactionId` varchar(255),
	`stripePaymentIntentId` varchar(255),
	`metadata` json,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `payments_id` PRIMARY KEY(`id`)
);

CREATE TABLE `pricing` (
	`id` int AUTO_INCREMENT NOT NULL,
	`routeId` int NOT NULL,
	`vehicleType` enum('economy','mpv','van','premium') NOT NULL,
	`priceTHB` decimal(10,2) NOT NULL,
	`priceUSD` decimal(10,2) NOT NULL,
	`isActive` boolean NOT NULL DEFAULT true,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `pricing_id` PRIMARY KEY(`id`)
);

CREATE TABLE `reviews` (
	`id` int AUTO_INCREMENT NOT NULL,
	`bookingId` int NOT NULL,
	`userId` int NOT NULL,
	`rating` int NOT NULL,
	`comment` text,
	`driverRating` int,
	`vehicleRating` int,
	`cleanliness` int,
	`comfort` int,
	`isRecommended` boolean DEFAULT true,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `reviews_id` PRIMARY KEY(`id`)
);

CREATE TABLE `routes` (
	`id` int AUTO_INCREMENT NOT NULL,
	`name` varchar(255) NOT NULL,
	`nameEn` varchar(255) NOT NULL,
	`routeType` enum('airport','hotel','between_cities') NOT NULL,
	`pickupLocation` varchar(255) NOT NULL,
	`pickupLocationEn` varchar(255) NOT NULL,
	`pickupLat` decimal(10,8),
	`pickupLng` decimal(11,8),
	`dropoffLocation` varchar(255) NOT NULL,
	`dropoffLocationEn` varchar(255) NOT NULL,
	`dropoffLat` decimal(10,8),
	`dropoffLng` decimal(11,8),
	`distanceKm` decimal(8,2),
	`estimatedMinutes` int,
	`isActive` boolean NOT NULL DEFAULT true,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `routes_id` PRIMARY KEY(`id`)
);

CREATE TABLE `savedAddresses` (
	`id` int AUTO_INCREMENT NOT NULL,
	`userId` int NOT NULL,
	`label` varchar(100) NOT NULL,
	`address` text NOT NULL,
	`lat` decimal(10,8),
	`lng` decimal(11,8),
	`isDefault` boolean DEFAULT false,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `savedAddresses_id` PRIMARY KEY(`id`)
);

CREATE TABLE `trackingData` (
	`id` int AUTO_INCREMENT NOT NULL,
	`bookingId` int NOT NULL,
	`driverId` int,
	`lat` decimal(10,8) NOT NULL,
	`lng` decimal(11,8) NOT NULL,
	`speed` decimal(5,2),
	`heading` int,
	`accuracy` decimal(5,2),
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `trackingData_id` PRIMARY KEY(`id`)
);

CREATE TABLE `vehicles` (
	`id` int AUTO_INCREMENT NOT NULL,
	`type` enum('economy','mpv','van','premium') NOT NULL,
	`typeNameTh` varchar(100) NOT NULL,
	`typeNameEn` varchar(100) NOT NULL,
	`description` text,
	`descriptionEn` text,
	`capacity` int NOT NULL,
	`luggage` int NOT NULL,
	`image` varchar(255),
	`isActive` boolean NOT NULL DEFAULT true,
	`createdAt` timestamp NOT NULL DEFAULT (now()),
	`updatedAt` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `vehicles_id` PRIMARY KEY(`id`)
);

ALTER TABLE `users` ADD `phone` varchar(20);
ALTER TABLE `users` ADD `preferredLanguage` enum('th','en') DEFAULT 'th' NOT NULL;
ALTER TABLE `users` ADD `preferredCurrency` enum('THB','USD') DEFAULT 'THB' NOT NULL;
