-- Build session-level dataset (all sessions + all orders via LEFT JOINs)
SELECT
  s.date                 AS session_date,
  s.ga_session_id        AS session_id,
  sp.continent           AS continent,
  sp.country             AS country,
  sp.device              AS device,
  sp.browser             AS browser,
  sp.mobile_model_name   AS device_model,
  sp.operating_system    AS operating_system,
  sp.language            AS language,
  sp.name                AS traffic_source,
  sp.channel             AS traffic_channel,
  a.id                   AS user_id,
  a.is_verified          AS email_confirmed,
  a.is_unsubscribed      AS email_unsubscribed,
  p.category             AS product_category,
  p.name                 AS product_name,
  p.price                AS price,
  p.short_description    AS product_description
FROM `DA.session` s
LEFT JOIN `DA.session_params` sp
       ON s.ga_session_id = sp.ga_session_id
LEFT JOIN `DA.account_session` acs
       ON s.ga_session_id = acs.ga_session_id
LEFT JOIN `DA.account` a
       ON acs.account_id = a.id
LEFT JOIN `DA.order` o
       ON s.ga_session_id = o.ga_session_id
LEFT JOIN `DA.product` p
       ON o.item_id = p.item_id
ORDER BY s.date
