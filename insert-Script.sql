INSERT INTO genres VALUES (1, 'aaaa');
INSERT INTO genres VALUES (2, 'bbbb');
INSERT INTO genres VALUES (3, 'cccc');

INSERT INTO artists VALUES (1, 'a_1');
INSERT INTO artists VALUES (2, 'a_2');
INSERT INTO artists VALUES (3, 'a_3');
INSERT INTO artists VALUES (4, 'a_4 not one word');

INSERT INTO albums VALUES (1, 'name_1', '2019-07-14');
INSERT INTO albums VALUES (2, 'name_2', '2020-07-14');
INSERT INTO albums VALUES (3, 'name_3', '2018-07-14');

INSERT INTO tracks VALUES (1, 'track name_1', '00:03:05', 1);
INSERT INTO tracks VALUES (2, 'track name_2', '00:04:05', 2);
INSERT INTO tracks VALUES (3, 'track name_3', '00:05:05', 3);
INSERT INTO tracks VALUES (4, 'track name_4', '00:06:05', 3);
INSERT INTO tracks VALUES (5, 'track name_5', '00:07:05', 3);
INSERT INTO tracks VALUES (6, 'my track name_6', '00:01:05', 3);

INSERT INTO collections VALUES (1, 'collection_1', '2018-07-14');
INSERT INTO collections VALUES (2, 'collection_2', '2019-07-14');
INSERT INTO collections VALUES (3, 'collection_3', '2020-07-14');
INSERT INTO collections VALUES (4, 'collection_4', '2021-07-14');

INSERT INTO genresartists VALUES (1, 1);
INSERT INTO genresartists VALUES (2, 2);
INSERT INTO genresartists VALUES (3, 3);
INSERT INTO genresartists VALUES (3, 4);

INSERT INTO artistsalbums VALUES (1, 1);
INSERT INTO artistsalbums VALUES (2, 2);
INSERT INTO artistsalbums VALUES (3, 3);
INSERT INTO artistsalbums VALUES (3, 4);

INSERT INTO trackscollections VALUES (1, 1);
INSERT INTO trackscollections VALUES (2, 2);
INSERT INTO trackscollections VALUES (3, 3);
INSERT INTO trackscollections VALUES (4, 4);
INSERT INTO trackscollections VALUES (5, 4);
INSERT INTO trackscollections VALUES (6, 4);