
                       RootMe - TryHackMe

## Scanning
nmap -Pn -n -sS -sV <IP>

Code
Found open ports:
- 22/tcp ssh
- 80/tcp http

## Enumeration
Found open ports:
- 22/tcp ssh
- 80/tcp http

- Found `/panel` directory with upload functionality.
- Uploaded reverse shell and got shell as `www-data`.

## Exploitation
- Got low-priv shell as `www-data`.
- Checked SUID files:


find / -perm -4000 -type f 2>/dev/null

Code
- Found weird file: `/usr/bin/python2.7`

## Privilege Escalation
- `python2.7` was SUID and owned by root.
- Used it to get root shell
  
whoami
root
id
uid=0(root)

Code

## Flags
- user.txt: THM{y0u_g0t_a_sh3ll}
- root.txt: THM{pr1v1l3g3_3sc4l4t10n}
