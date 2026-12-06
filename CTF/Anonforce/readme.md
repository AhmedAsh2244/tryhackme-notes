Anonforce - TryHackMe
Enumeration
nmap -sS -sV -n -Pn 10.113.142.177
21/tcp open - ftp - vsftpd 3.0.3
22/tcp open - ssh - OpenSSH 7.2p2 Ubuntu
FTP allowed anonymous login:

ftp 10.113.142.177
user: anonymous
Found backup.pgp and private.asc

Decryption - GPG
gpg -d backup.pgp
gpg --import private.asc
backup.pgp was encrypted with key:
anonforce <melodias@anonforce.nsa>

Cracking Private Key
Converted private key to hash and cracked it with john:

gpg2john private.asc > private.asc.hash
john private.asc.hash --wordlist=/usr/share/wordlists/rockyou.txt
Password found:

xbox360
Used it to unlock the private key and decrypt backup.pgp to get user credentials.

Privilege Escalation
Logged in via SSH, then escalated to root.

Root Flag
f706456440c7af4187810c31c6cebdce


What I learned
Anonymous FTP enumeration
GPG decrypt / import private key
Cracking GPG private key with gpg2john + john
SSH login + Linux privesc
