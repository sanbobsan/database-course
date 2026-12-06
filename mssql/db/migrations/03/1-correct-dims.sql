
-- Компании
create sequence if not exists dwh.seq_dim_organizations;

create table if not exists dwh.dim_organizations (
    id bigint primary key default nextval('dwh.seq_dim_organizations'),
    external_id bigint not null unique,
    name varchar(255),
    date_add timestamp not null default now()
);

alter sequence dwh.seq_dim_organizations owned by dwh.dim_organizations.id;

insert into dwh.dim_organizations (external_id, name)
values (6, 'ИП Лукьянова Анастасия Игоревна')
on conflict (external_id) do update
set name = excluded.name;

-- Склады
create sequence if not exists dwh.seq_dim_storages;

create table if not exists dwh.dim_storages (
    id bigint primary key default nextval('dwh.seq_dim_storages'),
    external_id bigint not null unique,
    name varchar(255),
    date_add timestamp not null default now()
);

alter sequence dwh.seq_dim_storages owned by dwh.dim_storages.id;

insert into dwh.dim_storages (external_id, name)
values (41, 'Склад')
on conflict (external_id) do update
set name = excluded.name;


drop table if exists dwh.dim_ranges cascade;
drop sequence if exists dwh.seq_dim_ranges cascade;
create sequence dwh.seq_dim_ranges;

create table dwh.dim_ranges (
    id bigint primary key default nextval('dwh.seq_dim_ranges'),
    external_id bigint not null unique,
    name varchar(255),
    factor float,
    base_size_id bigint,
    base_name varchar(255),
    group_base_id bigint,
    group_name varchar(255),
    date_add timestamp not null default now()
);

alter sequence dwh.seq_dim_ranges owned by dwh.dim_ranges.id;

insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (1,'порция',1.000,642,'Единица',7,'Экономические единицы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (7,'мл',1.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (12,'Бут.330мл',330.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (15,'150г',150.000,163,'Грамм',4,'Единицы массы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (18,'30г',30.000,163,'Грамм',4,'Единицы массы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (39,'литр',1000.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (41,'50 г',50.000,163,'Грамм',4,'Единицы массы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (42,'кг',1000.000,163,'Грамм',4,'Единицы массы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (68,'Упаковка 100 шт.',100.000,796,'Штука',7,'Экономические единицы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (69,'1шт',1.000,796,'Штука',7,'Экономические единицы');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (72,'Бут 1,25',1250.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (73,'Бут 2л',2000.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (74,'Бут 1,75 л',1075.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (75,'Бут. 1 л',1000.000,111,'Миллилитр',3,'Единицы объема');
insert into dwh.dim_ranges (external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (77,'Бут. 450 мл',1.000,111,'Миллилитр',3,'Единицы объема');