select 
    aar_kvartal_besk_kort
    --,NVL(alder_gruppe_foreldre, 'Uoppgitt') AS alder_gruppe_foreldre
    ,alder_gruppe_foreldre
    ,kjonn_flertall_besk
    ,sum(bidrag_antall_skyldnere) as bidrag_antall_skyldnere
from obt_fa_barnebidrag_kvartal_prepub
group by aar_kvartal_besk_kort
    ,alder_gruppe_foreldre
    , kjonn_flertall_besk
