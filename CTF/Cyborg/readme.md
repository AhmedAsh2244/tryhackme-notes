TryHackMe - Cyborg

Platform: TryHackMe
Room: Cyborg
Focus: Linux Privilege Escalation, Web Enumeration, Password Cracking, Backup Exploitation

Overview

This write-up documents my approach to solving the Cyborg room on TryHackMe.

The challenge involved web enumeration, discovering exposed backup files, cracking password hashes, investigating archive contents, and exploiting insecure Sudo permissions to obtain root access.

1. Reconnaissance & Enumeration

Started with network enumeration to identify open ports and running services.

Discovered Services

Port

Service

Version

22

SSH

OpenSSH 7.2p2

80

HTTP

Apache 2.4.18

8765

HTTP

nginx 1.10.3

The web services were investigated for potentially exposed files and useful information.

2. Web Enumeration

During web enumeration, I discovered a downloadable archive file:

archive.tar

The exposed archive provided an opportunity to investigate potentially sensitive backup data.

3. Password Hash Cracking

After examining the available files, I discovered a password hash.

Saved the hash into hash.txt and used John the Ripper with the RockYou wordlist.

john --wordlist=/usr/share/wordlists/rockyou.txt --format=md5crypt hash.txt

Result: The password was successfully recovered.

This step demonstrated the importance of identifying hash formats and using appropriate wordlists during password auditing.

4. Archive Investigation

After recovering the password, I continued investigating the backup archive and its contents.

The archive repository metadata provided additional information for understanding the backup structure.

5. Privilege Escalation

After obtaining access to the target system, I investigated the available Sudo permissions.

sudo -l

The output revealed that the user alex could execute the following script as root without a password:

/etc/mp3backups/backup.sh

I inspected the script to understand how it handled user-supplied arguments.

The script's command execution functionality introduced an opportunity for privilege escalation.

6. Root Access

By abusing the insecure command execution functionality in the backup script, I was able to execute commands with elevated privileges.

This ultimately allowed me to retrieve the root flag.

Privilege Escalation Vector: Insecure Sudo Configuration / Command Injection.

Key Takeaways

This room helped reinforce several important penetration testing concepts:

Network and Service Enumeration.

Web Directory and File Enumeration.

Identifying and Cracking MD5crypt Password Hashes.

Linux Backup Repository Investigation.

Linux Sudo Privilege Enumeration.

Identifying Insecure Bash Scripts.

Privilege Escalation through Command Injection.

Conclusion

Cyborg was a valuable practical exercise that demonstrated how exposed backup files, weak passwords, and improperly configured Sudo permissions can create security risks.

The room reinforced the importance of thorough enumeration and carefully inspecting scripts and permissions during Linux penetration testing.

