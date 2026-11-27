# Enterprise Linux System Health Checker

An enterprise-grade, lightweight, and robust Linux system health check and diagnostic toolkit written in Bash. Designed for System Administrators, DevOps engineers, and SREs to automate system diagnostics, performance auditing, and logging.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Bash Shell](https://img.shields.io/badge/Shell-Bash-blue.svg)](https://www.gnu.org/software/bash/)

---

## Features

- **Comprehensive Diagnostics**: Monitors CPU, Memory, Disk, Network interfaces, and System Uptime.
- **Service Health Auditing**: Automatically verifies the status of critical system services (`ssh`, `cron`, `docker`, `nginx`).
- **Automated Logging**: Generates timestamped diagnostic reports in a dedicated `./logs/` directory.
- **Configurable Thresholds**: Easily customize alert thresholds via `config/health-check.conf`.
- **Zero Heavy Dependencies**: Relies entirely on native POSIX/Linux utilities (`awk`, `grep`, `df`, `free`, `ip`, `systemctl`).

---

## Folder Structure

```text
linux-system-health-checker/
├── bin/
│   └── healthcheck.sh           # Main diagnostic script
├── config/
│   └── health-check.conf        # Configuration and thresholds
├── docs/
│   ├── INSTALLATION.md          # Installation guide
│   └── How-It-Works.md          # Detailed technical explanation
├── logs/                        # Generated health check reports
├── .github/
│   └── workflows/
│       └── health-check.yml     # GitHub Actions CI/CD pipeline
├── LICENSE                      # MIT License
└── README.md                    # Project documentation
```

---

## Installation & Quick Start

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/linux-system-health-checker.git
   cd linux-system-health-checker
   ```

2. **Make the script executable:**
   ```bash
   chmod +x bin/healthcheck.sh
   ```

3. **Run the health check:**
   ```bash
   sudo ./bin/healthcheck.sh
   ```

---

## Automation (Cron / Systemd)

To run daily health checks automatically at midnight, add the following cron job:

```cron
0 0 * * * /path/to/linux-system-health-checker/bin/healthcheck.sh >/dev/null 2>&1
```

---

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for more information.
