-- 1. Validasi konsistensi stok batch dengan buku besar (lulus jika kosong)
select i.name, coalesce(b.total, 0) as total_batch, coalesce(m.total, 0) as total_buku_besar
from ingredients i
left join (select ingredient_id, sum(remaining_qty) as total
           from stock_batches group by ingredient_id) b on b.ingredient_id = i.id
left join (select ingredient_id, sum(qty_change) as total
           from stock_movements group by ingredient_id) m on m.ingredient_id = i.id
where coalesce(b.total, 0) <> coalesce(m.total, 0);

-- 2. Validasi potongan stok penjualan terakhir sesuai resep (lulus jika angkanya sama)
with seharusnya as (
  select ri.ingredient_id, sum(ri.quantity * si.qty) as qty
  from sale_items si join recipe_items ri on ri.menu_id = si.menu_id
  where si.sale_id = (select max(id) from sales)
  group by ri.ingredient_id
), tercatat as (
  select ingredient_id, -sum(qty_change) as qty
  from stock_movements
  where type = 'sale' and ref_id = (select max(id) from sales)
  group by ingredient_id
)
select i.name, s.qty as seharusnya, t.qty as tercatat
from seharusnya s
left join tercatat t on t.ingredient_id = s.ingredient_id
join ingredients i on i.id = s.ingredient_id;

-- 3. Validasi total penjualan dengan rinciannya (lulus jika kosong)
select s.id, s.total, sum(si.qty * si.unit_price) as hitung_ulang
from sales s join sale_items si on si.sale_id = s.id
group by s.id, s.total
having s.total <> sum(si.qty * si.unit_price);