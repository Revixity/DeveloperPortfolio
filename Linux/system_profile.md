# Ubuntu workstation

| Component | Specification |
| --- | --- |
| System | Ubuntu 26.04.1 LTS in VMware Player |
| Kernel | 7.0.0-30-generic, x86_64 |
| CPU | 2 logical processors available to the guest |
| Memory | 3.8 GiB total, 891 MiB available at first inspection |
| Storage | /dev/sda2 mounted at /target, 39 GiB, 26 GiB available |

[Terminal capture](../Screenshots/system.png)

## Installed Ubuntu guest

The later run reported an AMD Ryzen AI 9 465 w/ Radeon 880M, 2 guest cores, 2 logical CPUs and 3.3 GiB RAM (1.2 GiB used). The 40 GiB VMware virtual disk reported ROTA=1. This flag describes the guest device and does not establish the physical drive type.

[System report and backup verification](../Screenshots/backup_demo.png)

## Binary Number Representation

| Division | Quotient | Remainder |
| --- | ---: | ---: |
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top gives 1001011 in binary. The check is 64 + 8 + 2 + 1 = 75.

For 110101, the positional weights give 1×32 + 1×16 + 0×8 + 1×4 + 0×2 + 1×1 = 53.

Computers use binary because circuits can reliably distinguish two voltage ranges even with small electrical fluctuations.
