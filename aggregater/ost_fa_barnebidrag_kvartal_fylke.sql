select 
    aar_kvartal_besk_kort
    ,navarende_fylke_nr_navn
    ,sum(bidrag_antall_skyldnere) as bidrag_antall_skyldnere 
from obt_fa_barnebidrag_kvartal_prepub
group by aar_kvartal_besk_kort
,navarende_fylke_nr_navn
