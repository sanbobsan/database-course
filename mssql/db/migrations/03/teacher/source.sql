-- Список единиц измерения
with cte_source as
(
    select 
        t3.ID as external_id,
        t3.[description] as name, 
        t3.portionrate as factor,
        t1.ID as base_size_id,
        t1.[Description] as base_name,
        t2.id as group_base_id,
        t2.Description as group_name
    from [dbo].[bm_classifierSizes] as t1
    inner join bm_classifierSizesGroup as t2 on t1.GroupID = t2.ID
    inner join [size] as t3 on t3.BaseSizeID = t1.ID
    where
        -- Есть в продуктах
        exists (
            select 1 from product as tt
                where tt.SizeID = t3.ID and tt.IsUse = 1
                )
)
select 
   ' insert into dim_ranges(external_id, name, factor, base_size_id, base_name, group_base_id, group_name) values (' +
   CAST(external_id as varchar(max)) + ',''' +
   name + ''',' +
   CAST(  factor as varchar(max)) + ',' +
   CAST( base_size_id as varchar(max)) + ',''' +
   base_name + ''',' +
   CAST( group_base_id as varchar(max) ) + ',''' +
   group_name + ''');'
from   cte_source;

-- Список категорий
with 
   cte_source as 
   (
        select 
            -- Внешний код
            t1.id as external_id ,
            -- Наименование
            t1.[description] as name, 
            -- Код связанной группы
            t1.ParentID as group_id,
            -- Наименование связанной группы
            t2.[description] as group_name
        from category as t1
        left join category as t2 on t1.ParentID = t2.Id
   )
select 
    ' insert into dim_categories( external_id, name, group_id, group_name ) values (' +
    CAST(external_id as varchar(max)) + ',''' +
    name + ''',' +  
    case when coalesce(group_id,0) = 0 then 'null' else '''' + CAST(group_id as varchar(max)) + '''' end + ',' +
    case when coalesce(group_id,0) = 0  then 'null' else '''' + group_name + '''' end +
    ');'
from cte_source order by group_id;

-- Список складов
with 
   cte_source as 
   (
      select 
         id as external_id,
         [description] as name
      from storages
   )
select 
   ' insert into dim_storages (external_id, name) values (' + CAST(external_id as varchar(max)) + ',''' + name + ''');'
from  cte_source;  

-- Список продукции
with 
   cte_source as 
   (
      select 
          id as external_id,
          [description] as name
      from product

   )
select 
   ' insert into dim_products (external_id, name) values (' + CAST(external_id as varchar(max)) + ',''' + name + ''');'
from  cte_source;  

-- Список поставщиков
with
   cte_source as 
   (
      select 
        t1.id as external_id,
        t1.clientid + ' (' + t1.firstname + ')' as name,
        t2.[description] as group_name,
        t2.vendorgroupid as group_id
       from vendors as t1
      inner join vendorgroup as t2 on t1.clientgroup = t2.vendorgroupid
   )
select 
   ' insert into dim_vendors (external_id, name, group_id, group_name) values (' +
   CAST(external_id as varchar(max)) + ',''' +
   name + ''',' +
   CAST(group_id as varchar(max)) + ',''' +
   group_name + ''');'
from     cte_source;


-- Получить за период все движения по клиенту
exec [dbo].[sp_Report_GetVendorsTurnRest] '2000-01-01', '2029-01-01'
