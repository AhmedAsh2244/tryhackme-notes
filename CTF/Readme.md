# TryHackMe - CTF Writeups

23+ Rooms Solved - Hands-on Penetration Testing

I document every room I solve with full methodology: enumeration → exploitation → privilege escalation.

## Rooms

| Room | Type | Chain |
|---|---|---|
| Couch | Network | CouchDB RCE → atena → Docker → root |
| Ignite | Network | Fuel CMS RCE → root |
| Overpass | Network | Cookie Bypass → SSH → Cron → root |
| MR-Robot | Web | WordPress → SUID → root |
| Blue | Network | EternalBlue → Windows |
| Anonforce | Network | FTP → SSH → SUID |
| Agent T | Network | PHP RCE → SUID |
| BOLT | Web | Bolt CMS → SUID |
| Brooklyn Nine Nine | Web | FTP Anon → SSH → Sudo |
| Cyborg | Network | Web + Backup → SUID |
| Dav | Web | WebDAV Upload → SUID |
| GamingServer | Web | LFI → SSH → SUID |
| Library | Web | XSS → SSH → Cron |
| Thompson | Network | SMB → SSH |
| Overlay CTF | Network | Nmap → SSH |
| OhSINT | OSINT | Open Source Intelligence |
| Simple CTF | Web | FTP → SSH → Cron |
| poster | network |PostgreSQL → enumeration → ssh → root|
|easypeasy| network +web | scanning  → enumeration → ssh → root |
|Heart Bleed| web | nmap  → vuln → metasploit |
|Couch| network | scanning → CouchDB enumeration → exploit → shell → root
|basic pentesting| network + web |scanning → SMB/web enumeration → hydra → ssh → privilege escalation
|rootme| 	web + network |scanning → gobuster → upload bypass → reverse shell → SUID privilege escalation



## How I Work
- Manual enumeration first: Nmap, Gobuster, manual checks
- No blind tools for privilege escalation: `sudo -l`, SUID, Cron, `gtfobins`
- Every writeup includes: what I found, proof, and risk

GitHub: github.com/AhmedAsh2244

#TryHackMe #PenetrationTesting #CyberSecurity #Linux #EthicalHacking #Docker #PrivilegeEscalation
