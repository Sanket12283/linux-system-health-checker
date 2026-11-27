# Installation Guide

## Prerequisites

- Linux OS (Ubuntu/Debian, RHEL/CentOS/Rocky, Alpine)
- Bash 4.0 or higher
- Standard utilities: `awk`, `grep`, `df`, `free`, `ip`, `systemctl`, `ps`

## Step-by-Step Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/linux-system-health-checker.git
   cd linux-system-health-checker
   ```

2. **Configure Settings:**
   Open `config/health-check.conf` to adjust warning thresholds or monitored services.

3. **Set Permissions:**
   ```bash
   chmod +x bin/healthcheck.sh
   ```

4. **Execute:**
   ```bash
   sudo ./bin/healthcheck.sh
   ```
