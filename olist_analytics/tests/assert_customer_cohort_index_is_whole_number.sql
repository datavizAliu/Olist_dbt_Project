select *
from {{ ref('customer_cohorts') }}
where cohort_index <> floor(cohort_index)
