do $$
begin

    drop table    if exists dwh.fact_purchases     cascade;
    drop sequence if exists dwh.seq_fact_purchases cascade;

    create sequence if not exists dwh.seq_fact_purchases;

    create table dwh.fact_purchases (
        id          bigint not null primary key default nextval('dwh.seq_fact_purchases'),
        time_id     bigint not null,
        product_id  bigint not null,
        category_id bigint not null,
        range_id    bigint not null,
        vendor_id   bigint not null,
        quantity    numeric(18, 4), -- количество
        amount      numeric(18, 2), -- на сумму
        date_add    timestamp not null default now()
    );

    alter sequence dwh.seq_fact_purchases owned by dwh.fact_purchases.id;
    alter table dwh.fact_purchases add foreign key (time_id)     references dwh.dim_time (id);
    alter table dwh.fact_purchases add foreign key (product_id)  references dwh.dim_products (id);
    alter table dwh.fact_purchases add foreign key (category_id) references dwh.dim_categories (id);
    alter table dwh.fact_purchases add foreign key (range_id)    references dwh.dim_ranges (id);
    alter table dwh.fact_purchases add foreign key (vendor_id)   references dwh.dim_vendors (id);

    comment on table dwh.fact_purchases is 'Закупки';

end $$