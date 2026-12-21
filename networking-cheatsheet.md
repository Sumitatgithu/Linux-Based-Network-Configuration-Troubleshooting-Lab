# Networking Concepts Cheat Sheet

## OSI model
1. Physical — signals and media
2. Data Link — frames, MAC addresses, switching, VLANs
3. Network — IP addressing and routing
4. Transport — TCP and UDP ports
5. Session — session management
6. Presentation — data representation and encryption formats
7. Application — protocols such as HTTP, DNS, and DHCP

## TCP/IP model
Common four-layer view: Link, Internet, Transport, Application.
The OSI and TCP/IP models are conceptual frameworks; mappings are approximate.

## Key protocols and concepts
- **ARP:** resolves an IPv4 address on a local network to a link-layer MAC address.
- **DHCP:** dynamically provides network configuration such as IP address, gateway,
  and DNS servers.
- **DNS:** resolves names (for example, `example.com`) to records such as IP addresses.
- **TCP:** connection-oriented transport with sequencing and reliability.
- **UDP:** connectionless transport with lower overhead and no built-in delivery guarantee.
- **VLAN:** logical Layer 2 segmentation of a switched network.
- **Static route:** manually configured route to a destination network.
- **STP:** prevents Layer 2 switching loops by managing redundant paths.
- **Traffic types:** unicast (one-to-one), broadcast (one-to-all in a broadcast domain),
  multicast (one-to-selected-group), and anycast (one-to-nearest member of a group).

## Subnetting practice
For each IPv4 prefix, calculate the subnet mask, network address, broadcast address,
and usable host range:
- `192.168.10.0/24`
- `192.168.10.0/26`
- `10.0.5.128/25`

Do the calculations on paper or with a trusted calculator, then explain the result.
