# Wgel CTF - TryHackMe

## Overview
Easy Linux box focused on Information Disclosure and misconfigured sudo.

## Enumeration
- Nmap scan showed 2 open ports:
    - 22 - SSH
    - 80 - HTTP
- Web enumeration found hidden directory `/sitemap`
- Inside `/sitemap` found SSH private key file `id_rsa`

## Initial Access
- Private key found on web server belonged to user `jessie`
- Fixed key permissions with `chmod 600`
- Logged in via SSH as `jessie` using the key, no password needed
- Found `user_flag` in jessie's Documents

## Privilege Escalation
- Checked sudo permissions with `sudo -l`
- Found: `jessie` can run `/usr/bin/wget` as `root` without password
- `wget` running as root can read files that `jessie` cannot read
- Used that to read `/root/root_flag.txt`

## What I Learned
- Always check hidden directories and backup files
- Private keys should never be exposed on a web server
- `sudo` should never allow tools that can read arbitrary files without a password
- `chmod 600` is required for SSH private keys, otherwise SSH will reject them

## Fix
- Remove `id_rsa` from web root
- Remove `NOPASSWD` for `wget` from sudoers
- Use strong SSH key permissions and least privilege
