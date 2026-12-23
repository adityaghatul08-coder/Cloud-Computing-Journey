\# Day 01 - Cloud Networking Fundamentals



\*\*Date:\*\* 23 December 2026



\## 1. Objective



Understand fundamental networking concepts required for cloud computing and AWS infrastructure.



\## 2. Networking Concepts



| Topic | Description |

|---|---|

| IP Address | Identifies a device on a network. |

| IPv4 | 32-bit IP addressing system. |

| IPv6 | 128-bit IP addressing system. |

| Public IP | IP address routable over the internet. |

| Private IP | IP address used within private networks. |

| Subnetting | Dividing a large network into smaller networks. |

| DNS | Domain Name System – translates domain names into IP addresses. |

| DHCP | Dynamic Host Configuration Protocol – automatically assigns network configuration. |

| TCP | Transmission Control Protocol – reliable, connection-oriented communication. |

| UDP | User Datagram Protocol – connectionless communication. |

| Firewall | Controls incoming and outgoing network traffic. |

| NAT | Network Address Translation. |

| VPN | Virtual Private Network – provides secure network connectivity. |

| SSH | Secure Shell – remote access to servers. |

| RDP | Remote Desktop Protocol – graphical remote access. |

| BGP | Border Gateway Protocol – exchanges routing information between autonomous systems. |



\## 3. Common Port Numbers



| Protocol | Port |

|---|---|

| SSH | 22 |

| DNS | 53 |

| HTTP | 80 |

| HTTPS | 443 |

| MySQL | 3306 |

| RDP | 3389 |



\## 4. Hands-on Networking Commands



```cmd

ipconfig

ipconfig /all

ping google.com

nslookup google.com

tracert google.com

netstat -ano

arp -a

route print

hostname

```



\## 5. Practical Objectives



\- Identify IP address and subnet mask.

\- Understand the default gateway.

\- Test internet connectivity.

\- Perform DNS lookup.

\- Trace network routes.

\- Identify active network connections.

\- Understand the local routing table.



\## 6. Cloud Computing Applications



\- AWS VPC provides isolated virtual networks.

\- Subnets divide cloud networks.

\- Security groups control resource-level network traffic.

\- Route tables determine network traffic paths.

\- Internet gateways enable internet connectivity.

\- NAT gateways allow private resources to initiate outbound internet connections.

\- Route 53 provides DNS services.



\## 7. Basic Network Architecture



```text

User

&#x20; |

Internet

&#x20; |

Internet Gateway

&#x20; |

Public Subnet

&#x20; |

EC2 Instance

```



\## 8. Practical Results



Add observations after executing the networking commands.



\## 9. Next Learning Topics



\- Linux fundamentals

\- AWS IAM

\- AWS VPC

\- AWS EC2

\- Cloud security



\## Conclusion



Networking fundamentals provide the foundation for understanding cloud infrastructure, connectivity, security and troubleshooting.

