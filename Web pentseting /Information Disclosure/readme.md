Information Disclosure - PortSwigger Web Security Academy
Overview
Completed the Information Disclosure module on PortSwigger Web Security Academy.
Solved 5 labs covering different ways sensitive data leaks from a web application.

Information Disclosure happens when the application unintentionally exposes data that should stay private: credentials, source code, internal paths, backup files, or debug information.

Methodology
General workflow for all labs:

Enumeration with gobuster / dirb
Manual inspection of page source, robots.txt, headers, and error messages
Extract the leaked data and use it to access protected functionality
gobuster dir -u https://TARGET.web-security-academy.net/ -w /usr/share/wordlists/dirb/common.txt
Lab 1: Version Control History Disclosure - .git Exposed
What happened
/.git/HEAD was accessible and returned ref: refs/heads/master.
The full .git directory was exposed on the server.

Exploitation
Dump the repository:

git-dumper https://TARGET.web-security-academy.net/.git/ ./site
cd site
git log --oneline
Found:

97950e0b... commit (initial): Add skeleton admin panel
2a551e98... commit: Remove admin password from config
The password was removed in the second commit, but Git keeps full history.

Retrieve it:

git show 97950e0b17ae3aa4a279a4c77a3076b9ae9ab73d
git diff 97950e0b17ae3aa4a279a4c77a3076b9ae9ab73d 2a551e987652ab44244dc278a118478413709547
Result: Admin credentials recovered from old commit. [REDACTED]

Lesson
Deleting a secret from current code does not delete it from Git history.

Lab 2: Information Disclosure in Error Messages
What happened
Triggering an error in the application returned detailed data in the error page.

Exploitation
Caused an error by sending unexpected input / tampering with a parameter
Read the full error message in the response
The error leaked sensitive internal data [REDACTED]
Lesson
Verbose error messages should never be shown to users in production. They reveal framework details, paths, and internal logic.

Lab 3: Sensitive Data in Page Source - PHP File
What happened
Inspecting the page source revealed a hidden link to a PHP file.

Exploitation
View Page Source in browser (Ctrl + U)
Found a link / comment pointing to a .php file
Opened the PHP file directly
The file contained sensitive source code / credentials [REDACTED]
Lesson
Comments and hidden links in HTML / JS are visible to everyone. Never put sensitive paths or credentials in page source.

Lab 4: robots.txt - Backup File Allowed
What happened
/robots.txt listed a backup file as Allowed.

Exploitation
curl https://TARGET.web-security-academy.net/robots.txt
robots.txt contained:

User-Agent: *
Disallow: /admin
Allow: /backup.zip
Downloaded and inspected the backup file:

curl -O https://TARGET.web-security-academy.net/backup.zip
unzip backup.zip
The backup contained source code and sensitive data [REDACTED].

Lesson
robots.txt is public. It should never list sensitive files, and backup files should never be on production.

Lab 5: Information Disclosure via X-Custom-Ip-Authorization Header
What happened
The Admin panel was restricted to local IP only. The application trusted the header X-Custom-Ip-Authorization.

Exploitation
Normal request from public IP was blocked.

Added the header to bypass the check:

X-Custom-Ip-Authorization: 127.0.0.1
Using Burp Suite Repeater, or curl:

curl -H "X-Custom-Ip-Authorization: 127.0.0.1" https://TARGET.web-security-academy.net/admin
Result: Admin panel opened, because the server believed the request came from localhost.

Lesson
Never trust client-controlled headers like X-Forwarded-For or custom IP headers for authentication. IP-based checks can be spoofed.

Tools Used
gobuster / dirb
Burp Suite
git-dumper / git
curl
Browser DevTools - View Page Source
Key Takeaways
Enumeration finds the leak.
Git history keeps deleted secrets.
Error messages, page source, robots.txt, and headers all leak data.
Anything sent to the client is public.
