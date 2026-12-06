# slow-boot

## The problem
Your computer takes too long to start, and you don't know what is slowing it down.

## What it does
Shows the total boot time and lists the 15 services that slow the boot down the most, so you can decide which ones to disable.

## Requirements
- Linux with systemd (`systemd-analyze`)

## Usage
```bash
chmod +x slow-boot.sh
./slow-boot.sh
```

## Example output
```
== Total boot time ==
Startup finished in 4.2s (kernel) + 18.5s (userspace) = 22.7s

== 15 slowest services (boot blame) ==
12.4s NetworkManager-wait-online.service
 3.1s snapd.service
 ...
```

To stop a service from starting at boot:
```bash
sudo systemctl disable <service-name>
```

## License
MIT
