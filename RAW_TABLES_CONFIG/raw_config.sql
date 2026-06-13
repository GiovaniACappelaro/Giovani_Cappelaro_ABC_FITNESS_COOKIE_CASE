--All done manually on BQ to bring Data from the CSV FILES
--JUST THE JSON STRUCTURE HERE

--2.1.Members
[
  {"name": "user_id",     "type": "STRING", "mode": "REQUIRED"},
  {"name": "signup_date", "type": "STRING",    "mode": "REQUIRED"},
  {"name": "channel",     "type": "STRING",  "mode": "REQUIRED"}
]


--2.2.Activity
[
  {"name": "user_id",       "type": "STRING", "mode": "REQUIRED"},
  {"name": "act_timestamp", "type": "STRING",    "mode": "REQUIRED"},
  {"name": "act_type",      "type": "STRING",  "mode": "REQUIRED"}
]


--2.3.Experiment
[
  {"name": "user_id",     "type": "STRING", "mode": "REQUIRED"},
  {"name": "experiment_id", "type": "STRING",    "mode": "REQUIRED"},
  {"name": "variant_id",     "type": "STRING",  "mode": "REQUIRED"}
]
