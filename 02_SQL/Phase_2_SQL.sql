select region, count(*) as nombre_missions
 
from missions 
 
where  budget_prevu_ht / (julianday(date_fin) - julianday(date_debut)) > (
    SELECT AVG(
        budget_prevu_ht /
        (julianday(date_fin) - julianday(date_debut))
    )
    FROM missions
)
group by region
order by nombre_missions desc

