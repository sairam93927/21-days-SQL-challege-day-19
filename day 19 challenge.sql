select service,week,patient_satisfaction,patients_admitted,rank from (select service,week,patient_satisfaction,
patients_admitted, rank()over(partition by service order by patient_satisfaction desc) as rank 
from services_weekly)t where rank <=3 order by service,rank,week;
    