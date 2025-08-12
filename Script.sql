create table if not exists Genres (
	genre_id serial primary key,
	genre_name varchar(100) not null
);

create table if not exists Artists (
	artist_id serial primary key,
	artist_name varchar(100) not null
);

create table if not exists Albums (
	album_id serial primary key,
	album_name varchar(100) not null,
	release_date date not null
);

create table if not exists Tracks (
	track_id serial primary key,
	track_name varchar(100) not null,
	duration time not null,
	album_id integer not null references Albums(album_id)
);

create table if not exists Collections (
	collection_id serial primary key,
	collection_name varchar(100) not null,
	collection_release_date date not null
);

create table if not exists GenresArtists (
	genre_id integer references Genres(genre_id),
	artist_id integer references Artists(artist_id),
	constraint pk primary key (genre_id, artist_id)
);

create table if not exists ArtistsAlbums (
	album_id integer references Albums(album_id),
	artist_id integer references Artists(artist_id),
	constraint pk2 primary key (album_id, artist_id)
);

create table if not exists TracksCollections (
	track_id integer references Tracks(track_id),
	collection_id integer references Collections(collection_id),
	constraint pk3 primary key (track_id, collection_id)
);