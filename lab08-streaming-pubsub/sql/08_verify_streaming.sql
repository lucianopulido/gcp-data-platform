SELECT
  event_id,
  event_type,
  user_id,
  timestamp
FROM
  `lab08_dataset.realtime_events`
ORDER BY
  timestamp DESC;
