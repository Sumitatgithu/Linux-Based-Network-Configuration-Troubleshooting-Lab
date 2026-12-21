# Network Troubleshooting Worksheet

Copy this worksheet for each scenario.

## Scenario
- Date/time:
- Ubuntu version:
- Symptom observed:
- Expected behaviour:
- Scope: one device / multiple devices / one application / all applications

## Checks and evidence
| Step | Command or check | Observation / output | What it suggests |
|---|---|---|---|
| 1 | `ip addr` | | |
| 2 | `ip route` | | |
| 3 | `ping -c 4 <gateway>` | | |
| 4 | `getent hosts example.com` | | |
| 5 | `ping -c 4 example.com` | | |
| 6 | `ss -tuln` | | |

## Conclusion
- Most likely cause:
- Evidence supporting the conclusion:
- Resolution or next action:
- Verification after resolution:
- What I learned:

## Example reasoning
If a gateway IP responds but a domain name does not resolve, investigate DNS.
If neither the gateway nor external destinations respond, inspect the interface,
IP address, subnet, link state, and default route. A failed ping can also result
from ICMP filtering, so corroborate with other evidence.
