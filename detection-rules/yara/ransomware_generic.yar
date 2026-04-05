/*
    YARA Rule: Generic Ransomware Indicators
    Author: SOC Home Lab
    Description: Detects common ransomware behavioural patterns and strings
    Reference: https://attack.mitre.org/techniques/T1486/
*/

rule Ransomware_Generic_Strings
{
    meta:
        description = "Detects generic ransomware strings and ransom note indicators"
        author = "SOC Home Lab"
        severity = "critical"
        category = "ransomware"

    strings:
        $ransom1 = "Your files have been encrypted" nocase
        $ransom2 = "bitcoin" nocase
        $ransom3 = "decrypt" nocase
        $ransom4 = "ransom" nocase
        $ransom5 = ".onion" nocase
        $vss1 = "vssadmin delete shadows" nocase
        $vss2 = "wbadmin delete catalog" nocase
        $bcdedit = "bcdedit /set {default} recoveryenabled no" nocase

    condition:
        (2 of ($ransom*)) or (1 of ($vss*)) or $bcdedit
}

rule Ransomware_File_Extension_Mass_Rename
{
    meta:
        description = "Detects mass file renaming API patterns typical of ransomware"
        author = "SOC Home Lab"
        severity = "critical"

    strings:
        $api1 = "MoveFileEx" fullword
        $api2 = "SetFileAttributes" fullword
        $api3 = "FindFirstFile" fullword
        $api4 = "FindNextFile" fullword
        $api5 = "DeleteFile" fullword
        $api6 = "CryptEncrypt" fullword

    condition:
        4 of them
}
