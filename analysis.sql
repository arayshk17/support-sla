-- Source: tickets, one row per ticket.
-- Conditional aggregation separates statuses and counts SLA compliance.
-- SLA numerator: closed tickets meeting <= target; denominator: all closed tickets.
-- AVG ignores NULL from open tickets. NULLIF guards teams with no closed tickets.
-- Only closed tickets are included in the SLA denominator.
SELECT team, COUNT(*) AS total_tickets,
       SUM(CASE WHEN status='closed' THEN 1 ELSE 0 END) AS closed_tickets,
       SUM(CASE WHEN status='open' THEN 1 ELSE 0 END) AS open_tickets,
       SUM(CASE WHEN status='closed' AND resolution_hours<=sla_hours THEN 1 ELSE 0 END) AS within_sla,
       ROUND(100.0 * SUM(CASE WHEN status='closed' AND resolution_hours<=sla_hours THEN 1 ELSE 0 END)
         / NULLIF(SUM(CASE WHEN status='closed' THEN 1 ELSE 0 END),0),2) AS sla_pct,
       ROUND(AVG(CASE WHEN status='closed' THEN resolution_hours END),2) AS avg_resolution_hours
FROM tickets
GROUP BY team
ORDER BY sla_pct;
