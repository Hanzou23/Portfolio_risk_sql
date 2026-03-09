 --Create tables
 
 create table prices(
	price_date date not null,
	ticker varchar(20) not null,
	open numeric(18,6),
	high numeric(18,6),
	low numeric(18,6),
	close numeric(18,6),
	adj_close numeric(18,6),
	volume bigint,
	primary key (price_date, ticker)
);


select column_name, data_type
from information_schema.columns
where table_name = 'prices'
order by ordinal_position

create table positions(
	position_id serial primary key,
	as_of_date date not null,
	ticker varchar(20) not null,
	quantity numeric(18,4) not null,
	avg_cost numeric(18,6),
	asset_type varchar(20)
);