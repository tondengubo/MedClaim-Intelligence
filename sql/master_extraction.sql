
SELECT 
    c.*,

    m.age,
    m.gender,
    m.city As member_city,
    m.plan_id,
    m.member_status,
    m.registration_date,
    m.termination_date,
    m.suspension_date,

    p.provider_name,
    p.provider_type,
    p.city AS provider_city,
    p.provider_status,

    t.procedure_name,
    t.approved_tariff_usd,
    t.provider_type AS expected_provider_type,

    pl.plan_name,
    pl.monthly_premium_usd,
    pl.annual_limit_usd

FROM claims as c

LEFT JOIN members AS m 
    ON c.member_id = m.member_id 

LEFT JOIN providers AS p
    ON c.provider_id = p.provider_id

LEFT JOIN tariffs AS t
    ON c.procedure_code = t.procedure_code

LEFT JOIN plans AS pl
    ON m.plan_id = pl.plan_id;
