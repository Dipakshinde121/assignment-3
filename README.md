# Vulnerability Assessment Kit (VMs + Nessus)

Modules:
1. `01_network_va/`      - lab setup + Nmap + Nessus steps
2. `02_audit_scripts/`   - read-only Windows and Linux audit scripts (your 8 key points)
3. `03_dashboard/`       - AI-assisted vulnerability prioritisation dashboard (Streamlit)
4. `04_report/`          - report template + evidence checklist

## Quick start (dashboard)
```
cd 03_dashboard
pip install -r requirements.txt
streamlit run app.py
```
It loads `sample_data/sample_nessus.csv` (FAKE demo data). Replace with your own Nessus CSV export
using the upload box in the sidebar. Edit `config.json` to set the criticality of YOUR VMs.

## Rules
- Only scan machines you own (your lab VMs).
- Run the audit scripts on your own VMs, take screenshots, and write the findings in your own words.
- Understand every file before submitting; be ready to explain the scoring formula in a viva.
