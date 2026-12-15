Information Disclosure - PortSwigger Web Security Academy

Overview
Completed the Information Disclosure module on PortSwigger Web Security Academy.
This vulnerability occurs when a web application unintentionally exposes sensitive information such as source code, credentials, internal paths, backup files, or version control data.

Methodology
1. Enumeration
Web enumeration is the first step, similar to port scanning in network pentesting.
Used gobuster and dirb to discover hidden files and directories:

gobuster dir -u https://TARGET.web-security-academy.net/ -w /usr/share/wordlists/dirb/common.txt
Common interesting findings:

/.git/
/.env
/robots.txt
/backup.zip
/backup.sql
Debug pages and error messages
2. Version Control Disclosure - .git Exposed
When /.git/HEAD returns ref: refs/heads/master, the .git directory is exposed on the server.

Dump the full repository:

git-dumper https://TARGET.web-security-academy.net/.git/ ./site
cd site
Check history:

git log --oneline
Example found:

97950e0b... commit (initial): Add skeleton admin panel
2a551e98... commit: Remove admin password from config
The password was removed in the second commit, but Git still keeps the old history.

Retrieve the old commit:

git show 97950e0b17ae3aa4a279a4c77a3076b9ae9ab73d
Or view the diff to see what was removed:

git diff 97950e0b17ae3aa4a279a4c77a3076b9ae9ab73d 2a551e987652ab44244dc278a118478413709547
Search history for secrets:

git log -p | grep -i -A 2 -B 2 password
Result: Admin credentials recovered from history. [REDACTED]

3. Other Information Disclosure Cases Covered
Information disclosure in error messages
Information disclosure on debug pages
Source code disclosure via backup files
Sensitive data in robots.txt and JavaScript files
Exposure of .env files containing database credentials
Key Takeaway
Deleting a secret from the current code does not delete it from Git history.
If .git is exposed on production, the full history is exposed too.

Tools Used
gobuster / dirb
git-dumper
git
