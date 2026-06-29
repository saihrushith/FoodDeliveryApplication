-- Insert statements for Top Brands Restaurants
INSERT IGNORE INTO `Restaurant` (`RestaurantID`, `Name`, `CuisineType`, `DeliveryTime`, `Address`, `Rating`, `ImagePath`) VALUES
(7, 'La Pino''z Pizza', 'Pizza, Italian, Fast Food', 53, 'Koramangala, Bangalore', 4.1, 'https://b.zmtcdn.com/data/pictures/chains/4/50574/c79f3299710f845d4c38210332d9dcfd_o2_featured_v2.jpg?output-format=webp'),
(8, 'McDonald''s', 'Burger, Fast Food, Beverages', 44, 'Brigade Road, Bangalore', 4.3, 'https://b.zmtcdn.com/data/pictures/chains/3/50473/3c5b3644f1c7d2ff6bcbafe4bb587ea0_o2_featured_v2.jpg?output-format=webp'),
(9, 'Domino''s Pizza', 'Pizza, Fast Food, Desserts', 58, 'Indiranagar, Bangalore', 4.2, 'https://b.zmtcdn.com/data/pictures/chains/8/50468/c0e5a8c2794eb84e5482354cdece86ce_o2_featured_v2.jpg?output-format=webp'),
(10, 'KFC', 'Burger, Fast Food, Biryani', 58, 'MG Road, Bangalore', 4.0, 'https://b.zmtcdn.com/data/pictures/chains/3/50033/8858db142d7da6a9d77fefed57c0fec4_o2_featured_v2.jpg?output-format=webp'),
(11, 'Empire Restaurant - Since 1966', 'North Indian, Biryani, Kebab', 52, 'Church Street, Bangalore', 4.4, 'https://b.zmtcdn.com/data/pictures/chains/2/50012/c897bf87dc0623a1fb4d74bebc2275b2_o2_featured_v2.jpg?output-format=webp');

-- Insert statements for Menu Items for the Top Brands

-- La Pino'z Pizza (RestaurantID = 7)
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `Category`, `ImagePath`, `Discount`) VALUES
(7, 'Margherita Pizza', 'Classic delight with 100% real mozzarella cheese.', 149.00, 'Pizza', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&auto=format&fit=crop&q=60', 10),
(7, 'Cheesy 7 Pizza', 'An exotic combination of white mozzarella, cream cheese, cheddar, monterey jack, orange cheddar, colby & gouda cheese.', 299.00, 'Pizza', 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=500&auto=format&fit=crop&q=60', 15),
(7, 'Paneer Tikka Butter Masala Pizza', 'Paneer tikka, onion, capsicum, red paprika & tomato on a makhani sauce base.', 349.00, 'Pizza', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500&auto=format&fit=crop&q=60', 0),
(7, 'Garlic Breadsticks', 'Freshly baked garlic bread with cheese dip.', 129.00, 'Sides', 'https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=500&auto=format&fit=crop&q=60', 5);

-- McDonald's (RestaurantID = 8)
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `Category`, `ImagePath`, `Discount`) VALUES
(8, 'McSpicy Paneer Burger', 'Rich and crusty paneer patty topped with spicy sauce and crispy lettuce.', 189.00, 'Burger', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500&auto=format&fit=crop&q=60', 0),
(8, 'McAloo Tikki Burger', 'A potato and pea patty with special Indian spices coated with breadcrumbs, served with sweet tomato mayo, fresh onions, and tomatoes in a regular bun.', 65.00, 'Burger', 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500&auto=format&fit=crop&q=60', 5),
(8, 'French Fries (Large)', 'World Famous Fries, crispy and golden on the outside and fluffy on the inside.', 119.00, 'Sides', 'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=500&auto=format&fit=crop&q=60', 0),
(8, 'McFlurry Oreo', 'Delicious soft serve meets crumbled oreo cookies.', 109.00, 'Desserts', 'https://images.unsplash.com/photo-1563805042-7684c8a9e9cb?w=500&auto=format&fit=crop&q=60', 10);

-- Domino's Pizza (RestaurantID = 9)
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `Category`, `ImagePath`, `Discount`) VALUES
(9, 'Farmhouse Pizza', 'A pizza that goes ballistic on veggies! Check out this mouth watering overload of crunchy, crisp capsicum, succulent mushrooms and fresh tomatoes.', 259.00, 'Pizza', 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=500&auto=format&fit=crop&q=60', 20),
(9, 'Peppy Paneer Pizza', 'Flavorful trio of juicy paneer, crisp capsicum with spicy red paprika.', 259.00, 'Pizza', 'https://images.unsplash.com/photo-1593560708920-61dd98c46a4e?w=500&auto=format&fit=crop&q=60', 0),
(9, 'Choco Lava Cake', 'Chocolate lovers delight! Indulgent, gooey molten lava inside chocolate cake.', 109.00, 'Desserts', 'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=500&auto=format&fit=crop&q=60', 0),
(9, 'Garlic Bread', 'Garlic bread sprinkled with special seasoning.', 109.00, 'Sides', 'https://images.unsplash.com/photo-1619535860434-ba1d8fa12536?w=500&auto=format&fit=crop&q=60', 0);

-- KFC (RestaurantID = 10)
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `Category`, `ImagePath`, `Discount`) VALUES
(10, 'Hot & Crispy Chicken (4 pcs)', 'Signature Hot & Crispy chicken.', 429.00, 'Chicken', 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?w=500&auto=format&fit=crop&q=60', 10),
(10, 'Zinger Burger', 'Signature chicken burger made with a crunchy chicken fillet, veggies & a delicious mayo sauce.', 199.00, 'Burger', 'https://images.unsplash.com/photo-1615719413546-198b25453f85?w=500&auto=format&fit=crop&q=60', 5),
(10, 'Popcorn Chicken (Medium)', 'Signature bite-sized boneless chicken, with special spices.', 169.00, 'Chicken', 'https://images.unsplash.com/photo-1562967914-01efa7e87832?w=500&auto=format&fit=crop&q=60', 0),
(10, 'Chicken Wings (4 pcs)', 'Seasoned, marinated and fried chicken wings.', 159.00, 'Chicken', 'https://images.unsplash.com/photo-1527477396000-e27163b481c2?w=500&auto=format&fit=crop&q=60', 0);

-- Empire Restaurant (RestaurantID = 11)
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `Category`, `ImagePath`, `Discount`) VALUES
(11, 'Empire Special Chicken Kebab', 'Our signature dish - tender chicken pieces marinated in our special spice blend and deep fried.', 260.00, 'Kebab', 'https://images.unsplash.com/photo-1599487405270-87a419eb2056?w=500&auto=format&fit=crop&q=60', 0),
(11, 'Mutton Biryani', 'Slow cooked aromatic rice layered with marinated mutton pieces in a delicate blend of whole spices.', 340.00, 'Biryani', 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=500&auto=format&fit=crop&q=60', 15),
(11, 'Butter Chicken', 'Chunks of grilled chicken cooked in a smooth buttery & creamy tomato based gravy.', 280.00, 'Curry', 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=500&auto=format&fit=crop&q=60', 0),
(11, 'Ghee Rice', 'Aromatic jeera samba rice cooked with pure ghee and mild spices.', 110.00, 'Rice', 'https://images.unsplash.com/photo-1516714435131-44d6b64dc6a2?w=500&auto=format&fit=crop&q=60', 0);
