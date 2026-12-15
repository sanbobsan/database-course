do $$
begin

    begin
        drop table if exists dwh.fact_personnel cascade;
        drop sequence if exists dwh.seq_fact_personnel cascade;
    exception when others then
        raise notice 'Ошибка при удалении объектов: %', sqlerrm;
        raise;
    end;

    begin
        create sequence if not exists dwh.seq_fact_personnel;
        create table dwh.fact_personnel (
            id           bigint not null primary key default nextval('dwh.seq_fact_personnel'),
            time_id      bigint not null,
            personnel_id bigint not null,
            shifts_count integer not null default 0, -- количество смен
            hours_total  numeric(10, 2) not null default 0, -- суммарные часы
            salary_total numeric(10, 2) not null default 0, -- зарплата
            date_add     timestamp not null default now()
        );
        alter sequence dwh.seq_fact_personnel owned by dwh.fact_personnel.id;
        comment on table dwh.fact_personnel is 'Персонал';
    exception when others then
        raise notice 'Ошибка при создании таблицы: %', sqlerrm;
        raise;
    end;

    begin
        alter table dwh.fact_personnel add foreign key (time_id) references dwh.dim_time (id);
        alter table dwh.fact_personnel add foreign key (personnel_id) references dwh.dim_employees (id);
    exception when others then
        raise notice 'Ошибка при создании внешних ключей: %', sqlerrm;
        raise;
    end;

end $$;