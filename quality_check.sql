CREATE TABLE IF NOT EXISTS public.transactions (
  txn_id text PRIMARY KEY,
  account_code text NOT NULL,
  amount numeric(12, 2) NOT NULL,
  currency text NOT NULL DEFAULT 'INR',
  channel text NOT NULL CHECK (channel IN ('UPI', 'CARD', 'NETBANKING', 'WALLET')),
  status text NOT NULL CHECK (status IN ('COMPLETED', 'PENDING', 'FAILED')),
  created_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO public.transactions (txn_id, account_code, amount, currency, channel, status)
VALUES
  ('TXN_1001', 'ACC_01', 1250.00, 'INR', 'UPI', 'COMPLETED'),
  ('TXN_1002', 'ACC_01', 450.50,  'INR', 'UPI', 'COMPLETED'),
  ('TXN_1003', 'ACC_02', 0.00,    'INR', 'CARD', 'FAILED'),
  ('TXN_1004', 'ACC_02', 7800.00, 'INR', 'NETBANKING', 'PENDING'),
  ('TXN_1005', 'ACC_03', 3200.00, 'INR', 'UPI', 'COMPLETED'),
  ('TXN_1006', 'ACC_03', -50.00,  'INR', 'WALLET', 'FAILED')
ON CONFLICT (txn_id) DO NOTHING;

WITH checked_txns AS (
  SELECT
    txn_id,
    account_code,
    amount,
    channel,
    status,
    CASE
      WHEN status = 'COMPLETED' AND amount > 0 THEN 'VALID'
      ELSE 'FLAGGED'
    END AS quality_status
  FROM public.transactions
)
SELECT
  quality_status,
  COUNT(*) AS txn_count,
  COALESCE(SUM(amount), 0) AS total_amount
FROM checked_txns
GROUP BY quality_status
ORDER BY quality_status;