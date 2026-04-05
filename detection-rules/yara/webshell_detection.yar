/*
    YARA Rule: Web Shell Detection
    Author: SOC Home Lab
    Description: Detects common PHP web shell patterns
*/

rule Webshell_PHP_Generic
{
    meta:
        description = "Detects generic PHP web shells combining eval/base64 with system execution and user input"
        author = "SOC Home Lab"
        severity = "high"
        category = "webshell"

    strings:
        $php_tag = "<?php"
        $eval = "eval(" nocase
        $base64 = "base64_decode(" nocase
        $system = "system(" nocase
        $exec = "exec(" nocase
        $passthru = "passthru(" nocase
        $shell_exec = "shell_exec(" nocase
        $cmd = "$_GET" nocase
        $post = "$_POST" nocase
        $request = "$_REQUEST" nocase

    condition:
        $php_tag and
        (1 of ($eval, $base64)) and
        (1 of ($system, $exec, $passthru, $shell_exec)) and
        (1 of ($cmd, $post, $request))
}
