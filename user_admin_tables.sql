-- Create AdminUser table
CREATE TABLE IF NOT EXISTS `AdminUser` (
    `AdminID` INT AUTO_INCREMENT PRIMARY KEY,
    `Username` VARCHAR(50) NOT NULL UNIQUE,
    `Password` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100),
    `CreatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert default Admin
INSERT IGNORE INTO `AdminUser` (`AdminID`, `Username`, `Password`, `Email`) VALUES
(1, 'admin', 'admin123', 'admin@cravecart.com');

-- Create User table
CREATE TABLE IF NOT EXISTS `User` (
    `UserID` INT AUTO_INCREMENT PRIMARY KEY,
    `Username` VARCHAR(50) NOT NULL UNIQUE,
    `Password` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100) UNIQUE,
    `Address` TEXT,
    `ProfileImageUrl` VARCHAR(500) DEFAULT 'https://b.zmtcdn.com/data/user_profile_pictures/default_profile_picture.png?fit=around%7C100%3A100&crop=100%3A100%3B%2A%2C%2A',
    `CreatedAt` DATETIME DEFAULT CURRENT_TIMESTAMP
);
