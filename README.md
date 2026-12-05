
# Bash Scripting

A collection of Bash scripts for Linux system administration and web server automation.

The repository includes small scripting exercises as well as practical scripts for network detection, web setup, Apache/HTTPD monitoring, and cross-platform web deployments.

## Featured Scripts

### Active Network Interface Check

`active_network.sh` checks the system for active network interfaces using `ip addr show`.

- Reports when one or two active interfaces are found
- Reports when multiple active interfaces are found
- Reports when no active interface is detected
- Suggests running `ip addr show` for detailed interface information

```bash
bash active_network.sh
```

### Web Setup Scripts

These scripts automate installation and deployment for an HTTPD web server on RPM-based Linux systems.

#### `websetup.sh`

A basic HTTPD deployment script that:

- Installs `httpd`, `wget`, `zip`, and `unzip`
- Starts and enables the HTTPD service
- Downloads and extracts a Tooplate website template
- Copies the website files into `/var/www/html/`
- Restarts HTTPD
- Removes the temporary deployment directory

```bash
bash websetup.sh
```

#### `var_websetup.sh`

An improved version that stores package names, service names, template URLs, and artifact names in variables. This makes the script easier to update and maintain.

```bash
bash var_websetup.sh
```

#### `args_websetup.sh`

A configurable deployment script that accepts the template URL and artifact name as positional arguments.

```bash
bash args_websetup.sh "<template-url>" "<artifact-name>"
```

For example:

```bash
bash args_websetup.sh "https://www.tooplate.com/zip-templates/2171_spatial_diorama.zip" "2171_spatial_diorama"
```

### HTTPD Monitor

`httpd_monitor/monitor.sh` checks and maintains the HTTPD service:

- Reports the HTTPD version and installation state
- Checks whether the HTTPD process is running
- Installs HTTPD when it is missing
- Starts HTTPD when it is stopped
- Checks whether HTTPD is enabled at boot
- Enables the service when it is disabled
- Stops with an error if installation or service setup fails

Run it with:

```bash
cd httpd_monitor
bash monitor.sh
```

### Multi-OS Web Setup

`multi_os_websetup.sh` adapts web server installation and startup to the detected Linux package manager:

- Uses `yum` and `httpd` on RPM-based systems
- Uses `apt-get` and `apache2` on Debian/Ubuntu-based systems
- Installs the required download and archive tools
- Starts and enables the selected web service
- Downloads and deploys a website template
- Restarts the web service
- Removes temporary deployment files

```bash
bash multi_os_websetup.sh
```

## Other Practice Scripts

The repository also contains small Bash exercises covering variables, command substitution, arguments, conditionals, loops, user input, and system information. These scripts are intended to support the learning process and supplement the automation projects above.

## Prerequisites

- Linux, macOS, or Windows Subsystem for Linux (WSL)
- Bash shell
- Basic knowledge of Linux commands
- Git
- `sudo` access for scripts that install or configure system packages
- `wget`, `zip`, and `unzip` as required by the web deployment scripts

## Getting Started

Clone the repository:

```bash
git clone https://github.com/NadhirHajireen/Bash-Scripting.git
```

Navigate to the repository:

```bash
cd Bash-Scripting
```

Make a script executable:

```bash
chmod +x script.sh
```

Run a script:

```bash
./script.sh
```

Or run it explicitly with Bash:

```bash
bash script.sh
```

## Resources

- [GNU Bash Reference Manual](https://www.gnu.org/software/bash/manual/)
- [ShellCheck](https://www.shellcheck.net/)
- [Bash Guide](https://mywiki.wooledge.org/BashGuide)

## Repository Status

This repository is continuously updated as I explore new Bash scripting concepts and develop practical automation skills.

---

**Learn. Script. Automate. Repeat.**