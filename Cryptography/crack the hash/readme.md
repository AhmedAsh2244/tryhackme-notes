TryHackMe - Crack the Hash
Overview
This room focuses on identifying hash types and cracking them using Hashcat and John the Ripper. The main skill is not running the tool, it is identifying the hash correctly before choosing the mode or format.

Methodology
1. Identify the Hash
I checked three things: the prefix, the length, and the character set.

hashid '<hash>'
nth --text '<hash>'
Common patterns:

32 hex characters: MD5 or NTLM
40 hex characters: SHA1
64 hex characters: SHA256
$2y$12$...: bcrypt
$6$salt$hash: SHA512 crypt, used in Linux /etc/shadow
2. Crack with Hashcat
hashcat -m <mode> hash.txt /usr/share/wordlists/rockyou.txt
Examples used in this room:

# bcrypt - mode 3200
hashcat -m 3200 hash.txt /usr/share/wordlists/rockyou.txt

# SHA512 crypt - mode 1800
hashcat -m 1800 hash.txt /usr/share/wordlists/rockyou.txt
3. Crack with John the Ripper
john --format=bcrypt --wordlist=/usr/share/wordlists/rockyou.txt hash.txt
john --format=sha512crypt --wordlist=/usr/share/wordlists/rockyou.txt hash.txt
john --show hash.txt
Key Lessons
Hash identification comes before cracking. The wrong mode means no result, even with the right wordlist.
bcrypt is intentionally slow. With a cost of 12, my machine tested around 4 hashes per second, so a full rockyou run was not realistic. A targeted wordlist is required.
A salt is stored with the hash in the format $id$salt$hash. It must be kept in the hash file exactly as given.
MD5 and NTLM have the same length. Context decides which one it is.
Result
All required hashes were identified and cracked successfully. Passwords are redacted: [REDACTED]
