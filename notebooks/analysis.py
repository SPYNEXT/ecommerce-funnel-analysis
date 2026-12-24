"""Reproducible analysis for synthetic E-commerce Funnel Analysis sample data."""
import csv, json
from pathlib import Path
base=Path(__file__).resolve().parents[1]
rows=list(csv.DictReader(open(base/'data/data.csv')))
print(json.dumps({'records':len(rows),'average_rate_pct':round(sum(float(r['rate_pct']) for r in rows)/len(rows),2)},indent=2))
