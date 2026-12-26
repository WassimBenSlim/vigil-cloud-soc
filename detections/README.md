# Custom Wazuh detctions rules
| Rule | Detection | MITRE | Log source | Level | Likely | false | Positives |
| --- | --- | --- | --- | --- | --- | --- |
| 1000001 | SSH brute force : 8 auth failures / 120s from same IP | T1110.001 | sshd failrues via agent (child of 5760) | 11 | Admin mistyping repeatedly, login automation failures |
| 1000002 | Security group opened to the internet (`AuthorizeSecurityGroupIngress` + `0.0.0.0/0`) | T1562.007 | AWS CloudTrail via aws-s3 module (child of 80202) | 10 | Intentional lab/admin SG changes, Terraform applies |
| 100003 | CloudTrail logging stopped (`StopLogging` / `DeleteTrail`) | T1562.008 | AWS CloudTrail via aws-s3 module (child of 80200) | 12 | Authorized trail maintenance, replacement, or destroy |