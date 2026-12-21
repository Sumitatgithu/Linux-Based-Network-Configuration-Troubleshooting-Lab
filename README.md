# Linux-Based Network Configuration & Troubleshooting Lab

A beginner-friendly, portfolio-ready lab for practising Linux command-line basics,
network inspection, connectivity checks, DNS troubleshooting, and documenting findings.

> **Important:** This ZIP contains scripts, example configuration notes, and lab
> worksheets. It does not contain an Ubuntu virtual machine. Run the exercises in
> an Ubuntu VM (recommended) or a Linux machine. Some commands may require `sudo`.

## Learning objectives
- Navigate Linux and inspect files, users, processes, and permissions.
- Inspect interfaces, IP addresses, routes, listening ports, and DNS settings.
- Test connectivity and investigate common network faults.
- Record commands, observations, and troubleshooting conclusions.

## Recommended setup
1. Install VirtualBox.
2. Create an Ubuntu Desktop or Server virtual machine.
3. Use the VM's default NAT network adapter for internet access.
4. Extract this project inside the VM.
5. Open a terminal in the extracted folder.

Do not change network settings on a production computer. For the first run, use
read-only diagnostic commands and the supplied scripts.

## Quick start
```bash
cd Linux_Network_Configuration_Troubleshooting_Lab
chmod +x scripts/*.sh
./scripts/network_audit.sh
./scripts/connectivity_check.sh
```

The scripts only inspect the system and write reports under `reports/`. They do
not change IP addresses, routes, firewall rules, or DNS configuration.

## Lab exercises
1. **Linux basics:** practise `pwd`, `ls -la`, `cd`, `mkdir`, `cp`, `mv`, `cat`,
   `less`, `grep`, `find`, `whoami`, `id`, `ps`, `top`, `df -h`, and `free -h`.
2. **Interfaces and addressing:** run `ip addr` and identify interface names,
   IPv4/IPv6 addresses, and loopback.
3. **Routing:** run `ip route` and identify the default gateway.
4. **Connectivity:** run `ping -c 4 127.0.0.1`, then ping your default gateway
   and a known reachable public IP if your network permits it.
5. **DNS:** run `getent hosts example.com` and, if installed, `nslookup example.com`
   or `dig example.com`.
6. **Ports and sockets:** run `ss -tuln` and explain the meaning of TCP/UDP,
   listening sockets, local addresses, and port numbers.
7. **Permissions and processes:** create a test file, inspect it with `ls -l`,
   change its permissions with `chmod`, and inspect a process with `ps`.
8. **Troubleshooting:** use `reports/troubleshooting-worksheet.md` to record a
   symptom, checks, evidence, likely cause, and resolution.

## Useful commands
| Purpose | Command |
|---|---|
| IP addresses | `ip addr` |
| Routes | `ip route` |
| Neighbour/ARP table | `ip neigh` |
| DNS lookup | `getent hosts example.com` |
| DNS tools (if installed) | `nslookup example.com`, `dig example.com` |
| Connectivity | `ping -c 4 example.com` |
| Trace route | `tracepath example.com` or `traceroute example.com` |
| Listening ports | `ss -tuln` |
| Processes | `ps aux` |
| Disk space | `df -h` |

Some utilities (such as `traceroute`, `tracepath`, `dig`, and `nslookup`) may not
be installed by default. Install them using your distribution's package manager
only if needed and permitted.

## Evidence to capture for your portfolio
- Ubuntu version (`cat /etc/os-release`)
- `ip addr` and `ip route` output (remove public/private details you do not want to share)
- `ip neigh` output
- Successful and unsuccessful connectivity test observations
- DNS lookup output
- `ss -tuln` output
- Completed troubleshooting worksheet

## Safety and privacy
- Do not publish passwords, tokens, public IP addresses, MAC addresses, or private
  network details without considering the privacy implications.
- Do not scan networks or devices you do not own or have permission to test.
- The scripts are diagnostic only. Review any command before running it.
