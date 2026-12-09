-- REGIONS 
INSERT INTO REGIONS (region_name) VALUES
('Kanto'),
('Johto'),
('Hoenn'),
('Sinnoh'),
('Galar'),
('Unova'),
('Kalos'),
('Alola'),
('Paldea');

-- TYPES
INSERT INTO TYPES (type_id, type_name) VALUES
('ELEC', 'Electric'),
('FIRE', 'Fire'),
('WATR', 'Water'),
('GRAS', 'Grass'),
('NORM', 'Normal'),
('PSYC', 'Psychic'),
('FLYN', 'Flying'),
('ROCK', 'Rock'),
('GRND', 'Ground'),
('DRGN', 'Dragon'),
('ICE', 'Ice'),
('FGHT', 'Fighting'),
('POIS', 'Poison'),
('BUG', 'Bug'),
('GHST', 'Ghost'),
('STEL', 'Steel'),
('DARK', 'Dark'),
('FAIR', 'Fairy');

-- WEAKNESSES
INSERT INTO WEAKNESSES (type_id, weakness) VALUES
('ELEC', 'GRND'),
('FIRE', 'WATR'),
('WATR', 'ELEC'),
('GRAS', 'FIRE'),
('ROCK', 'WATR'),
('DRGN', 'DRGN'),
('NORM', 'FGHT'),
('PSYC', 'DARK'),
('FLYN', 'ELEC'),
('GRND', 'WATR'),
('ICE', 'FIRE'),
('FGHT', 'PSYC'),
('POIS', 'GRND'),
('BUG', 'FIRE'),
('GHST', 'GHST'),
('STEL', 'FIRE'),
('DARK', 'FGHT'),
('FAIR', 'STEL');

-- STRENGTHES
INSERT INTO STRENGTHES (type_id, strength) VALUES
('ELEC', 'WATR'),
('FIRE', 'GRAS'),
('WATR', 'FIRE'),
('GRAS', 'WATR'),
('ROCK', 'FLYN'),
('DRGN', 'DRGN'),
('NORM', 'NORM'),
('PSYC', 'FGHT'),
('FLYN', 'GRAS'),
('GRND', 'ELEC'),
('ICE', 'DRGN'),
('FGHT', 'NORM'),
('POIS', 'FAIR'),
('BUG', 'PSYC'),
('GHST', 'PSYC'),
('STEL', 'ICE'),
('DARK', 'PSYC'),
('FAIR', 'DRGN');

-- SPECIES 
INSERT INTO SPECIES (species_name, pokedex_number) VALUES
('Pikachu', 25),
('Charizard', 6),
('Starmie', 121),
('Onix', 95),
('Chansey', 113),
('Indeedee', 876),
('Garchomp', 445),
('Gengar', 94),
('Bulbasaur', 1),
('Squirtle', 7),
('Meowth', 52),
('Eevee', 133),
('Lucario', 448),
('Gardevoir', 282),
('Blissey', 242),
('Audino', 531),
('Comfey', 764),
('Mimikyu', 778),
('Arbok', 24),
('Weezing', 110),
('Dragonite', 149),
('Metagross', 376),
('Zoroark', 571),
('Greninja', 658),
('Decidueye', 724),
('Meowscarada', 908),
('Alakazam', 65),
('Machamp', 68),
('Gyarados', 130),
('Lapras', 131),
('Snorlax', 143),
('Mewtwo', 150),
('Typhlosion', 157),
('Feraligatr', 160),
('Ampharos', 181),
('Umbreon', 197),
('Espeon', 196),
('Scizor', 212),
('Tyranitar', 248),
('Blaziken', 257),
('Swampert', 260),
('Sceptile', 254),
('Aggron', 306),
('Salamence', 373),
('Infernape', 392),
('Empoleon', 395),
('Torterra', 389),
('Togekiss', 468),
('Serperior', 497),
('Samurott', 503),
('Emboar', 500),
('Hydreigon', 635),
('Volcarona', 637),
('Sylveon', 700),
('Corviknight', 823);

-- SHOPTYPES 
INSERT INTO SHOPTYPES (shop_type_name) VALUES
('Poké Mart'),
('Department Store'),
('Specialty Boutique'),
('Herb Shop'),
('Battle Frontier Exchange'),
('Incense & Berry Stall'),
('Poké Ball Boutique');

-- ==========================================
-- 2. PEOPLE, LOCATIONS & ORGANIZATIONS
-- ==========================================

-- CHARACTERS 
INSERT INTO CHARACTERS (first_name, last_name, phone, region_id, city, address) VALUES
('Ash', 'Ketchum', '201-555-0101', 1, 'Pallet Town', '101 Hero Way'),
('Misty', 'Waterflower', '201-555-0102', 1, 'Cerulean City', '42 Cascade Gym Rd'),
('Brock', 'Harrison', '201-555-0103', 1, 'Pewter City', '12 Boulder Ave'),
('Cynthia', 'Shirona', '204-555-0404', 4, 'Celestic Town', '88 Ruin Blvd'),
('Leon', 'Dande', '205-555-0805', 5, 'Postwick', '1 Champion Ln'),
('Gary', 'Oak', '201-555-0106', 1, 'Pallet Town', '1 Professor Lab Ln'),
('Jessie', 'Musashi', '201-555-0001', 1, 'Viridian City', 'Secret Hideout B1'),
('James', 'Kojiro', '201-555-0002', 1, 'Viridian City', 'Secret Hideout B2'),
('Lance', 'Wataru', '202-555-0201', 2, 'Blackthorn City', '1 Dragon Den Rd'),
('Steven', 'Stone', '203-555-0301', 3, 'Mossdeep City', '77 Space Center Dr'),
('N', 'Harmonia', '206-555-0601', 6, 'Nimbasa City', '1 Ferris Wheel Plaza'),
('Serena', 'Yvonne', '207-555-0701', 7, 'Vaniville Town', '14 Rhyhorn Track'),
('Lillie', 'Aether', '208-555-0801', 8, 'Hau''oli City', '99 Paradise Pier'),
('Nemona', 'Paldea', '209-555-0901', 9, 'Mesagoza', '100 Academy Blvd'),
('Red', 'Pallet', '201-555-0107', 1, 'Pallet Town', '2 Hero Way'),
('Blue', 'Oak', '201-555-0108', 1, 'Viridian City', '1 Viridian Gym'),
('Erika', 'Celadon', '201-555-0109', 1, 'Celadon City', '45 Perfume Blvd'),
('Sabrina', 'Natsume', '201-555-0110', 1, 'Saffron City', '99 Psychic Plaza'),
('Blaine', 'Katsura', '201-555-0111', 1, 'Cinnabar Island', '1 Volcano Lab'),
('Giovanni', 'Sakaki', '201-555-0112', 1, 'Viridian City', '88 Rocket HQ'),
('Gold', 'Ethan', '202-555-0202', 2, 'New Bark Town', '5 Windmill Ln'),
('Silver', 'Kamon', '202-555-0203', 2, 'Cherrygrove City', '12 Rival St'),
('Whitney', 'Akane', '202-555-0204', 2, 'Goldenrod City', '33 Plain Gym Rd'),
('Morty', 'Matsuba', '202-555-0205', 2, 'Ecruteak City', '7 Bell Tower Ave'),
('Jasmine', 'Mikan', '202-555-0206', 2, 'Olivine City', '18 Lighthouse Way'),
('Clair', 'Ibuki', '202-555-0207', 2, 'Blackthorn City', '9 Dragon Shrine'),
('Brendan', 'Yuki', '203-555-0302', 3, 'Littleroot Town', '10 Birch Rd'),
('May', 'Haruka', '203-555-0303', 3, 'Littleroot Town', '12 Birch Rd'),
('Wallace', 'Mikuri', '203-555-0304', 3, 'Sootopolis City', '1 Cave of Origin'),
('Flannery', 'Asuna', '203-555-0305', 3, 'Lavaridge Town', '4 Hot Springs'),
('Winona', 'Nagi', '203-555-0306', 3, 'Fortree City', '22 Treetop Walk'),
('Dawn', 'Hikari', '204-555-0405', 4, 'Twinleaf Town', '3 Lake Verity Rd'),
('Barry', 'Jun', '204-555-0406', 4, 'Twinleaf Town', '5 Rival Rush Ln'),
('Volkner', 'Denzi', '204-555-0407', 4, 'Sunyshore City', '1 Solar Bridge'),
('Hilbert', 'Toya', '206-555-0602', 6, 'Nuvema Town', '8 Juniper St'),
('Hilda', 'Toko', '206-555-0603', 6, 'Nuvema Town', '10 Juniper St'),
('Iris', 'Souryuu', '206-555-0604', 6, 'Opelucid City', '50 Dragon Village'),
('Elesa', 'Kamitsure', '206-555-0605', 6, 'Nimbasa City', '1 Runway Ave'),
('Skyla', 'Fuuro', '206-555-0606', 6, 'Mistralton City', '1 Cargo Runway'),
('Calem', 'Kalos', '207-555-0702', 7, 'Vaniville Town', '16 Rhyhorn Track'),
('Diantha', 'Carnet', '207-555-0703', 7, 'Lumiose City', '1 Grand Hotel'),
('Korrina', 'Corni', '207-555-0704', 7, 'Shalour City', '1 Tower of Mastery'),
('Clemont', 'Citron', '207-555-0705', 7, 'Lumiose City', '1 Prism Tower'),
('Gladion', 'Aether', '208-555-0802', 8, 'Aether Paradise', '4 Motel Room'),
('Kukui', 'Burnet', '208-555-0803', 8, 'Hau''oli City', '1 Beachfront Lab'),
('Guzma', 'Skull', '208-555-0804', 8, 'Po Town', '1 Shady House'),
('Gloria', 'Yuuri', '205-555-0502', 5, 'Postwick', '3 Shepherd Ln'),
('Hop', 'Galar', '205-555-0503', 5, 'Postwick', '2 Champion Ln'),
('Raihan', 'Kibana', '205-555-0504', 5, 'Hammerlocke', '1 Vault Stadium'),
('Marnie', 'Mary', '205-555-0505', 5, 'Spikemuth', '10 Neon Alley'),
('Arven', 'Paldea', '209-555-0902', 9, 'Poco Path', '1 Lighthouse Lab'),
('Penny', 'Cassiopeia', '209-555-0903', 9, 'Mesagoza', '202 Dormitory');

-- EMPLOYEES
INSERT INTO EMPLOYEES (first_name, last_name, phone, region_id, city, address, job_title, species_id) VALUES
('Joy', 'Viridian', '201-555-1001', 1, 'Viridian City', '1 Pokémon Center Plaza', 'Head Nurse', 5),
('Joy', 'Cerulean', '201-555-1002', 1, 'Cerulean City', '5 Pokémon Center Plaza', 'Head Nurse', 5),
('Joy', 'Wyndon', '205-555-1003', 5, 'Wyndon', '99 Stadium Way', 'Chief Medical Officer', 6),
('Jenny', 'Kanto', '201-555-9911', 1, 'Saffron City', '10 Precinct St', 'Security Officer', NULL),
('Joy', 'Goldenrod', '202-555-1004', 2, 'Goldenrod City', '12 Radio Tower Ave', 'Head Nurse', 15),
('Joy', 'Castelia', '206-555-1005', 6, 'Castelia City', '88 Pier St', 'Head Nurse', 16),
('Joy', 'Melemele', '208-555-1006', 8, 'Hau''oli City', '3 Beachfront Blvd', 'Head Nurse', 17),
('Jenny', 'Cerulean', '201-555-9912', 1, 'Cerulean City', '22 Harbor Precinct', 'Traffic & Patrol Officer', NULL),
('Samuel', 'Oak', '201-555-7001', 1, 'Pallet Town', '1 Research Lab', 'Consulting Pokémon Professor', NULL),
('Sonia', 'Magnolia', '205-555-700', 5, 'Wedgehurst', '4 Lab Rd', 'Pokémon Researcher', NULL),
('Bill', 'Sonezaki', '201-555-7003', 1, 'Cerulean City', '25 Cape Cottage', 'PC Storage Systems Architect', NULL),
('Lanette', 'Mayumi', '203-555-7004', 3, 'Fallarbor Town', '114 Route Lab', 'PC Storage Maintainer', NULL);

-- VENDORS
INSERT INTO VENDORS (vendor_name, phone, region_id, city, address) VALUES
('Silph Co.', '201-555-2000', 1, 'Saffron City', '1 Silph Tower'),
('Devon Corporation', '203-555-3000', 3, 'Rustboro City', '500 Stone Ave'),
('Macro Cosmos', '205-555-8000', 5, 'Wyndon', '1 Rose Tower'),
('Aether Foundation', '208-555-8800', 8, 'Aether Paradise', '1 Conservation Dock'),
('Poké Ball Factory', '207-555-7700', 7, 'Laverre City', '15 Industrial Way'),
('Delibird Presents', '209-555-9900', 9, 'Mesagoza', '50 Main Plaza');
-- WAREHOUSES 
INSERT INTO WAREHOUSES (warehouse_name, phone, region_id, city, address) VALUES
('Kanto Central Distribution', '201-555-4001', 1, 'Vermilion City', 'Dock 4 Harbor Rd'),
('Hoenn Supply Depot', '203-555-4002', 3, 'Slateport City', '22 Shipyard Way'),
('Johto Logistics Hub', '202-555-4003', 2, 'Olivine City', '9 Lighthouse Pier'),
('Unova Central Storage', '206-555-4004', 6, 'Driftveil City', '14 Cold Storage Rd'),
('Paldea West Depot', '209-555-4005', 9, 'Porto Marinada', '3 Auction St'),
('Sinnoh Canalave Warehouse', '204-555-4006', 4, 'Canalave City', '7 Library Dock');

-- SHOPS
INSERT INTO SHOPS (shop_name, shop_type_id) VALUES
('Viridian Poké Mart', 1),
('Celadon Department Store', 2),
('Lavaridge Herb Shop', 4),
('Goldenrod Department Store', 2),
('Lumiose Poké Ball Boutique', 7),
('Driftveil Herb & Incense Market', 6),
('Delibird Presents Mesagoza', 3),
('Veilstone Department Store', 2);

-- ==========================================
-- 3. POKEMON & PRODUCTS (50+ RECORDS EACH)
-- ==========================================

-- POKEMON
INSERT INTO POKEMON (pokemon_name, type_1, type_2, attack, defense, special_attack, special_defense, speed, species_id, character_id) VALUES
('Pikachu', 'ELEC', NULL, 55, 40, 50, 50, 90, 1, 1),          -- Ash
('Charizard', 'FIRE', 'FLYN', 84, 78, 109, 85, 100, 2, 1),      -- Ash
('Starmie', 'WATR', 'PSYC', 75, 85, 100, 85, 115, 3, 2),        -- Misty
('Onix', 'ROCK', 'GRND', 45, 160, 30, 45, 70, 4, 3),            -- Brock
('Garchomp', 'DRGN', 'GRND', 130, 95, 80, 85, 102, 7, 4),       -- Cynthia
('Charizard', 'FIRE', 'FLYN', 84, 78, 109, 85, 100, 2, 5),      -- Leon
('Bulbasaur', 'GRAS', 'POIS', 49, 49, 65, 65, 45, 9, 1),        -- Ash
('Squirtle', 'WATR', NULL, 48, 65, 50, 64, 43, 10, 1),          -- Ash
('Lucario', 'FGHT', 'STEL', 110, 70, 115, 70, 90, 13, 1),       -- Ash
('Eevee', 'NORM', NULL, 55, 50, 45, 65, 55, 12, 6),             -- Gary
('Arbok', 'POIS', NULL, 95, 69, 65, 79, 80, 19, 7),             -- Jessie
('Mimikyu', 'GHST', 'FAIR', 90, 80, 50, 105, 96, 18, 7),        -- Jessie
('Weezing', 'POIS', NULL, 90, 120, 85, 70, 60, 20, 8),          -- James
('Meowth', 'NORM', NULL, 45, 35, 40, 40, 90, 11, 8),            -- James
('Gardevoir', 'PSYC', 'FAIR', 65, 65, 125, 115, 80, 14, 12),    -- Serena
('Dragonite', 'DRGN', 'FLYN', 134, 95, 100, 100, 80, 21, 9),    -- Lance
('Gyarados', 'WATR', 'FLYN', 125, 79, 60, 100, 81, 29, 9),      -- Lance
('Metagross', 'STEL', 'PSYC', 135, 130, 95, 90, 70, 22, 10),    -- Steven
('Aggron', 'STEL', 'ROCK', 110, 180, 60, 60, 50, 43, 10),       -- Steven
('Zoroark', 'DARK', NULL, 105, 60, 120, 60, 105, 23, 11),       -- N
('Greninja', 'WATR', 'DARK', 95, 67, 103, 71, 122, 24, 1),      -- Ash
('Sylveon', 'FAIR', NULL, 65, 65, 110, 130, 60, 54, 12),        -- Serena
('Meowscarada', 'GRAS', 'DARK', 110, 70, 81, 70, 123, 26, 14),  -- Nemona
('Snorlax', 'NORM', NULL, 110, 65, 65, 110, 30, 31, 15),        -- Red
('Lapras', 'WATR', 'ICE', 85, 80, 85, 95, 60, 30, 15),          -- Red
('Alakazam', 'PSYC', NULL, 50, 45, 135, 95, 120, 27, 16),       -- Blue
('Blastoise', 'WATR', NULL, 83, 100, 85, 105, 78, 10, 16),      -- Blue
('Alakazam', 'PSYC', NULL, 50, 45, 135, 95, 120, 27, 18),       -- Sabrina
('Mewtwo', 'PSYC', NULL, 110, 90, 154, 90, 130, 32, 20),        -- Giovanni
('Typhlosion', 'FIRE', NULL, 84, 78, 109, 85, 100, 33, 21),     -- Gold
('Feraligatr', 'WATR', NULL, 105, 100, 79, 83, 78, 34, 22),     -- Silver
('Tyranitar', 'ROCK', 'DARK', 134, 110, 95, 100, 61, 39, 22),   -- Silver
('Gengar', 'GHST', 'POIS', 65, 60, 130, 75, 110, 8, 24),        -- Morty
('Ampharos', 'ELEC', NULL, 75, 85, 115, 90, 55, 35, 25),        -- Jasmine
('Sceptile', 'GRAS', NULL, 85, 65, 105, 85, 120, 42, 27),       -- Brendan
('Blaziken', 'FIRE', 'FGHT', 120, 70, 110, 70, 80, 40, 28),     -- May
('Swampert', 'WATR', 'GRND', 110, 90, 85, 90, 60, 41, 29),      -- Wallace
('Togekiss', 'FAIR', 'FLYN', 50, 95, 120, 115, 80, 48, 32),     -- Dawn
('Empoleon', 'WATR', 'STEL', 86, 88, 111, 101, 60, 46, 33),     -- Barry
('Infernape', 'FIRE', 'FGHT', 104, 71, 104, 71, 108, 45, 33),   -- Barry
('Torterra', 'GRAS', 'GRND', 109, 105, 75, 85, 56, 47, 4),      -- Cynthia
('Samurott', 'WATR', NULL, 100, 85, 108, 70, 70, 50, 35),       -- Hilbert
('Emboar', 'FIRE', 'FGHT', 123, 65, 100, 65, 65, 51, 36),       -- Hilda
('Serperior', 'GRAS', NULL, 75, 95, 75, 95, 113, 49, 36),       -- Hilda
('Hydreigon', 'DARK', 'DRGN', 105, 90, 125, 90, 98, 52, 37),    -- Iris
('Volcarona', 'BUG', 'FIRE', 60, 65, 135, 105, 100, 53, 37),    -- Iris
('Gardevoir', 'PSYC', 'FAIR', 65, 65, 125, 115, 80, 14, 41),    -- Diantha
('Lucario', 'FGHT', 'STEL', 110, 70, 115, 70, 90, 13, 42),      -- Korrina
('Umbreon', 'DARK', NULL, 65, 110, 60, 130, 65, 36, 44),        -- Gladion
('Decidueye', 'GRAS', 'GHST', 107, 75, 100, 100, 70, 25, 45),   -- Kukui
('Corviknight', 'FLYN', 'STEL', 87, 105, 53, 85, 67, 55, 47),   -- Gloria
('Corviknight', 'FLYN', 'STEL', 87, 105, 53, 85, 67, 55, 48),   -- Hop
('Salamence', 'DRGN', 'FLYN', 135, 80, 110, 80, 100, 44, 49),   -- Raihan
('Scizor', 'BUG', 'STEL', 130, 100, 55, 80, 65, 38, 51),        -- Arven
('Espeon', 'PSYC', NULL, 65, 60, 130, 95, 110, 37, 52);         -- Penny

-- PRODUCTS
INSERT INTO PRODUCTS (product_name, price, description) VALUES
('Poké Ball', 200.00, 'A device for catching wild Pokémon. It is thrown like a ball at a Pokémon.'),
('Potion', 300.00, 'A spray-type medicine for treating wounds. It restores 20 HP.'),
('Super Potion', 700.00, 'A spray-type medicine for treating wounds. It restores 60 HP.'),
('Revive', 2000.00, 'A medicine that revives a fainted Pokémon and restores half its max HP.'),
('Full Restore', 3000.00, 'A medicine that fully restores the HP and heals any status conditions of a single Pokémon.'),
('Ultra Ball', 800.00, 'An ultra-high-performance Poké Ball that provides a higher success rate than a Great Ball.'),
('Great Ball', 600.00, 'A good, high-performance Poké Ball that provides a higher catch rate than a standard Poké Ball.'),
('Hyper Potion', 1500.00, 'A spray-type medicine for treating wounds. It restores 120 HP.'),
('Max Revive', 4000.00, 'A medicine that revives a fainted Pokémon and fully restores its maximum HP.'),
('Antidote', 200.00, 'A spray-type medicine for poisoning. It lifts the effects of being poisoned.'),
('Full Heal', 400.00, 'A spray-type medicine that heals all the status conditions of a single Pokémon.'),
('Rare Candy', 4800.00, 'A candy that is packed with energy. When consumed, it will instantly raise the level of a single Pokémon by one.'),
('Max Potion', 2500.00, 'A spray-type medicine for treating wounds. It completely restores the max HP of a single Pokémon.'),
('Paralyze Heal', 200.00, 'A spray-type medicine for paralysis. It eliminates paralysis from a single Pokémon.'),
('Awakening', 200.00, 'A spray-type medicine to wake the sleeping. It drives sleepiness away from a single Pokémon.'),
('Burn Heal', 200.00, 'A spray-type medicine for burns. It heals a single Pokémon suffering from a burn.'),
('Ice Heal', 200.00, 'A spray-type medicine for freezing. It thaws out a Pokémon that has been frozen solid.'),
('Escape Rope', 1000.00, 'A long and durable rope. Use it to escape instantly from a cave or a dungeon.'),
('Repel', 400.00, 'An item that prevents weak wild Pokémon from appearing for 100 steps after its use.'),
('Super Repel', 700.00, 'An item that prevents weak wild Pokémon from appearing for 200 steps after its use.'),
('Max Repel', 900.00, 'An item that prevents weak wild Pokémon from appearing for 250 steps after its use.'),
('Fresh Water', 200.00, 'Water with a high mineral content. When consumed, it restores 30 HP to a single Pokémon.'),
('Soda Pop', 300.00, 'A highly carbonated soda drink. When consumed, it restores 50 HP to a single Pokémon.'),
('Lemonade', 350.00, 'A very sweet and refreshing drink. When consumed, it restores 70 HP to a single Pokémon.'),
('Moomoo Milk', 600.00, 'A bottle of highly nutritious milk. When consumed, it restores 100 HP to a single Pokémon.'),
('Energy Powder', 500.00, 'A very bitter medicinal powder. When consumed, it restores 60 HP to a single Pokémon.'),
('Energy Root', 1200.00, 'An extremely bitter medicinal root. When consumed, it restores 120 HP to a single Pokémon.'),
('Heal Powder', 300.00, 'A very bitter medicinal powder. When consumed, it heals all status conditions of a single Pokémon.'),
('Revival Herb', 2800.00, 'A terribly bitter medicinal herb. It revives a fainted Pokémon and fully restores its max HP.'),
('HP Up', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base HP of a single Pokémon.'),
('Protein', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base Attack stat of a single Pokémon.'),
('Iron', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base Defense stat of a single Pokémon.'),
('Calcium', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base Special Attack stat of a single Pokémon.'),
('Zinc', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base Special Defense stat of a single Pokémon.'),
('Carbos', 10000.00, 'A nutritious drink for Pokémon. When consumed, it raises the base Speed stat of a single Pokémon.'),
('PP Up', 10000.00, 'A medicine that slightly raises the max PP of a single selected move that has been learned by the target Pokémon.'),
('PP Max', 25000.00, 'A medicine that optimally raises the max PP of a single selected move that has been learned by the target Pokémon.'),
('Ether', 1200.00, 'This medicine can restore 10 PP to a single selected move that has been learned by a Pokémon.'),
('Max Ether', 2000.00, 'This medicine can fully restore the PP of a single selected move that has been learned by a Pokémon.'),
('Elixir', 3000.00, 'This medicine can restore 10 PP to each of the moves that have been learned by a Pokémon.'),
('Max Elixir', 4500.00, 'This medicine can fully restore the PP of all the moves that have been learned by a Pokémon.'),
('Fire Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It has a fiery orange heart.'),
('Water Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It is the clear color of a deep blue pool.'),
('Thunder Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It has a distinct thunderbolt pattern.'),
('Leaf Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It has an unmistakable leaf pattern.'),
('Moon Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It is as black as the night sky.'),
('Sun Stone', 3000.00, 'A peculiar stone that can make certain species of Pokémon evolve. It burns as red as the evening sun.'),
('Dusk Ball', 1000.00, 'A somewhat different Poké Ball that makes it easier to catch wild Pokémon at night or in dark places like caves.'),
('Quick Ball', 1000.00, 'A somewhat different Poké Ball that has a more successful catch rate if used at the start of a wild encounter.'),
('Timer Ball', 1000.00, 'A somewhat different Poké Ball that becomes progressively more effective the more turns that are taken in battle.');

-- ==========================================
-- 4. PC STORAGE & SHOP INVENTORY (50+ EACH)
-- ==========================================

-- STORAGES
INSERT INTO STORAGES (character_id) VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),
(41),(42),(43),(44),(45),(46),(47),(48),(49),(50),
(51),(52);

-- STORAGE_SLOTS 
INSERT INTO STORAGE_SLOTS (storage_id, pokemon_id) VALUES
(1, 1),   -- Ash -> Pikachu
(1, 2),   -- Ash -> Charizard
(2, 3),   -- Misty -> Starmie
(3, 4),   -- Brock -> Onix
(4, 5),   -- Cynthia -> Garchomp
(5, 6),   -- Leon -> Charizard
(1, 7),   -- Ash -> Bulbasaur
(1, 8),   -- Ash -> Squirtle
(1, 9),   -- Ash -> Lucario
(6, 10),  -- Gary -> Eevee
(7, 11),  -- Jessie -> Arbok
(7, 12),  -- Jessie -> Mimikyu
(8, 13),  -- James -> Weezing
(8, 14),  -- James -> Meowth
(12, 15), -- Serena -> Gardevoir
(9, 16),  -- Lance -> Dragonite
(9, 17),  -- Lance -> Gyarados
(10, 18), -- Steven -> Metagross
(10, 19), -- Steven -> Aggron
(11, 20), -- N -> Zoroark
(1, 21),  -- Ash -> Greninja
(12, 22), -- Serena -> Sylveon
(14, 23), -- Nemona -> Meowscarada
(15, 24), -- Red -> Snorlax
(15, 25), -- Red -> Lapras
(16, 26), -- Blue -> Alakazam
(16, 27), -- Blue -> Blastoise
(18, 28), -- Sabrina -> Alakazam
(20, 29), -- Giovanni -> Mewtwo
(21, 30), -- Gold -> Typhlosion
(22, 31), -- Silver -> Feraligatr
(22, 32), -- Silver -> Tyranitar
(24, 33), -- Morty -> Gengar
(25, 34), -- Jasmine -> Ampharos
(27, 35), -- Brendan -> Sceptile
(28, 36), -- May -> Blaziken
(29, 37), -- Wallace -> Swampert
(32, 38), -- Dawn -> Togekiss
(33, 39), -- Barry -> Empoleon
(33, 40), -- Barry -> Infernape
(4, 41),  -- Cynthia -> Torterra
(35, 42), -- Hilbert -> Samurott
(36, 43), -- Hilda -> Emboar
(36, 44), -- Hilda -> Serperior
(37, 45), -- Iris -> Hydreigon
(37, 46), -- Iris -> Volcarona
(41, 47), -- Diantha -> Gardevoir
(42, 48), -- Korrina -> Lucario
(44, 49), -- Gladion -> Umbreon
(45, 50), -- Kukui -> Decidueye
(47, 51), -- Gloria -> Corviknight
(48, 52), -- Hop -> Corviknight
(49, 53), -- Raihan -> Salamence
(51, 54), -- Arven -> Scizor
(52, 55); -- Penny -> Espeon

-- STOCK
INSERT INTO STOCK (shop_id, product_id, quantity, list_price) VALUES
(1, 1, 250, 200.00),
(1, 2, 180, 300.00),
(1, 3, 90, 700.00),
(1, 10, 120, 200.00),
(1, 14, 110, 200.00),
(1, 15, 100, 200.00),
(1, 19, 85, 400.00),
(2, 1, 500, 200.00),
(2, 5, 60, 3000.00),
(2, 6, 300, 800.00),
(2, 7, 400, 600.00),
(2, 8, 150, 1500.00),
(2, 13, 80, 2500.00),
(2, 30, 25, 10000.00),
(2, 31, 25, 10000.00),
(2, 32, 25, 10000.00),
(2, 42, 15, 3000.00),
(2, 43, 15, 3000.00),
(2, 44, 15, 3000.00),
(2, 45, 15, 3000.00),
(3, 26, 140, 500.00),
(3, 27, 90, 1200.00),
(3, 28, 160, 300.00),
(3, 29, 45, 2800.00),
(4, 3, 220, 700.00),
(4, 4, 75, 2000.00),
(4, 8, 140, 1500.00),
(4, 11, 200, 400.00),
(4, 22, 300, 200.00),
(4, 23, 250, 300.00),
(4, 24, 200, 350.00),
(4, 25, 150, 600.00),
(5, 1, 600, 200.00),
(5, 6, 350, 800.00),
(5, 7, 450, 600.00),
(5, 48, 180, 1000.00),
(5, 49, 220, 1000.00),
(5, 50, 160, 1000.00),
(6, 26, 110, 500.00),
(6, 27, 70, 1200.00),
(6, 28, 130, 300.00),
(6, 29, 35, 2800.00),
(7, 12, 20, 4800.00),
(7, 33, 30, 10000.00),
(7, 34, 30, 10000.00),
(7, 35, 30, 10000.00),
(7, 46, 12, 3000.00),
(7, 47, 12, 3000.00),
(8, 9, 40, 4000.00),
(8, 36, 18, 10000.00);


-- SALES 
INSERT INTO SALES (character_id) VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),
(41),(42),(43),(44),(45),(46),(47),(48),(49),(50);

-- SALES_LINE
INSERT INTO SALES_LINE (sale_id, product_id, quantity) VALUES
(1, 1, 10),
(1, 2, 5),
(2, 3, 6),
(3, 18, 3),
(4, 5, 15),
(4, 9, 5),
(5, 13, 12),
(6, 6, 20),
(6, 11, 10),
(7, 1, 5),
(8, 10, 4),
(9, 5, 10),
(10, 9, 10),
(10, 12, 5),
(11, 28, 8),
(12, 49, 15),
(13, 11, 6),
(14, 8, 12),
(15, 5, 20),
(15, 9, 10),
(16, 6, 25),
(17, 45, 2),
(18, 38, 5),
(19, 42, 2),
(20, 48, 30),
(21, 7, 15),
(22, 8, 10),
(23, 25, 12),
(24, 11, 8),
(25, 43, 1),
(26, 5, 8),
(27, 20, 10),
(28, 24, 12),
(29, 13, 10),
(30, 16, 6),
(31, 21, 8),
(32, 49, 10),
(33, 35, 3),
(34, 44, 2),
(35, 6, 15),
(36, 7, 12),
(37, 5, 10),
(38, 35, 4),
(39, 50, 10),
(40, 48, 12),
(41, 13, 15),
(42, 31, 3),
(43, 33, 2),
(44, 48, 15),
(45, 24, 10),
(46, 26, 20),
(47, 6, 20),
(48, 2, 10),
(49, 5, 12),
(50, 48, 10),
(1, 49, 5),
(4, 37, 2),
(10, 32, 4),
(14, 12, 3),
(20, 41, 5);

-- WAREHOUSE_ITEM
INSERT INTO WAREHOUSE_ITEMS (warehouse_id, product_id, quantity) VALUES
(1, 1, 15000),
(1, 2, 12000),
(1, 3, 8500),
(1, 4, 4000),
(1, 5, 2500),
(1, 6, 9000),
(1, 7, 11000),
(1, 10, 7500),
(1, 14, 6500),
(2, 6, 8000),
(2, 7, 9500),
(2, 8, 6000),
(2, 18, 5000),
(2, 19, 7000),
(2, 20, 5500),
(2, 21, 4200),
(2, 26, 4800),
(2, 27, 3200),
(3, 8, 7200),
(3, 11, 9000),
(3, 13, 4500),
(3, 22, 14000),
(3, 23, 12500),
(3, 24, 11000),
(3, 25, 8500),
(3, 42, 600),
(3, 43, 600),
(4, 7, 10500),
(4, 15, 6200),
(4, 16, 6100),
(4, 17, 5800),
(4, 28, 5400),
(4, 29, 2100),
(4, 48, 4900),
(4, 49, 5300),
(5, 9, 2800),
(5, 12, 1500),
(5, 30, 1800),
(5, 31, 1800),
(5, 32, 1800),
(5, 33, 1800),
(5, 34, 1800),
(5, 35, 1800),
(6, 5, 3400),
(6, 13, 4100),
(6, 36, 950),
(6, 37, 400),
(6, 38, 2200),
(6, 40, 1400),
(6, 50, 4700);

-- VENDOR_ORDERS
INSERT INTO VENDOR_ORDERS (vendor_id) VALUES
(1),(2),(3),(4),(5),(6),(1),(2),(3),(4),
(5),(6),(1),(2),(3),(4),(5),(6),(1),(2),
(3),(4),(5),(6),(1),(2),(3),(4),(5),(6),
(1),(2),(3),(4),(5),(6),(1),(2),(3),(4),
(5),(6),(1),(2),(3),(4),(5),(6),(1),(2);

-- VENDOR_ORDER_LINE
INSERT INTO VENDOR_ORDER_LINE (vendor_order_id, product_id, quantity) VALUES
(1, 1, 2000),
(2, 4, 500),
(3, 8, 1500),
(4, 9, 600),
(5, 7, 5000),
(6, 12, 300),
(7, 2, 3000),
(8, 18, 1200),
(9, 13, 1000),
(10, 11, 2000),
(11, 6, 4000),
(12, 30, 400),
(13, 3, 2500),
(14, 19, 1800),
(15, 5, 800),
(16, 28, 1500),
(17, 48, 2500),
(18, 31, 400),
(19, 10, 2200),
(20, 20, 1400),
(21, 38, 700),
(22, 29, 650),
(23, 49, 3000),
(24, 32, 400),
(25, 14, 2000),
(26, 21, 1100),
(27, 40, 500),
(28, 26, 1600),
(29, 50, 2200),
(30, 33, 400),
(31, 15, 1900),
(32, 42, 250),
(33, 36, 350),
(34, 27, 1100),
(35, 1, 6000),
(36, 34, 400),
(37, 16, 1800),
(38, 43, 250),
(39, 37, 150),
(40, 22, 4000),
(41, 6, 3500),
(42, 35, 400),
(43, 17, 1700),
(44, 44, 250),
(45, 39, 450),
(46, 23, 3500),
(47, 7, 4500),
(48, 46, 200),
(49, 5, 900),
(50, 45, 250),
(1, 6, 1000),
(4, 5, 750),
(5, 48, 1500),
(6, 47, 200),
(12, 12, 250);