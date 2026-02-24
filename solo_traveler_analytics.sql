DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS travelers;


CREATE TABLE travelers (
    traveler_id   INT          NOT NULL,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL,
    join_date     DATE         NOT NULL,
    PRIMARY KEY (traveler_id)
);


CREATE TABLE trips (
    trip_id       INT            NOT NULL,
    traveler_id   INT            NOT NULL,
    destination   VARCHAR(100)   NOT NULL,
    cost          DECIMAL(10, 2) NOT NULL,
    trip_date     DATE           NOT NULL,
    status        VARCHAR(20)    NOT NULL,
    PRIMARY KEY (trip_id),
    FOREIGN KEY (traveler_id) REFERENCES travelers (traveler_id)
);


CREATE TABLE reviews (
    review_id    INT          NOT NULL,
    trip_id      INT          NOT NULL,
    rating       INT          NOT NULL,
    review_text  VARCHAR(500) NOT NULL,
    PRIMARY KEY (review_id),
    FOREIGN KEY (trip_id) REFERENCES trips (trip_id)
);


INSERT INTO travelers (traveler_id, full_name, email, join_date) VALUES
(1,  'Aisha Rahman',      'aisha.r@wandermail.com',    '2023-01-15'),
(2,  'Carlos Mendez',     'c.mendez@roamhub.com',      '2023-02-20'),
(3,  'Sophie Laurent',    'sophie.l@travelnet.fr',     '2023-03-05'),
(4,  'Kenji Yamamoto',    'kenji.y@nomadbox.jp',       '2023-03-22'),
(5,  'Priya Nair',        'priya.n@solotrip.in',       '2023-04-10'),
(6,  'Liam O''Brien',     'liam.ob@backpacker.ie',     '2023-05-01'),
(7,  'Fatima Al-Sayed',   'fatima.as@globetrek.ae',    '2023-05-18'),
(8,  'Lucas Oliveira',    'lucas.o@wander.br',         '2023-06-07'),
(9,  'Nadia Kowalski',    'nadia.k@roam.pl',           '2023-06-25'),
(10, 'Ethan Brooks',      'ethan.b@solofly.us',        '2023-07-14'),
(11, 'Yuki Tanaka',       'yuki.t@nomadlife.jp',       '2023-08-03'),
(12, 'Amara Diallo',      'amara.d@voyager.sn',        '2023-08-21'),
(13, 'Marco Rossi',       'marco.r@itinerary.it',      '2023-09-09'),
(14, 'Elena Popescu',     'elena.p@wander.ro',         '2023-09-27'),
(15, 'Omar Hassan',       'omar.h@explorer.sa',        '2023-10-15'),
(16, 'Zara Singh',        'zara.s@newjoiner.in',       '2024-01-10'),
(17, 'Tom Whitfield',     'tom.w@dormant.co.uk',       '2024-02-14'),
(18, 'Mei Lin',           'mei.l@inactive.cn',         '2024-03-01');


INSERT INTO trips (trip_id, traveler_id, destination, cost, trip_date, status) VALUES
(1,  1,  'Bali, Indonesia',      1200.00, '2023-04-10', 'Completed'),
(2,  1,  'Kyoto, Japan',         1850.00, '2023-09-15', 'Completed'),
(3,  2,  'Machu Picchu, Peru',   2100.00, '2023-06-20', 'Completed'),
(4,  2,  'Santorini, Greece',    1650.00, '2024-01-05', 'Booked'),
(5,  3,  'Bali, Indonesia',       980.00, '2023-07-12', 'Completed'),
(6,  3,  'Kyoto, Japan',         1700.00, '2023-11-20', 'Cancelled'),
(7,  4,  'Machu Picchu, Peru',   2250.00, '2023-08-08', 'Completed'),
(8,  4,  'Santorini, Greece',    1900.00, '2024-02-14', 'Completed'),
(9,  5,  'Bali, Indonesia',      1100.00, '2023-09-01', 'Completed'),
(10, 5,  'Patagonia, Argentina', 3200.00, '2024-03-10', 'Booked'),
(11, 6,  'Kyoto, Japan',         1600.00, '2023-10-05', 'Completed'),
(12, 7,  'Santorini, Greece',    2050.00, '2023-10-22', 'Completed'),
(13, 8,  'Patagonia, Argentina', 2900.00, '2023-11-08', 'Completed'),
(14, 9,  'Bali, Indonesia',       870.00, '2023-12-01', 'Cancelled'),
(15, 10, 'Kyoto, Japan',         1950.00, '2024-01-18', 'Completed'),
(16, 11, 'Machu Picchu, Peru',   2400.00, '2024-02-05', 'Completed'),
(17, 12, 'Santorini, Greece',    1750.00, '2024-02-22', 'Completed'),
(18, 13, 'Patagonia, Argentina', 3100.00, '2024-03-15', 'Booked'),
(19, 14, 'Bali, Indonesia',      1050.00, '2024-03-22', 'Completed'),
(20, 15, 'Kyoto, Japan',         1800.00, '2024-04-01', 'Booked');


INSERT INTO reviews (review_id, trip_id, rating, review_text) VALUES
(1,  1,  5, 'Bali was an absolute dream. The temples, the rice fields — pure magic!'),
(2,  2,  5, 'Kyoto in autumn is incomparable. Every street felt like a painting.'),
(3,  3,  4, 'Machu Picchu left me speechless. The altitude hike was tough but worth it.'),
(4,  4,  3, 'Santorini is beautiful but extremely crowded in peak season.'),
(5,  5,  4, 'Loved the local warung food. Much more authentic than I expected.'),
(6,  6,  2, 'Trip got cancelled last minute due to a typhoon warning. Very disappointing.'),
(7,  7,  5, 'The Inca Trail was the greatest physical challenge of my life — and the best.'),
(8,  8,  5, 'Sunset from Oia was ethereal. The caldera views are genuinely life-changing.'),
(9,  9,  4, 'Great value for money. The beach clubs in Seminyak are excellent.'),
(10, 10, 3, 'Patagonia is raw and wild, but the logistics were quite stressful to sort.'),
(11, 11, 5, 'A perfectly curated ryokan experience. Felt like stepping back in time.'),
(12, 12, 4, 'Wonderful food and scenery. The ferry to Thirassia was a highlight.'),
(13, 13, 5, 'Torres del Paine was breathtaking. Wildlife sightings every single day!'),
(14, 14, 1, 'Cancelled trip, lost my deposit. The platform needs better refund policies.'),
(15, 15, 4, 'Fushimi Inari at dawn with no tourists is a spiritual experience.'),
(16, 16, 5, 'Absolutely humbling. Standing at the Sun Gate brought tears to my eyes.'),
(17, 17, 4, 'The white-washed buildings against the Aegean Sea — truly stunning.');


SELECT
    destination,
    COUNT(trip_id)         AS total_trips,
    SUM(cost)              AS total_revenue,
    AVG(cost)              AS avg_trip_cost
FROM trips
GROUP BY destination
ORDER BY total_revenue DESC;


SELECT
    t.full_name       AS traveler_name,
    tr.destination,
    r.rating,
    r.review_text
FROM reviews    AS r
INNER JOIN trips     AS tr ON r.trip_id     = tr.trip_id
INNER JOIN travelers AS t  ON tr.traveler_id = t.traveler_id
WHERE r.rating = 5
ORDER BY t.full_name;


SELECT
    t.full_name,
    SUM(tr.cost) AS total_spending
FROM travelers AS t
INNER JOIN trips AS tr ON t.traveler_id = tr.traveler_id
GROUP BY t.traveler_id, t.full_name
HAVING SUM(tr.cost) > (
    SELECT AVG(cost) FROM trips
)
ORDER BY total_spending DESC;


SELECT
    t.full_name,
    t.email,
    t.join_date
FROM travelers AS t
LEFT JOIN trips AS tr ON t.traveler_id = tr.traveler_id
WHERE tr.trip_id IS NULL
ORDER BY t.join_date;


SELECT
    tr.destination,
    COUNT(tr.trip_id)  AS completed_trips,
    SUM(tr.cost)       AS confirmed_revenue,
    AVG(r.rating)      AS avg_rating
FROM trips AS tr
INNER JOIN reviews AS r ON tr.trip_id = r.trip_id
WHERE tr.status = 'Completed'
GROUP BY tr.destination
HAVING SUM(tr.cost) > 2000
ORDER BY confirmed_revenue DESC;
