# Custom Wazuh detections rules
| Rule | Detection | MITRE | Log source | Level | Likely false Positives |
| --- | --- | --- | --- | --- | --- |
| 100001 | SSH brute force : 8 auth failures / 120s from same IP | T1110.001 | sshd failures via agent (child of 5760) | 11 | Admin mistyping repeatedly, login automation failures |
| 100002 | Security group opened to the internet (`AuthorizeSecurityGroupIngress` + `0.0.0.0/0`) | T1562.007 | AWS CloudTrail via aws-s3 module (child of 80202) | 10 | Intentional lab/admin SG changes, Terraform applies |
| 100003 | CloudTrail logging stopped (`StopLogging` / `DeleteTrail`) | T1562.008 | AWS CloudTrail via aws-s3 module (child of 80200) | 12 | Authorized trail maintenance, replacement, or destroy |
| 100004 | Console login without MFA (`ConsoleLogin` success + `MFAUsed: No`) | T1078.004 | AWS CloudTrail via aws-s3 module (child of 80253) | 10 | Break-glass/root access, federated IdP enforcing MFA upstream |
| 100005 | AdministratorAccess policy attached (`Attach*Policy` + `AdministratorAccess`) | T1098.003 | AWS CloudTrail via aws-s3 module (child of 80202) | 12 | Intentional admin grants, break-glass changes, Terraform IAM work |
| 100006 | Internal port scan (10 rejected ports from one source in 120s) | T1046 | AWS VPC Flow Logs via aws-s3 module (child of 80402) | 8 | Authorized vulnerability scans, network inventory/monitoring probes |
| 100007 | SQL injection attempts: 8 in 120s from same IP | T1190 | nginx web access logs via agent (child of 31106, URL `union|select`) | 11 | Authorized sqlmap/vulnerability scans, security research activity |
| 100008 | Sudo to a root shell (successful ROOT sudo running a shell/`sudo -i`) | T1548.003 | sudo syslog via agent (child of 5402) | 8 | Legitimate admin interactive shells, scripted `sudo -i` automation |