CREATE TABLE company_info (
    company_info_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    founded_at DATE NOT NULL,
    headquarters_city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    mission TEXT NOT NULL,
    vision TEXT NOT NULL,
    website VARCHAR(200) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    email VARCHAR(200) NOT NULL
);

CREATE TABLE product_category (
    product_category_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT NOT NULL
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_category_id INT NOT NULL REFERENCES product_category(product_category_id),
    name VARCHAR(200) NOT NULL,
    code VARCHAR(100) NOT NULL UNIQUE,
    watt NUMERIC(8,2) NOT NULL,
    lumen INT NOT NULL,
    cct VARCHAR(20) NOT NULL,
    cri VARCHAR(20) NOT NULL,
    ip_rating VARCHAR(20) NOT NULL,
    body_material VARCHAR(200) NOT NULL,
    warranty_months INT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock_quantity INT NOT NULL,
    mounting_type VARCHAR(100) NOT NULL,
    application_areas TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE chat_history_item (
    chat_history_item_id BIGSERIAL PRIMARY KEY,
    conversation_id VARCHAR(64) NOT NULL,
    mode VARCHAR(50) NOT NULL,
    role VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL
);

CREATE TABLE ai_model_configuration (
    ai_model_configuration_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    model_name VARCHAR(100) NOT NULL,
    provider VARCHAR(50) NOT NULL,
    model_type VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE json_knowledge_item (
    json_knowledge_item_id SERIAL PRIMARY KEY,
    source VARCHAR(100) NOT NULL,
    key VARCHAR(200) NOT NULL,
    json_payload TEXT NOT NULL
);

CREATE TABLE file_knowledge_item (
    file_knowledge_item_id SERIAL PRIMARY KEY,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    description TEXT NOT NULL
);

CREATE INDEX ix_chat_history_conversation ON chat_history_item(conversation_id);
CREATE INDEX ix_ai_model_type_active ON ai_model_configuration(model_type, is_active);



INSERT INTO company_info
(name, founded_at, headquarters_city, country, description, mission, vision, website, phone, email)
VALUES
('Lumos Lighting', '2012-03-15', 'Istanbul', 'Türkiye',
 'Lumos Lighting, mimari ve endüstriyel aydınlatma çözümleri sunan bir armatür üreticisidir.',
 'Müşterilerimize yüksek verimli, uzun ömürlü ve estetik aydınlatma çözümleri sunmak.',
 'Bölgesel lider aydınlatma markası olarak sürdürülebilir ve insan odaklı projelere imza atmak.',
 'https://www.lumos-lighting.test',
 '+90 212 555 00 00',
 'info@lumos-lighting.test');


INSERT INTO product_category(name, code, description) VALUES ('Linear LED', 'LINEAR', 'Lineer ofis ve genel aydınlatma armatürleri');

INSERT INTO product_category(name, code, description) VALUES ('Pendant', 'PENDANT', 'Dekoratif sarkıt armatürler');

INSERT INTO product_category(name, code, description) VALUES ('Spotlight', 'SPOT', 'Ray ve sabit spot aydınlatma ürünleri');

INSERT INTO product_category(name, code, description) VALUES ('Wallwasher', 'WALL', 'Duvar yıkama ve vurgulama armatürleri');

INSERT INTO product_category(name, code, description) VALUES ('Highbay', 'HIGHBAY', 'Endüstriyel yüksek tavan çözümleri');

INSERT INTO product_category(name, code, description) VALUES ('Outdoor', 'OUTDOOR', 'Bahçe, cephe ve dış mekan armatürleri');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 30W 6500K', 'LL-PENDANT-030-6500', 30, 3000, '6500K', '80', 'IP66', 'Alüminyum enjeksiyon', 60, 76.27, 117, 'Ray montaj', 'Cephe aydınlatma', 'Lumos Pendant 30W 6500K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 30W 6500K', 'LL-WALL-030-6500', 30, 3000, '6500K', '80', 'IP44', 'Çelik gövde', 36, 88.28, 114, 'Zemin', 'Cephe aydınlatma', 'Lumos Wallwasher 30W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 50W 4000K', 'LL-WALL-050-4000', 50, 4000, '4000K', '80', 'IP20', 'Alüminyum enjeksiyon', 72, 135.95, 24, 'Direk üstü', 'Ofis, toplantı odası', 'Lumos Wallwasher 50W 4000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 150W 4000K', 'LL-OUTDOOR-150-4000', 150, 18000, '4000K', '80', 'IP66', 'Alüminyum enjeksiyon', 60, 448.74, 20, 'Sıva altı', 'Cephe aydınlatma', 'Lumos Outdoor 150W 4000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 18W 3000K', 'LL-WALL-018-3000', 18, 2160, '3000K', '80', 'IP20', 'Çelik gövde', 60, 54.24, 14, 'Direk üstü', 'Otopark', 'Lumos Wallwasher 18W 3000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 18W 6500K', 'LL-SPOT-018-6500', 18, 1800, '6500K', '80', 'IP44', 'Alüminyum enjeksiyon', 72, 49.52, 92, 'Direk üstü', 'Depo, lojistik', 'Lumos Spotlight 18W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 80W 3000K', 'LL-OUTDOOR-080-3000', 80, 8800, '3000K', '80', 'IP40', 'Alüminyum ekstrüzyon', 60, 277.35, 82, 'Duvar', 'Otopark', 'Lumos Outdoor 80W 3000K profesyonel projeler için tasarlanmış, IP40 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 40W 3000K', 'LL-OUTDOOR-040-3000', 40, 4800, '3000K', '90', 'IP66', 'Alüminyum enjeksiyon', 72, 142.21, 70, 'Ray montaj', 'Cephe aydınlatma', 'Lumos Outdoor 40W 3000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 18W 6500K', 'LL-WALL-018-6500', 18, 1440, '6500K', '90', 'IP44', 'Alüminyum ekstrüzyon', 60, 69.7, 78, 'Sıva altı', 'Depo, lojistik', 'Lumos Wallwasher 18W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 36W 3000K', 'LL-SPOT-036-3000', 36, 3600, '3000K', '90', 'IP40', 'Alüminyum ekstrüzyon', 36, 156.64, 48, 'Direk üstü', 'Mağaza, showroom', 'Lumos Spotlight 36W 3000K profesyonel projeler için tasarlanmış, IP40 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 36W 3000K', 'LL-WALL-036-3000', 36, 3960, '3000K', '80', 'IP20', 'Polikarbonat gövde', 36, 114.06, 18, 'Sıva üstü', 'Peyzaj ve bahçe', 'Lumos Wallwasher 36W 3000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 24W 3000K', 'LL-SPOT-024-3000', 24, 2640, '3000K', '90', 'IP67', 'Alüminyum enjeksiyon', 36, 79.83, 112, 'Zemin', 'Mağaza, showroom', 'Lumos Spotlight 24W 3000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 50W 6500K', 'LL-LINEAR-050-6500', 50, 5500, '6500K', '80', 'IP20', 'Polikarbonat gövde', 60, 162.82, 119, 'Zemin', 'Cephe aydınlatma', 'Lumos Linear LED 50W 6500K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 150W 3000K', 'LL-PENDANT-150-3000', 150, 18000, '3000K', '90', 'IP65', 'Polikarbonat gövde', 72, 550.95, 18, 'Sarkıt', 'Otopark', 'Lumos Pendant 150W 3000K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 80W 6500K', 'LL-OUTDOOR-080-6500', 80, 9600, '6500K', '80', 'IP66', 'Çelik gövde', 60, 241.69, 40, 'Sıva altı', 'Peyzaj ve bahçe', 'Lumos Outdoor 80W 6500K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 150W 6500K', 'LL-LINEAR-150-6500', 150, 18000, '6500K', '80', 'IP40', 'Çelik gövde', 72, 503.8, 20, 'Duvar', 'Depo, lojistik', 'Lumos Linear LED 150W 6500K profesyonel projeler için tasarlanmış, IP40 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 100W 4000K', 'LL-SPOT-100-4000', 100, 9000, '4000K', '80', 'IP65', 'Polikarbonat gövde', 60, 271.79, 114, 'Sarkıt', 'Mağaza, showroom', 'Lumos Spotlight 100W 4000K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 100W 4000K', 'LL-PENDANT-100-4000', 100, 11000, '4000K', '90', 'IP65', 'Polikarbonat gövde', 36, 400.83, 99, 'Sarkıt', 'Cephe aydınlatma', 'Lumos Pendant 100W 4000K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 30W 6500K', 'LL-HIGHBAY-030-6500', 30, 2400, '6500K', '80', 'IP65', 'Çelik gövde', 72, 94.91, 22, 'Ray montaj', 'Mağaza, showroom', 'Lumos Highbay 30W 6500K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 30W 4000K', 'LL-WALL-030-4000', 30, 3000, '4000K', '90', 'IP67', 'Alüminyum enjeksiyon', 36, 103.24, 63, 'Direk üstü', 'Depo, lojistik', 'Lumos Wallwasher 30W 4000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 24W 4000K', 'LL-LINEAR-024-4000', 24, 2880, '4000K', '90', 'IP40', 'Alüminyum ekstrüzyon', 72, 94.25, 75, 'Sıva üstü', 'Cephe aydınlatma', 'Lumos Linear LED 24W 4000K profesyonel projeler için tasarlanmış, IP40 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 30W 4000K', 'LL-WALL-030-4000', 30, 3300, '4000K', '90', 'IP66', 'Alüminyum ekstrüzyon', 60, 86.38, 56, 'Zemin', 'Cephe aydınlatma', 'Lumos Wallwasher 30W 4000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 80W 3000K', 'LL-PENDANT-080-3000', 80, 9600, '3000K', '80', 'IP66', 'Alüminyum enjeksiyon', 60, 201.44, 12, 'Zemin', 'Otopark', 'Lumos Pendant 80W 3000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 18W 4000K', 'LL-SPOT-018-4000', 18, 1800, '4000K', '80', 'IP66', 'Polikarbonat gövde', 60, 52.97, 71, 'Sıva üstü', 'Ofis, toplantı odası', 'Lumos Spotlight 18W 4000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 18W 4000K', 'LL-OUTDOOR-018-4000', 18, 1440, '4000K', '90', 'IP44', 'Polikarbonat gövde', 72, 51.04, 55, 'Zemin', 'Ofis, toplantı odası', 'Lumos Outdoor 18W 4000K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 40W 6500K', 'LL-SPOT-040-6500', 40, 3600, '6500K', '90', 'IP20', 'Polikarbonat gövde', 36, 128.86, 14, 'Ray montaj', 'Ofis, toplantı odası', 'Lumos Spotlight 40W 6500K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 100W 4000K', 'LL-LINEAR-100-4000', 100, 8000, '4000K', '80', 'IP44', 'Polikarbonat gövde', 36, 255.35, 28, 'Sıva altı', 'Mağaza, showroom', 'Lumos Linear LED 100W 4000K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 18W 3000K', 'LL-PENDANT-018-3000', 18, 2160, '3000K', '90', 'IP66', 'Alüminyum ekstrüzyon', 60, 69.47, 98, 'Sıva üstü', 'Mağaza, showroom', 'Lumos Pendant 18W 3000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 24W 6500K', 'LL-HIGHBAY-024-6500', 24, 2640, '6500K', '80', 'IP20', 'Alüminyum enjeksiyon', 36, 88.13, 34, 'Sıva üstü', 'Peyzaj ve bahçe', 'Lumos Highbay 24W 6500K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 12W 3000K', 'LL-SPOT-012-3000', 12, 1440, '3000K', '90', 'IP67', 'Polikarbonat gövde', 60, 38.18, 67, 'Sıva üstü', 'Mağaza, showroom', 'Lumos Spotlight 12W 3000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 36W 6500K', 'LL-SPOT-036-6500', 36, 3600, '6500K', '80', 'IP44', 'Alüminyum ekstrüzyon', 72, 119.82, 112, 'Sarkıt', 'Ofis, toplantı odası', 'Lumos Spotlight 36W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 50W 3000K', 'LL-PENDANT-050-3000', 50, 5000, '3000K', '80', 'IP44', 'Çelik gövde', 72, 180.95, 95, 'Sıva altı', 'Ofis, toplantı odası', 'Lumos Pendant 50W 3000K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 80W 4000K', 'LL-WALL-080-4000', 80, 7200, '4000K', '90', 'IP65', 'Alüminyum ekstrüzyon', 72, 226.9, 111, 'Zemin', 'Depo, lojistik', 'Lumos Wallwasher 80W 4000K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 40W 4000K', 'LL-LINEAR-040-4000', 40, 3200, '4000K', '90', 'IP20', 'Polikarbonat gövde', 36, 123.65, 71, 'Ray montaj', 'Otopark', 'Lumos Linear LED 40W 4000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 50W 6500K', 'LL-HIGHBAY-050-6500', 50, 4500, '6500K', '80', 'IP20', 'Alüminyum ekstrüzyon', 36, 135.07, 53, 'Sıva üstü', 'Cephe aydınlatma', 'Lumos Highbay 50W 6500K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 36W 4000K', 'LL-PENDANT-036-4000', 36, 4320, '4000K', '80', 'IP66', 'Alüminyum enjeksiyon', 60, 113.8, 115, 'Sarkıt', 'Cephe aydınlatma', 'Lumos Pendant 36W 4000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 24W 6500K', 'LL-LINEAR-024-6500', 24, 2400, '6500K', '90', 'IP44', 'Çelik gövde', 60, 71.83, 75, 'Duvar', 'Cephe aydınlatma', 'Lumos Linear LED 24W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'WALL'), 'Lumos Wallwasher 80W 6500K', 'LL-WALL-080-6500', 80, 6400, '6500K', '80', 'IP66', 'Polikarbonat gövde', 72, 212.07, 38, 'Direk üstü', 'Peyzaj ve bahçe', 'Lumos Wallwasher 80W 6500K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 18W 6500K', 'LL-HIGHBAY-018-6500', 18, 1440, '6500K', '80', 'IP44', 'Çelik gövde', 72, 51.57, 15, 'Sarkıt', 'Otopark', 'Lumos Highbay 18W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 24W 6500K', 'LL-SPOT-024-6500', 24, 2640, '6500K', '80', 'IP44', 'Alüminyum ekstrüzyon', 72, 61.39, 52, 'Sarkıt', 'Peyzaj ve bahçe', 'Lumos Spotlight 24W 6500K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 18W 4000K', 'LL-LINEAR-018-4000', 18, 1440, '4000K', '90', 'IP67', 'Alüminyum enjeksiyon', 72, 55.9, 7, 'Ray montaj', 'Depo, lojistik', 'Lumos Linear LED 18W 4000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'SPOT'), 'Lumos Spotlight 100W 3000K', 'LL-SPOT-100-3000', 100, 9000, '3000K', '90', 'IP44', 'Alüminyum enjeksiyon', 36, 443.39, 91, 'Zemin', 'Otopark', 'Lumos Spotlight 100W 3000K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 100W 4000K', 'LL-LINEAR-100-4000', 100, 10000, '4000K', '80', 'IP20', 'Polikarbonat gövde', 72, 358.64, 80, 'Sıva üstü', 'Peyzaj ve bahçe', 'Lumos Linear LED 100W 4000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, polikarbonat gövde gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'LINEAR'), 'Lumos Linear LED 50W 3000K', 'LL-LINEAR-050-3000', 50, 4500, '3000K', '80', 'IP65', 'Alüminyum enjeksiyon', 36, 153.53, 23, 'Direk üstü', 'Otopark', 'Lumos Linear LED 50W 3000K profesyonel projeler için tasarlanmış, IP65 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 80W 6500K', 'LL-HIGHBAY-080-6500', 80, 8000, '6500K', '80', 'IP40', 'Alüminyum ekstrüzyon', 60, 234.35, 57, 'Sıva üstü', 'Ofis, toplantı odası', 'Lumos Highbay 80W 6500K profesyonel projeler için tasarlanmış, IP40 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'PENDANT'), 'Lumos Pendant 30W 3000K', 'LL-PENDANT-030-3000', 30, 2700, '3000K', '80', 'IP20', 'Alüminyum enjeksiyon', 60, 88.98, 31, 'Duvar', 'Depo, lojistik', 'Lumos Pendant 30W 3000K profesyonel projeler için tasarlanmış, IP20 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 36W 4000K', 'LL-OUTDOOR-036-4000', 36, 3600, '4000K', '80', 'IP66', 'Alüminyum enjeksiyon', 72, 159.67, 77, 'Ray montaj', 'Peyzaj ve bahçe', 'Lumos Outdoor 36W 4000K profesyonel projeler için tasarlanmış, IP66 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 80W 3000K', 'LL-HIGHBAY-080-3000', 80, 8000, '3000K', '80', 'IP67', 'Alüminyum ekstrüzyon', 60, 273.41, 30, 'Sıva altı', 'Ofis, toplantı odası', 'Lumos Highbay 80W 3000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, alüminyum ekstrüzyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'OUTDOOR'), 'Lumos Outdoor 18W 4000K', 'LL-OUTDOOR-018-4000', 18, 1620, '4000K', '90', 'IP44', 'Alüminyum enjeksiyon', 36, 60.74, 49, 'Sarkıt', 'Depo, lojistik', 'Lumos Outdoor 18W 4000K profesyonel projeler için tasarlanmış, IP44 koruma sınıfına sahip, alüminyum enjeksiyon gövdeli LED armatürdür.');

INSERT INTO product (product_category_id, name, code, watt, lumen, cct, cri, ip_rating, body_material, warranty_months, price, stock_quantity, mounting_type, application_areas, description)
VALUES ((SELECT product_category_id FROM product_category WHERE code = 'HIGHBAY'), 'Lumos Highbay 80W 3000K', 'LL-HIGHBAY-080-3000', 80, 6400, '3000K', '80', 'IP67', 'Çelik gövde', 36, 256.08, 6, 'Direk üstü', 'Ofis, toplantı odası', 'Lumos Highbay 80W 3000K profesyonel projeler için tasarlanmış, IP67 koruma sınıfına sahip, çelik gövde gövdeli LED armatürdür.');


INSERT INTO ai_model_configuration(name, model_name, provider, model_type, is_active)
VALUES
('Primary Chat Model', 'gemma3:4b', 'ollama', 'chat', TRUE),
('Secondary Chat Model', 'llama3.2:3b', 'ollama', 'chat', FALSE),
('Embedding Model', 'nomic-embed-text', 'ollama', 'embedding', TRUE),
('Vision Model', 'llava-phi3', 'ollama', 'vision', TRUE);
