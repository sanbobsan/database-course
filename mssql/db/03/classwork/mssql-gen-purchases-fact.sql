
with cte_source as
(
    select
        year(d.Period) * 100 + month(d.Period) as time_id,
        o.VendorID as vendor_id,
        d.CompanyID as organization_id,
        o.StorageID as storage_id,
        o.ProductID as product_id,
        o.RangeID as range_id,
        sum(o.Count) as quantity,
        sum(o.Amount) as amount
    from dbo.bm_StorageOperations o
    join dbo.bm_JournalBarnetDocs d on d.ID = o.DocumentID
    where o.VendorID <> 0 and d.Period between '2000-01-01' and '2029-01-01'
    group by
        year(d.Period) * 100 + month(d.Period),
        o.VendorID,
        d.CompanyID,
        o.StorageID,
        o.ProductID,
        o.RangeID
)
select
    'insert into dwh.fact_purchases(time_id, vendor_id, organization_id, storage_id, product_id, range_id, quantity, amount) values ('
    + cast(time_id as varchar(max)) + ', '
    + '(select id from dwh.dim_vendors where external_id = ' + cast(vendor_id as varchar(max)) + '), '
    + '(select id from dwh.dim_companies where external_id = ' + cast(organization_id as varchar(max)) + '), '
    + '(select id from dwh.dim_storages where external_id = ' + cast(storage_id as varchar(max)) + '), '
    + '(select id from dwh.dim_products where external_id = ' + cast(product_id as varchar(max)) + '), '
    + '(select id from dwh.dim_ranges where external_id = ' + cast(range_id as varchar(max)) + '), '
    + cast(quantity as varchar(max)) + ', '
    + cast(amount as varchar(max)) + ');' as [sql]
from cte_source
order by time_id, vendor_id, product_id;