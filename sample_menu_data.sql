-- 150+ Menu Items for CraveCart Restaurants
USE `fooddeliverydb`; -- Replace with your actual database name if different

-- Clear existing data just in case
TRUNCATE TABLE `Menu`;

-- --------------------------------------------------------
-- Restaurant 1: Nagarjuna (Andhra, Biryani, South Indian)
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(1, 'Chicken Nagarjuna Biryani', 'Our signature spicy Andhra style chicken biryani.', 320.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 10),
(1, 'Mutton Biryani', 'Tender pieces of mutton cooked with fragrant basmati rice.', 450.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=500&q=80', 0),
(1, 'Andhra Meals (Veg)', 'Unlimited traditional South Indian meals served on a banana leaf.', 250.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1626776876729-bab4369a5a5a?w=500&q=80', 0),
(1, 'Chicken 65', 'Deep-fried spicy chicken marinated with curry leaves and red chilies.', 280.00, 1, 'Starters', 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=500&q=80', 5),
(1, 'Mutton Pepper Fry', 'Spicy dry mutton cooked with black pepper and Andhra spices.', 410.00, 1, 'Starters', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80', 0),
(1, 'Guntur Chicken', 'Fiery chicken preparation using famous Guntur chilies.', 310.00, 1, 'Starters', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 15),
(1, 'Chilli Paneer', 'Indo-Chinese style cottage cheese tossed in spicy sauce.', 240.00, 1, 'Starters', 'https://images.unsplash.com/photo-1598515322675-9c914e6670e3?w=500&q=80', 0),
(1, 'Prawn Roast', 'Coastal style roasted prawns with coconut and spices.', 480.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1559742811-822873691df8?w=500&q=80', 10),
(1, 'Fish Curry', 'Spicy and tangy South Indian style fish curry.', 390.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1601314002592-b8734bca6604?w=500&q=80', 0),
(1, 'Dal Fry', 'Yellow lentils tempered with ghee and spices.', 180.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80', 0),
(1, 'Paneer Butter Masala', 'Cottage cheese in a rich tomato and butter gravy.', 280.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1631452180519-c014fe946bc0?w=500&q=80', 5),
(1, 'Tandoori Roti', 'Whole wheat flatbread baked in a clay oven.', 40.00, 1, 'Breads', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(1, 'Butter Naan', 'Soft refined flour flatbread brushed with butter.', 60.00, 1, 'Breads', 'https://images.unsplash.com/photo-1626776876729-bab4369a5a5a?w=500&q=80', 0),
(1, 'Garlic Naan', 'Naan topped with minced garlic and cilantro.', 75.00, 1, 'Breads', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(1, 'Lemon Rice', 'Tangy rice dish flavored with lemon juice and peanuts.', 160.00, 1, 'Rice', 'https://images.unsplash.com/photo-1633383718081-22ac93e3db65?w=500&q=80', 0),
(1, 'Curd Rice', 'Comforting mixture of rice, yogurt, and tempering.', 150.00, 1, 'Rice', 'https://images.unsplash.com/photo-1621510410488-7561f92e5917?w=500&q=80', 0),
(1, 'Special Veg Biryani', 'Aromatic basmati rice cooked with mixed vegetables.', 240.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 0),
(1, 'Egg Biryani', 'Flavorful biryani featuring boiled eggs and rich spices.', 220.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=500&q=80', 10),
(1, 'Chicken Lollypop', 'Spicy, deep-fried chicken wings (6 pcs).', 300.00, 1, 'Starters', 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=500&q=80', 0),
(1, 'Mutton Keema Balls', 'Deep-fried minced mutton balls blended with spices.', 380.00, 1, 'Starters', 'https://images.unsplash.com/photo-1529042410759-befb1204b468?w=500&q=80', 0),
(1, 'Apollo Fish', 'Bite-sized fish fillets tossed in a fiery, tangy sauce.', 400.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 0),
(1, 'Sweet Lassi', 'Refreshing sweetened yogurt drink.', 90.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1564149504298-00c351fd7f16?w=500&q=80', 0),
(1, 'Butter Milk (Chaas)', 'Spiced buttermilk with curry leaves and ginger.', 60.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=500&q=80', 0),
(1, 'Gulab Jamun', 'Classic Indian dessert (2 pcs) in sugar syrup.', 110.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 0),
(1, 'Double Ka Meetha', 'Traditional Hyderabadi bread pudding dessert.', 140.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?w=500&q=80', 0);

-- --------------------------------------------------------
-- Restaurant 2: Nandhini Deluxe (North Indian, Biryani)
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(2, 'Nandhini Chicken Boneless Biryani', 'Signature boneless chicken pieces with basmati rice.', 340.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 5),
(2, 'Mutton Fry Piece Biryani', 'Biryani rice topped with spicy fried mutton pieces.', 460.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=500&q=80', 0),
(2, 'Chicken Tikka Masala', 'Roasted chicken chunks in a spicy creamy sauce.', 310.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(2, 'Kadai Paneer', 'Paneer and bell peppers cooked in a thick spicy gravy.', 270.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1631452180519-c014fe946bc0?w=500&q=80', 10),
(2, 'Guntur Chicken Dry', 'Extremely spicy, dry roasted chicken.', 300.00, 1, 'Starters', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 0),
(2, 'Mutton Chops', 'Tender mutton chops marinated and pan-fried.', 450.00, 1, 'Starters', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80', 0),
(2, 'Chilli Chicken', 'Classic Indo-Chinese appetizer.', 280.00, 1, 'Starters', 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=500&q=80', 15),
(2, 'Fish Manchurian', 'Crispy fish cubes in a dark soy and garlic sauce.', 380.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1559742811-822873691df8?w=500&q=80', 0),
(2, 'Veg Kadai', 'Mixed vegetables cooked with freshly ground spices.', 240.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80', 0),
(2, 'Palak Paneer', 'Paneer cubes cooked in a smooth spinach gravy.', 260.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1601314002592-b8734bca6604?w=500&q=80', 0),
(2, 'Naan', 'Plain Indian flatbread.', 50.00, 1, 'Breads', 'https://images.unsplash.com/photo-1626776876729-bab4369a5a5a?w=500&q=80', 0),
(2, 'Roomali Roti', 'Thin, soft flatbread folded like a handkerchief.', 70.00, 1, 'Breads', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(2, 'Stuffed Kulcha', 'Soft bread stuffed with spiced potatoes and onions.', 90.00, 1, 'Breads', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(2, 'Jeera Rice', 'Basmati rice tempered with cumin seeds.', 180.00, 1, 'Rice', 'https://images.unsplash.com/photo-1633383718081-22ac93e3db65?w=500&q=80', 0),
(2, 'Prawns Biryani', 'Flavorful biryani made with succulent prawns.', 450.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 0),
(2, 'Mushroom Masala', 'Button mushrooms cooked in an onion-tomato base.', 260.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1631452180519-c014fe946bc0?w=500&q=80', 0),
(2, 'Baby Corn Manchurian', 'Crispy fried baby corn tossed in Indo-Chinese sauce.', 230.00, 1, 'Starters', 'https://images.unsplash.com/photo-1598515322675-9c914e6670e3?w=500&q=80', 0),
(2, 'Tandoori Chicken (Half)', 'Half chicken marinated in yogurt and spices, baked in tandoor.', 350.00, 1, 'Starters', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 10),
(2, 'Mutton Rogan Josh', 'Kashmiri style aromatic lamb dish.', 440.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80', 0),
(2, 'Chicken Kolhapuri', 'Spicy chicken curry from the Kolhapur region.', 320.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(2, 'Mango Lassi', 'Yogurt drink flavored with fresh mango pulp.', 120.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1564149504298-00c351fd7f16?w=500&q=80', 0),
(2, 'Fresh Lime Soda', 'Refreshing lime juice topped with soda.', 80.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=500&q=80', 0),
(2, 'Carrot Halwa', 'Traditional Indian sweet made with grated carrots and milk.', 140.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?w=500&q=80', 0),
(2, 'Rasmalai', 'Soft paneer discs served in thickened, sweetened milk.', 160.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 0),
(2, 'Papad', 'Roasted lentil crisp.', 30.00, 1, 'Sides', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80', 0);

-- --------------------------------------------------------
-- Restaurant 3: Paris Panini - Gourmet
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(3, 'Le Classique Panini', 'Smoked chicken, mozzarella, pesto, and sun-dried tomatoes.', 280.00, 1, 'Panini', 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=500&q=80', 10),
(3, 'Veggie Delight Panini', 'Grilled zucchini, bell peppers, feta cheese, and olive tapenade.', 250.00, 1, 'Panini', 'https://images.unsplash.com/photo-1619860860774-1e2e17342132?w=500&q=80', 0),
(3, 'Spicy Paneer Panini', 'Paneer tikka slices, mint mayo, and jalapeños.', 260.00, 1, 'Panini', 'https://images.unsplash.com/photo-1550507992-eb63ffee0847?w=500&q=80', 0),
(3, 'BBQ Chicken Panini', 'Pulled BBQ chicken, cheddar cheese, and caramelized onions.', 290.00, 1, 'Panini', 'https://images.unsplash.com/photo-1627308595229-7830f5c92f44?w=500&q=80', 15),
(3, 'Mushroom & Truffle Panini', 'Roasted mushrooms, truffle oil, and Swiss cheese.', 310.00, 1, 'Panini', 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=500&q=80', 0),
(3, 'Classic French Fries', 'Crispy golden potato fries seasoned with sea salt.', 140.00, 1, 'Sides', 'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=500&q=80', 0),
(3, 'Cheesy Garlic Fries', 'Fries smothered in warm cheese sauce and roasted garlic.', 190.00, 1, 'Sides', 'https://images.unsplash.com/photo-1603833797131-3c0a18fcb6b1?w=500&q=80', 0),
(3, 'Sweet Potato Fries', 'Crispy sweet potato sticks with a hint of paprika.', 180.00, 1, 'Sides', 'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=500&q=80', 0),
(3, 'Nutella Crepe', 'Warm French crepe generously filled with Nutella.', 220.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1519676867240-f03562e64548?w=500&q=80', 5),
(3, 'Strawberry & Cream Crepe', 'Fresh strawberries and whipped cream in a delicate crepe.', 240.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1519676867240-f03562e64548?w=500&q=80', 0),
(3, 'Lemon Sugar Crepe', 'Classic Parisian crepe with fresh lemon juice and sugar.', 180.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1519676867240-f03562e64548?w=500&q=80', 0),
(3, 'Caesar Salad', 'Crisp romaine, parmesan, croutons, and Caesar dressing.', 260.00, 1, 'Salads', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80', 0),
(3, 'Mediterranean Salad', 'Mixed greens, olives, cherry tomatoes, feta, vinaigrette.', 270.00, 1, 'Salads', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80', 0),
(3, 'Grilled Chicken Salad', 'Healthy bowl of greens topped with herb-grilled chicken.', 320.00, 1, 'Salads', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80', 0),
(3, 'Cold Coffee', 'Rich espresso blended with milk and ice cream.', 190.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500&q=80', 10),
(3, 'Hazelnut Frappe', 'Blended coffee beverage with rich hazelnut syrup.', 230.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1515442261605-65987783cb6a?w=500&q=80', 0),
(3, 'Berry Smoothie', 'Mixed berry blend with yogurt.', 210.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1553530666-ba11a7da3888?w=500&q=80', 0),
(3, 'Fresh Orange Juice', 'Freshly squeezed orange juice.', 160.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1613478223719-2ab802602423?w=500&q=80', 0),
(3, 'Tuna Melt Panini', 'Tuna salad with melted cheddar cheese.', 330.00, 1, 'Panini', 'https://images.unsplash.com/photo-1550507992-eb63ffee0847?w=500&q=80', 0),
(3, 'Pesto Chicken Wrap', 'Grilled chicken, pesto sauce, greens wrapped in a tortilla.', 270.00, 1, 'Wraps', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(3, 'Falafel Wrap', 'Crispy falafels, hummus, and veggies wrapped tightly.', 240.00, 1, 'Wraps', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(3, 'Onion Rings', 'Crispy batter-fried onion rings.', 160.00, 1, 'Sides', 'https://images.unsplash.com/photo-1639024471283-03518883512d?w=500&q=80', 0),
(3, 'Garlic Bread', 'Baguette slices toasted with garlic butter.', 130.00, 1, 'Sides', 'https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=500&q=80', 0),
(3, 'Cheese Garlic Bread', 'Garlic bread loaded with melted mozzarella.', 180.00, 1, 'Sides', 'https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=500&q=80', 0),
(3, 'Peach Iced Tea', 'Refreshing iced tea flavored with peach.', 140.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=500&q=80', 0);

-- --------------------------------------------------------
-- Restaurant 4: Brik Oven
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(4, 'Margherita Pizza', 'Classic Neapolitan pizza with San Marzano tomatoes and fresh mozzarella.', 350.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&q=80', 5),
(4, 'Pepperoni Pizza', 'Loaded with imported Italian pepperoni and mozzarella.', 480.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 10),
(4, 'Quattro Formaggi', 'Four cheese pizza - Mozzarella, Gorgonzola, Parmesan, and Ricotta.', 520.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=500&q=80', 0),
(4, 'Farmhouse Pizza', 'Onions, capsicum, tomatoes, and mushrooms.', 420.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500&q=80', 0),
(4, 'BBQ Chicken Pizza', 'Smoked chicken pieces with a sweet and tangy BBQ sauce base.', 490.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=500&q=80', 15),
(4, 'Truffle Mushroom Pizza', 'White base pizza with wild mushrooms and truffle oil.', 550.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&q=80', 0),
(4, 'Spicy Arrabbiata Pasta', 'Penne pasta tossed in a fiery tomato sauce.', 320.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=500&q=80', 0),
(4, 'Creamy Alfredo Pasta', 'Fettuccine in a rich Parmesan cream sauce.', 350.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?w=500&q=80', 0),
(4, 'Pesto Chicken Pasta', 'Spaghetti tossed with homemade basil pesto and chicken.', 380.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=500&q=80', 0),
(4, 'Aglio e Olio', 'Simple classic: olive oil, garlic, chili flakes, and parsley.', 290.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=500&q=80', 0),
(4, 'Garlic Breadsticks', 'Freshly baked sticks of dough brushed with garlic butter.', 180.00, 1, 'Starters', 'https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=500&q=80', 0),
(4, 'Stuffed Garlic Bread', 'Garlic bread stuffed with jalapeños, corn, and cheese.', 240.00, 1, 'Starters', 'https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=500&q=80', 0),
(4, 'Caprese Salad', 'Fresh mozzarella, tomatoes, and basil drizzled with balsamic.', 280.00, 1, 'Salads', 'https://images.unsplash.com/photo-1529312266912-b33cfce2eefd?w=500&q=80', 0),
(4, 'Greek Salad', 'Cucumber, tomatoes, olives, onions, and feta cheese.', 260.00, 1, 'Salads', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80', 0),
(4, 'Tiramisu', 'Classic Italian coffee-flavored dessert.', 280.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1571115177098-24ec42ed204d?w=500&q=80', 0),
(4, 'Chocolate Lava Cake', 'Warm chocolate cake with a gooey molten center.', 220.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1624353365286-cb8c8dafc0e9?w=500&q=80', 0),
(4, 'Nutella Pizza', 'Pizza crust smothered with Nutella and strawberries.', 320.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500&q=80', 0),
(4, 'Classic Mojito', 'Mint, lime, sugar, and soda water.', 180.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=500&q=80', 0),
(4, 'Oreo Milkshake', 'Thick shake blended with Oreo cookies and vanilla ice cream.', 220.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1572490122747-3968b75bb8ef?w=500&q=80', 10),
(4, 'Chocolate Hazelnut Shake', 'Rich chocolate and hazelnut blended milk.', 240.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1572490122747-3968b75bb8ef?w=500&q=80', 0),
(4, 'Bruschetta', 'Toasted bread topped with tomatoes, garlic, and basil.', 210.00, 1, 'Starters', 'https://images.unsplash.com/photo-1572695157366-5e585ab2b69f?w=500&q=80', 0),
(4, 'Cheese Balls', 'Crispy fried balls of melted cheese and jalapeños.', 230.00, 1, 'Starters', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(4, 'Chicken Wings (BBQ)', 'Wood-fired chicken wings tossed in BBQ sauce.', 340.00, 1, 'Starters', 'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?w=500&q=80', 0),
(4, 'Diavola Pizza', 'Spicy salami and chili flakes on a Margherita base.', 460.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(4, 'Pesto Paneer Pizza', 'Paneer cubes tossed in pesto on a thin crust base.', 430.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&q=80', 0);

-- --------------------------------------------------------
-- Restaurant 5: Meghana Foods
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(5, 'Meghana Special Chicken Biryani', 'Our famous signature boneless chicken biryani.', 360.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 0),
(5, 'Mutton Biryani', 'Classic slow-cooked mutton biryani.', 480.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=500&q=80', 5),
(5, 'Paneer Biryani', 'Aromatic biryani layered with soft paneer pieces.', 290.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 0),
(5, 'Lemon Chicken', 'Chicken chunks tossed in a zesty lemon and pepper sauce.', 310.00, 1, 'Starters', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 0),
(5, 'Chilli Chicken', 'Spicy Indo-Chinese chicken appetizer.', 290.00, 1, 'Starters', 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=500&q=80', 0),
(5, 'Chicken Lollipop', 'Crispy batter-fried chicken winglets.', 310.00, 1, 'Starters', 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=500&q=80', 10),
(5, 'Mutton Keema Fry', 'Dry, spicy preparation of minced mutton.', 420.00, 1, 'Starters', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80', 0),
(5, 'Fish Fry', 'Slice of fish marinated in spices and shallow fried.', 380.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 0),
(5, 'Prawns Fry', 'Spicy pan-fried prawns.', 450.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1559742811-822873691df8?w=500&q=80', 0),
(5, 'Paneer 65', 'Deep-fried spicy cottage cheese cubes.', 260.00, 1, 'Starters', 'https://images.unsplash.com/photo-1598515322675-9c914e6670e3?w=500&q=80', 0),
(5, 'Mushroom Chilli', 'Mushrooms tossed in a spicy chili garlic sauce.', 250.00, 1, 'Starters', 'https://images.unsplash.com/photo-1598515322675-9c914e6670e3?w=500&q=80', 0),
(5, 'Butter Chicken', 'Tender chicken in a rich, creamy tomato gravy.', 340.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(5, 'Kadai Chicken', 'Spicy chicken curry cooked with bell peppers in a wok.', 330.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80', 0),
(5, 'Andhra Chicken Curry', 'Spicy local chicken curry.', 320.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(5, 'Dal Makhani', 'Slow-cooked black lentils with butter and cream.', 240.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80', 0),
(5, 'Tandoori Roti', 'Indian flatbread made from wheat flour.', 45.00, 1, 'Breads', 'https://images.unsplash.com/photo-1565557613262-b8fb7b2f6723?w=500&q=80', 0),
(5, 'Butter Naan', 'Refined flour bread brushed with butter.', 65.00, 1, 'Breads', 'https://images.unsplash.com/photo-1626776876729-bab4369a5a5a?w=500&q=80', 0),
(5, 'Garlic Naan', 'Naan flavored with minced garlic.', 80.00, 1, 'Breads', 'https://images.unsplash.com/photo-1626776876729-bab4369a5a5a?w=500&q=80', 0),
(5, 'Chicken Fried Rice', 'Indo-Chinese style fried rice with chicken chunks.', 260.00, 1, 'Rice', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500&q=80', 0),
(5, 'Veg Fried Rice', 'Classic fried rice with mixed vegetables.', 220.00, 1, 'Rice', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500&q=80', 0),
(5, 'Egg Biryani', 'Biryani rice served with spiced boiled eggs.', 240.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=500&q=80', 0),
(5, 'Prawns Biryani', 'Spiced biryani rice prepared with juicy prawns.', 470.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 10),
(5, 'Sweet Lassi', 'Traditional yogurt drink.', 90.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1564149504298-00c351fd7f16?w=500&q=80', 0),
(5, 'Gulab Jamun', 'Fried dough balls in sweet syrup.', 100.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=500&q=80', 0),
(5, 'Gajar Ka Halwa', 'Carrot pudding.', 130.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?w=500&q=80', 0);

-- --------------------------------------------------------
-- Restaurant 6: Church Street SOCIAL
-- --------------------------------------------------------
INSERT INTO `Menu` (`RestaurantID`, `ItemName`, `Description`, `Price`, `IsAvailable`, `Category`, `ImagePath`, `Discount`) VALUES
(6, 'Fully Loaded Nachos', 'Corn chips loaded with cheese sauce, salsa, jalapeños, and beans.', 350.00, 1, 'Starters', 'https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?w=500&q=80', 0),
(6, 'Social Mac n Cheese', 'Classic gooey mac and cheese baked with a crumb crust.', 380.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1612871689353-cccf581d667b?w=500&q=80', 15),
(6, 'Awesamosas', 'Sheet samosas stuffed with pizza sauce and mushrooms.', 290.00, 1, 'Starters', 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=500&q=80', 0),
(6, 'Gunpowder Calamari', 'Crispy fried squid rings dusted with spicy gunpowder.', 420.00, 1, 'Seafood', 'https://images.unsplash.com/photo-1599487405270-864c85cbdfeb?w=500&q=80', 0),
(6, 'Crispy Corn & Spinach', 'Batter fried spinach and sweet corn kernels.', 260.00, 1, 'Starters', 'https://images.unsplash.com/photo-1598515322675-9c914e6670e3?w=500&q=80', 0),
(6, 'BBQ Pork Ribs', 'Fall-off-the-bone ribs glazed with smoky BBQ sauce.', 590.00, 1, 'Main Course', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=500&q=80', 10),
(6, 'Butter Chicken Biryani', 'A unique fusion of butter chicken layered with biryani rice.', 450.00, 1, 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&q=80', 0),
(6, 'Death Wings', 'Extremely spicy chicken wings, proceed with caution.', 380.00, 1, 'Starters', 'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?w=500&q=80', 0),
(6, 'Social Cheese Burger', 'Juicy tenderloin patty, melted cheese, and secret sauce.', 480.00, 1, 'Burgers', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500&q=80', 0),
(6, 'Crispy Chicken Burger', 'Fried chicken breast patty with spicy mayo and lettuce.', 420.00, 1, 'Burgers', 'https://images.unsplash.com/photo-1615486171439-0268884a44f2?w=500&q=80', 0),
(6, 'Classic Margherita', 'Thin crust pizza with tomato sauce and mozzarella.', 350.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&q=80', 0),
(6, 'Pepperoni & Cheese', 'Loaded pepperoni pizza.', 490.00, 1, 'Pizza', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(6, 'Penne in White Sauce', 'Creamy pasta tossed with mixed vegetables.', 360.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?w=500&q=80', 0),
(6, 'Spaghetti Aglio Olio', 'Tossed with garlic, olive oil, and chili flakes.', 320.00, 1, 'Pasta', 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=500&q=80', 0),
(6, 'Tikka Tacos', 'Chicken tikka served in soft taco shells.', 340.00, 1, 'Starters', 'https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?w=500&q=80', 0),
(6, 'Chakna Box', 'A box of classic Indian bar snacks.', 220.00, 1, 'Sides', 'https://images.unsplash.com/photo-1598514982205-f36b96d1e8d4?w=500&q=80', 0),
(6, 'Loaded French Fries', 'Fries topped with cheese, jalapenos, and sour cream.', 280.00, 1, 'Sides', 'https://images.unsplash.com/photo-1603833797131-3c0a18fcb6b1?w=500&q=80', 0),
(6, 'Jalapeno Cheese Pops', 'Crumb fried cheese and jalapeno bites.', 290.00, 1, 'Starters', 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&q=80', 0),
(6, 'Caesar Salad', 'With garlic croutons and parmesan cheese.', 290.00, 1, 'Salads', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80', 0),
(6, 'Chocolate Blood Bath', 'A massive chocolate cake dessert meant for sharing.', 450.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1624353365286-cb8c8dafc0e9?w=500&q=80', 0),
(6, 'Ramesh & Suresh', 'Deep fried Five Star chocolate bars served with vanilla ice cream.', 280.00, 1, 'Desserts', 'https://images.unsplash.com/photo-1563805042-7684c8a9e9ce?w=500&q=80', 0),
(6, 'Long Island Iced Tea (Mocktail)', 'Classic mocktail mixture.', 250.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=500&q=80', 0),
(6, 'Virgin Mojito', 'Mint, lime, and soda.', 190.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=500&q=80', 0),
(6, 'Kit Kat Shake', 'Thick shake blended with Kit Kat chocolate.', 240.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1572490122747-3968b75bb8ef?w=500&q=80', 5),
(6, 'Cold Coffee', 'Classic chilled coffee.', 180.00, 1, 'Beverages', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500&q=80', 0);
