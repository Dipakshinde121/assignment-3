# Read-only Windows security audit. 
# Usage: powershell -ExecutionPolicy Bypass -File .\windows_audit.ps1
$out = ".\windows_audit_$(hostname)_$(Get-Date -Format yyyyMMdd_HHmm).txt"
function Section($t) { "`n==== $t ====" | Tee-Object -FilePath $out -Append }
function Run($sb) { try { & $sb 2>&1 | Out-String | Tee-Object -FilePath $out -Append } catch { $_.Exception.Message | Tee-Object -FilePath $out -Append } }

Section "1. USER ACCOUNTS"
Run { net user }
Run { Get-LocalUser | Select Name, Enabled, PasswordRequired, PasswordLastSet, LastLogon | Format-Table -AutoSize }
Run { Get-LocalGroupMember -Group "Administrators" }

Section "2. PASSWORD POLICY"
Run { net accounts }

Section "3. FIREWALL"
Run { Get-NetFirewallProfile | Select Name, Enabled, DefaultInboundAction, DefaultOutboundAction | Format-Table -AutoSize }
Run { Get-NetFirewallRule -Enabled True -Direction Inbound -Action Allow | Select -First 30 DisplayName, Profile | Format-Table -AutoSize }

Section "4. RUNNING SERVICES"
Run { Get-Service | Where Status -eq Running | Select Name, DisplayName, StartType | Format-Table -AutoSize }
Run { netstat -ano | findstr LISTENING }

Section "5. FILE PERMISSIONS (sample)"
Run { icacls C:\Windows\System32\config }
Run { icacls "C:\Program Files" }
Run { Get-SmbShare }

Section "6. SECURITY UPDATES"
Run { Get-HotFix | Sort InstalledOn -Descending | Select -First 15 | Format-Table -AutoSize }

Section "7. AUDIT LOGS"
Run { auditpol /get /category:* }
Run { Get-WinEvent -FilterHashtable @{LogName = 'Security'; Id = 4625 } -MaxEvents 20 -ErrorAction SilentlyContinue | Select TimeCreated, Id, Message | Format-List }
Run { Get-WinEvent -FilterHashtable @{LogName = 'Security'; Id = 4624 } -MaxEvents 10 -ErrorAction SilentlyContinue | Select TimeCreated, Id | Format-Table -AutoSize }

Section "8. ANTIVIRUS / ENDPOINT"
Run { Get-MpComputerStatus | Select AMServiceEnabled, AntivirusEnabled, RealTimeProtectionEnabled, AntivirusSignatureLastUpdated | Format-List }
Run { Get-MpPreference | Select DisableRealtimeMonitoring, ExclusionPath | Format-List }

"`nSaved to $out" 
