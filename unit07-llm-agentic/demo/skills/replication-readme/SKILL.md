---
name: replication-readme
description: Check a project's README against the AEA Data Editor template before submission. Use when the user asks to check, review or finish a README or replication package.
---

# Checking a replication README

1. Read `README.md` and list the top-level folders.
2. Check that each of these sections exists and is not empty:
   data availability and provenance (source, date accessed, licence) ·
   computational requirements (language + version, packages, lock file,
   run time, hardware) · instructions (one command) · list of tables and
   figures with the script that makes each one.
3. For every file in `data/raw/`, check the README says where it came from.
4. For every table/figure in `output/`, check the README maps it to a script.
5. Report what is missing as a checklist. Do NOT edit the README yourself
   unless asked; never invent data sources or licences.
