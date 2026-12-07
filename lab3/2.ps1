Get-Process | Get-Member -MemberType Property | Out-File svpr.txt
(Get-Process | Get-Member -MemberType Property).Count