-- New subscriptions receive 30 days; existing expiration dates are preserved.
ALTER TABLE public.subscriptions
  ALTER COLUMN trial_ends_at SET DEFAULT (now() + interval '30 days');
