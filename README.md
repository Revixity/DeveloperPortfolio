# DeveloperPortfolio

Revanth Reddy · K.R. Mangalam University · CSE103, AIML-A

[Website](https://revixity.github.io/DeveloperPortfolio/) · [GitHub](https://github.com/Revixity) · [LinkedIn](https://www.linkedin.com/in/revanth-reddy-2296803a3/)

## 1. Linux

[System profile and binary conversions](Linux/system_profile.md) · [Ubuntu terminal](Screenshots/system.png)

Run ./Linux/collect.sh on Ubuntu to save the four command outputs locally. Inspect the output for sensitive information before sharing.

## 2. Shell scripts

Run these commands from the repository root on Ubuntu:

    ./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
    ./ShellScripts/backup.sh "$PWD"

The backup script writes timestamped archives and a log to ~/DeveloperPortfolio_Backups. The [earlier archive readback](Screenshots/archive_readback.png) shows the manual exercise that preceded the script.

[Ubuntu backup demonstration](Screenshots/backup_demo.png) — The script created a 500K archive. The verification script extracted the system report and compared it byte for byte with the original.

## 3. REST APIs

[Requests and results](API/api_summary.md) · [Earlier GitHub lookup](Screenshots/github_api.png)

Run python3 API/summary.py to inspect the saved responses. Profile counts can change between captures.

## 4. Career portfolio

[Résumé](Portfolio/resume.pdf) · [Learning roadmap](Portfolio/learning_roadmap.md) · [GitHub profile capture](Screenshots/github_profile.png) · [LinkedIn profile capture](Screenshots/linkedin_profile.png)

[LinkedIn project](Screenshots/linkedin_project.png)

Run bash ShellScripts/verify.sh in a fresh Ubuntu checkout to collect the output, back up the project and compare the archived report with the original. Review the local results before sharing.
