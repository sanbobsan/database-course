do $$
begin

    begin
        drop table if exists dwh.fact_sales cascade;
        drop sequence if exists dwh.seq_fact_sales cascade;
    exception when others then
        raise notice 'Ошибка при удалении объектов: %', sqlerrm;
        raise;
    end;

    begin
        create sequence if not exists dwh.seq_fact_sales;
        create table dwh.fact_sales (
            id              bigint not null primary key default nextval('dwh.seq_fact_sales'),
            time_id         bigint not null,
            organization_id bigint not null,
            storage_id      bigint not null,
            product_id      bigint not null,
            category_id     bigint not null,
            range_id        bigint not null,
            quantity        numeric(18, 4) not null default 0, -- количество
            amount          numeric(18, 2) not null default 0, -- на сумму
            date_add        timestamp not null default now()
        );
        alter sequence dwh.seq_fact_sales owned by dwh.fact_sales.id;
        comment on table dwh.fact_sales is 'Продажи';
    exception when others then
        raise notice 'Ошибка при создании таблицы: %', sqlerrm;
        raise;
    end;

    begin
        alter table dwh.fact_sales add foreign key (time_id) references dwh.dim_time (id);
        alter table dwh.fact_sales add foreign key (organization_id) references dwh.dim_organizations (id);
        alter table dwh.fact_sales add foreign key (storage_id) references dwh.dim_storages (id);
        alter table dwh.fact_sales add foreign key (product_id) references dwh.dim_products (id);
        alter table dwh.fact_sales add foreign key (category_id) references dwh.dim_categories (id);
        alter table dwh.fact_sales add foreign key (range_id) references dwh.dim_ranges (id);
    exception when others then
        raise notice 'Ошибка при создании внешних ключей: %', sqlerrm;
        raise;
    end;

end $$