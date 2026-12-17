{{ config(materialized='ephemeral') }}

select 
    --,statsborgerskap
    --,bosted_land
    t1.pk_dim_tid as fk_dim_tid
    ,t1.aar
    ,t1.maaned
    ,t1.aar_maaned
    ,t1.aar_maaned_besk_kort
    ,t1.aar_maaned_besk
    ,t1.kvartal_besk
    ,replace(t1.aar_kvartal_besk_kort, 'k0', 'K' ) as aar_kvartal_besk_kort
    ,t1.aar_kvartal_besk
    ,t1.aar_tertial_besk_kort
    ,t1.aar_tertial_besk
    ,t1.aar_halvaar_besk_kort
    ,t1.aar_halvaar_besk
    ,t2.pk_dim_geografi as fk_dim_geografi
    ,t2.navarende_fylke_nr
    ,t2.navarende_fylke_navn
    ,CASE WHEN t2.navarende_fylke_nr_navn IN (N'99 Ukjent', N'Ukjent') THEN N'98 Utland'
        ELSE t2.navarende_fylke_nr_navn
    END AS navarende_fylke_nr_navn
    ,t2.fylke_gruppe_nr
    ,t2.navarende_kommune_nr
    ,t2.navarende_kommune_navn
    ,t2.navarende_kommune_nr_navn
    ,t2.kommune_gruppe_nr
    ,t2.bydel_nr
    ,t2.bydel_navn
    ,t2.bydel_nr_navn
    ,t3.pk_dim_kjonn as fk_dim_kjonn
    ,t3.kjonn_kode
    ,t3.kjonn_flertall_besk
    ,t4.pk_dim_alder as fk_dim_alder
    ,t4.alder
    ,t4.alder_gruppe1_besk
    ,t4.alder_gruppe7_besk
    ,t4.alder_gruppe5_besk
    ,t4.ti_aar_gruppe_besk
    ,CAST(
        CASE
            WHEN t4.alder >= 0 AND t4.alder < 25 THEN 'Under 25 år'
            WHEN t4.alder >= 25 AND t4.alder <= 29 THEN '25-29 år'
            WHEN t4.alder >= 30 AND t4.alder <= 34 THEN '30-34 år'
            WHEN t4.alder >= 35 AND t4.alder <= 39 THEN '35-39 år'
            WHEN t4.alder >= 40 AND t4.alder <= 44 THEN '40-44 år'
            WHEN t4.alder > 44 THEN '45 år og eldre'
            WHEN t4.alder = -1 THEN 'Uoppgitt'
        END AS VARCHAR2(100 CHAR)
    ) AS alder_gruppe_foreldre

from {{ source ('kode_verk', 'dim_tid') }} t1
CROSS JOIN  {{ source ('kode_verk', 'dim_geografi') }} t2
CROSS JOIN {{ source ('kode_verk', 'dim_kjonn') }} t3
CROSS JOIN {{ source ('kode_verk', 'dim_alder') }} t4
where t1.gyldig_flagg = 1
and t2.gyldig_flagg = 1
and t2.fylke_nr not in ('13', '21', '22', '23', '97')
and t2.navarende_fylke_nr not in ('30','54','38')
and t3.gyldig_flagg = 1
and t3.dim_nivaa = 1  
and t4.gyldig_flagg = 1
and t1.dim_nivaa = 3 
and t1.maaned in (3,6,9,12)
and t1.aar >= '2017'and t1.aar <= TO_CHAR(SYSDATE, 'YYYY')