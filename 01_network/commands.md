# Module 1 - Network Vulnerability Assessment

## 1. Lab network
Put all VMs (Windows, Ubuntu, Kali/Nessus) on one NAT Network or Host-only network, e.g. 192.168.56.0/24.
Windows: `ipconfig`   Linux: `ip a`   -> screenshot IPs + network settings.

## 2. Nmap
```
nmap -sn 192.168.56.0/24 -oA evidence/01_discovery
nmap -sV -O -p- --min-rate 1000 <WIN_IP> <UBUNTU_IP> -oA evidence/02_fullscan
```

## 3. Prepare for credentialed scan
Windows: admin account, start "Remote Registry" service, allow File and Printer Sharing,
non-domain: set HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System  LocalAccountTokenFilterPolicy = 1 (DWORD)
Ubuntu: `sudo systemctl enable --now ssh`, use a sudo user.

## 4. Nessus
New Scan > Basic Network Scan > targets = your 2 IPs > Credentials (Windows SMB, SSH + sudo) > Launch.
Export: Results > Export > CSV (all columns) AND .nessus. Screenshot the summary page.

## 5. Dashboard
Upload the CSV into 03_dashboard (sidebar upload).
