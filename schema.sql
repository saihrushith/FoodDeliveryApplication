CREATE DATABASE IF NOT EXISTS `online_food_delivery`;
USE `online_food_delivery`;

CREATE TABLE IF NOT EXISTS `AdminUser` (
    `AdminID` INT AUTO_INCREMENT PRIMARY KEY,
    `Username` VARCHAR(50) NOT NULL UNIQUE,
    `Password` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100),
    `CreatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT IGNORE INTO `AdminUser` (`AdminID`, `Username`, `Password`, `Email`) VALUES
(1, 'admin', 'admin123', 'admin@cravecart.com');


CREATE TABLE IF NOT EXISTS `User` (
    `UserID` INT AUTO_INCREMENT PRIMARY KEY,
    `Username` VARCHAR(50) NOT NULL UNIQUE,
    `Password` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100) UNIQUE,
    `Address` TEXT,
    `CreatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `Restaurant` (
    `RestaurantID` INT AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(255) NOT NULL,
    `CuisineType` VARCHAR(100),
    `DeliveryTime` INT,
    `Address` TEXT,
    `AdminUserID` INT,
    `Rating` DECIMAL(3,2),
    `IsActive` TINYINT(1) DEFAULT 1,
    `ImagePath` VARCHAR(500)
);

-- Sample Data for CraveCart Restaurants
INSERT IGNORE INTO `Restaurant` (`RestaurantID`, `Name`, `CuisineType`, `DeliveryTime`, `Address`, `Rating`, `ImagePath`) VALUES
(1, 'Nagarjuna - Since 1984', 'Andhra, Biryani, South Indian', 54, 'Residency Road, Bangalore', 4.2, 'https://b.zmtcdn.com/data/pictures/9/50709/8f5b3a9879686169a2a739f088b65f1f_o2_featured_v2.jpg?output-format=webp'),
(2, 'Nandhini Deluxe', 'North Indian, Biryani, Andhra', 44, 'St. Marks Road, Bangalore', 4.1, 'https://b.zmtcdn.com/data/pictures/3/19282473/4ce8b65407c07c0394b31bfe5c8b5284_o2_featured_v2.jpg?output-format=webp'),
(3, 'Paris Panini - Gourmet', 'Sandwich, Wraps, Fast Food', 49, 'Church Street, Bangalore', 4.3, 'https://b.zmtcdn.com/data/pictures/chains/1/19263281/929594f38f937da64f6b99c2961df3dd_o2_featured_v2.jpg?output-format=webp'),
(4, 'Brik Oven - Woodfired Pizzas', 'Pizza, Italian, Beverages', 49, 'Shanti Nagar, Bangalore', 4.3, 'https://b.zmtcdn.com/data/pictures/0/18224650/1df4a3566943f81e48ca22b13f0c3c6c_o2_featured_v2.jpg?output-format=webp'),
(5, 'Meghana Foods', 'Biryani, Andhra, North Indian', 53, 'Residency Road, Bangalore', 4.5, 'https://b.zmtcdn.com/data/pictures/9/51639/abf73a345d599970e201c44c960ae9f3_o2_featured_v2.jpg?output-format=webp'),
(6, 'Church Street SOCIAL', 'North Indian, Chinese, Biryani', 48, 'Church Street, Bangalore', 4.2, 'https://b.zmtcdn.com/data/pictures/8/57438/a4c1454f4564f3d2aff0a6c3a1fc1fbf_o2_featured_v2.jpg?output-format=webp');

CREATE TABLE IF NOT EXISTS `Menu` (
    `MenuID` INT AUTO_INCREMENT PRIMARY KEY,
    `RestaurantID` INT,
    `ItemName` VARCHAR(255) NOT NULL,
    `Description` TEXT,
    `Price` DECIMAL(10,2) NOT NULL,
    `IsAvailable` TINYINT(1) DEFAULT 1,
    `Category` VARCHAR(100),
    `ImagePath` VARCHAR(500),
    `Discount` INT DEFAULT 0,
    `CreatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `UpdatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `DeletedAt` DATETIME,
    FOREIGN KEY (`RestaurantID`) REFERENCES `Restaurant`(`RestaurantID`) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS `OrderTable` (
    `OrderID` INT AUTO_INCREMENT PRIMARY KEY,
    `UserID` INT NOT NULL,
    `RestaurantID` INT NOT NULL,
    `OrderDate` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `TotalAmount` DECIMAL(10,2) NOT NULL,
    `Status` ENUM('Pending', 'Preparing', 'OutForDelivery', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    `PaymentMethod` ENUM('CreditCard', 'DebitCard', 'UPI', 'CashOnDelivery') NOT NULL,
    FOREIGN KEY (`RestaurantID`) REFERENCES `Restaurant`(`RestaurantID`)
);

CREATE TABLE IF NOT EXISTS `OrderItem` (
    `OrderItemID` INT AUTO_INCREMENT PRIMARY KEY,
    `OrderID` INT NOT NULL,
    `MenuID` INT NOT NULL,
    `Quantity` INT NOT NULL,
    `ItemTotal` DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (`OrderID`) REFERENCES `OrderTable`(`OrderID`) ON DELETE CASCADE,
    FOREIGN KEY (`MenuID`) REFERENCES `Menu`(`MenuID`)
);
