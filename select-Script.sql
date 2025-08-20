select track_name, duration from tracks
where duration = (select max(duration) from tracks);

select track_name, duration from tracks
where duration >= '00:03:30';

select collection_name, collection_release_date from collections
where collection_release_date between '2018-01-01' and '2020-12-31';

select artist_name from artists
where artist_name not like '% %';

select track_name from tracks
where track_name ilike 'my %' or track_name ilike '% my' or track_name ilike 'my' or track_name ilike '% my %';

select g.genre_name n, COUNT(ga.artist_id) FROM genres g
join genresartists ga on g.genre_id = ga.genre_id
group by n;

select count(t.track_name) from albums a
join tracks t on a.album_id = t.album_id
where release_date between '2019-01-01' and '2020-12-31';

select album_name, avg(t.duration) from albums a
join tracks t on a.album_id = t.album_id
group by album_name;

select a.artist_name from artists a
where a.artist_name not in (
	select a.artist_name from artists a
	join artistsalbums aa on aa.artist_id = a.artist_id
	join albums al on aa.album_id = al.album_id
	where release_date between '2019-01-01' and '2020-12-31'
);

select collection_name from collections c
join trackscollections tc on c.collection_id = tc.collection_id
join tracks t on tc.track_id = t.track_id
join albums a on t.album_id = a.album_id
join artistsalbums aa on aa.album_id = a.album_id
join artists ar on ar.artist_id = aa.artist_id
where artist_name like 'a_4 not one word'
group by c.collection_name;