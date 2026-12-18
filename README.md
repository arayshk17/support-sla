# Support SLA | Аналитика поддержки

Учебный BI-кейс на синтетических данных. Цель — контролировать соблюдение сроков и выявлять проблемные команды.

![SLA by team](preview.svg)

| KPI | Результат |
|---|---:|
| Всего заявок | 30 |
| Закрыто | 27 |
| Открыто | 3 |
| В срок | 21 |
| SLA | 77.8% |
| Среднее время решения | 10.7 ч. |

SLA = закрытые в срок / все закрытые. Ровно на границе считается выполнением. Открытые обращения показаны отдельно, их просрочка не рассчитана.

**Файлы:** data.csv (30 заявок), analysis.sql (CASE WHEN, SUM, AVG), analysis.ipynb (2 графика), preview.svg.

На интервью: объяснить знаменатель метрики, статусы и ограничения. В реальной системе добавить даты, рабочие часы и паузы SLA. Подготовлено с помощью ИИ для самостоятельной практики.


## Reviewer guide / Как проверить проект

**English overview:** Service desk BI demo: calculate SLA compliance and resolution time by team, with a closed-ticket denominator and a separate open backlog. Synthetic ticket data.

**Grain:** One row per ticket, unique ticket_id.

1. Open `analysis.ipynb` from the repository folder. Each meaningful Python step is commented in English.
2. Run the dependency installation and all notebook cells in order (Python 3 with Jupyter):
   ```bash
   python -m pip install -r requirements.txt
   jupyter notebook analysis.ipynb
   ```
3. The assertions reject inconsistent input and verify the baseline KPI counts. Executing `analysis.sql` inside the notebook returns the SQL summary.
4. Compare the charts and interpretation with the synthetic CSV.

**Data dictionary / Поля источника `data.csv`**

| Field | Meaning |
|---|---|
| ticket_id | Unique support ticket ID |
| team | Responsible support team |
| priority | Ticket priority |
| status | open or closed |
| resolution_hours | Actual closed-ticket duration in hours; blank when open |
| sla_hours | Resolution target in hours |

**Business interpretation:** Prioritize investigation of low-compliance teams. Open-ticket lateness, business hours and SLA pauses cannot be calculated with these fields.

The CSV and notebook are machine-readable; comments are inside code cells and SQL rather than embedded in raw data. The original computations have not been changed. The project is an AI-assisted educational example, not a commercial result.
