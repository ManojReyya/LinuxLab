# Lab 7: Apache HTTP Server and PHP

## Overview
This lab introduces Apache HTTP server configuration and PHP web development, learning to create and serve web pages on Linux.

## Learning Objectives
By completing this lab, you will be able to:
- Locate and configure the Apache daemon
- Start, stop, and restart Apache
- Change Apache daemon behavior through configuration
- Create and host HTML and PHP files
- Interact with the web server via terminal interface (lynx)
- Understand the hosts file and local DNS resolution
- Implement basic web authentication

## Prerequisites
- Completed: Labs 3-6
- Apache preinstalled (Slackware 13.37)
- PHP support configured
- Text editor proficiency (vi/vim)
- Understanding of HTTP basics

---

## [Exercise 7.1: Configuring Apache](exercise-7.1/)
**Duration**: ~15 minutes

Edit Apache configuration file and understand key settings.

**Key Concepts**:
- Apache configuration file location (/etc/httpd/httpd.conf)
- Configuration file syntax (comments with #)
- ServerName setting
- DocumentRoot directory
- PHP module integration

**Tasks**:
1. Find default ServerName value
2. Find default DocumentRoot
3. Enable PHP module support
4. Save configuration changes

---

## [Exercise 7.2: Running Apache](exercise-7.2/)
**Duration**: ~10 minutes

Start, stop, and manage the Apache daemon.

**Key Concepts**:
- httpd daemon control
- Configuration reloading
- Process monitoring
- Parent-child process relationships

**Commands**:
```bash
/etc/rc.d/rc.httpd start      # Start Apache
/etc/rc.d/rc.httpd stop       # Stop Apache
/etc/rc.d/rc.httpd restart    # Restart Apache
ps aux | grep httpd            # Check running
ps axl | egrep "httpd|PPID"   # Find parent PID
```

---

## [Exercise 7.3: Creating HTML Files](exercise-7.3/)
**Duration**: ~10 minutes

Create HTML files in DocumentRoot directory.

**Key Concepts**:
- index.html default file behavior
- File permissions for web servers
- File ownership
- HTML file structure

**Tasks**:
1. Check index.html permissions
2. Create test.html file
3. Understand DocumentRoot directory

---

## [Exercise 7.4: Viewing HTML via Terminal](exercise-7.4/)
**Duration**: ~15 minutes

Use lynx (terminal web browser) to view HTML files.

**Key Concepts**:
- CLI vs GUI applications
- localhost (127.0.0.1) loopback address
- lynx terminal browser
- Web page rendering in terminal

**Commands**:
```bash
lynx 127.0.0.1/test.html      # View HTML file
lynx http://localhost/file    # Via localhost
[=] button in lynx             # Show page info
[q] then [y] in lynx           # Exit lynx
```

---

## [Exercise 7.5: Creating PHP Files](exercise-7.5/)
**Duration**: ~10 minutes

Create and execute PHP scripts through Apache.

**Key Concepts**:
- PHP integration with Apache
- phpinfo() function
- PHP file execution
- Server-side scripting

**Basic PHP**:
```php
<?php
phpinfo();  // Display PHP information
?>
```

---

## [Exercise 7.6: Hosts File Configuration](exercise-7.6/)
**Duration**: ~10 minutes

Map hostnames to IP addresses locally.

**Key Concepts**:
- /etc/hosts file purpose
- Local DNS resolution
- 127.0.0.1 loopback
- Hostname mapping

**Edit /etc/hosts**:
```
127.0.0.1 localhost
127.0.0.1 www.example.com
```

---

## [Exercise 7.7: Optional Exercises](exercise-7.7/)
**Duration**: ~15 minutes (optional)

1. **DirectoryIndex Configuration**
   - Understanding file priority (index.php vs index.html)
   - Modifying DirectoryIndex settings
   - Testing priority

2. **HTTP Authentication**
   - Creating password files (.htpasswd)
   - Configuring basic authentication
   - htpasswd command
   - Authorization directives

---

## Quick Start

### 1. Make Apache Executable
```bash
chmod +x /etc/rc.d/rc.httpd
```

### 2. Start Apache
```bash
/etc/rc.d/rc.httpd start
ps aux | grep httpd
```

### 3. Navigate to DocumentRoot
```bash
# Find DocumentRoot from httpd.conf
grep "DocumentRoot" /etc/httpd/httpd.conf
cd /srv/httpd/htdocs/  # Default location
```

### 4. Create Test HTML
```bash
cat > test.html << 'EOF'
<html>
<head><title>Test</title></head>
<body>
<h1>Test Page</h1>
</body>
</html>
EOF
```

### 5. View in lynx
```bash
lynx 127.0.0.1/test.html
```

### 6. Create PHP File
```bash
cat > info.php << 'EOF'
<?php
phpinfo();
?>
EOF
```

### 7. View PHP
```bash
lynx 127.0.0.1/info.php
```

---

## Apache Configuration Reference

### Main Configuration File
- **Location**: /etc/httpd/httpd.conf
- **Format**: Key-value directives
- **Comments**: Lines starting with #
- **Sections**: <Directory>, <Location>, <VirtualHost>

### Important Directives

| Directive | Purpose | Example |
|-----------|---------|---------|
| ServerName | Server hostname | ServerName www.example.com |
| DocumentRoot | Web file directory | DocumentRoot /srv/httpd/htdocs |
| Listen | Port to listen on | Listen 80 |
| LoadModule | Load Apache module | LoadModule php5_module ... |
| DirectoryIndex | Default files | DirectoryIndex index.html index.php |
| Directory | Directory configuration | <Directory "/srv/httpd/htdocs"> |

### Common Modules
- **mod_php5**: PHP support
- **mod_ssl**: HTTPS/SSL
- **mod_auth**: Authentication
- **mod_rewrite**: URL rewriting

---

## Key Files and Directories

| Location | Purpose |
|----------|---------|
| /etc/httpd/httpd.conf | Main configuration |
| /etc/httpd/mod_php.conf | PHP module config |
| /etc/rc.d/rc.httpd | Apache daemon script |
| /srv/httpd/htdocs/ | Default DocumentRoot |
| /var/log/httpd/ | Apache log files |
| /etc/hosts | Local hostname mapping |

---

## Troubleshooting

### Apache Won't Start
```bash
# Check configuration syntax:
httpd -t

# Check error log:
tail -f /var/log/httpd/error_log

# Verify port 80 not in use:
netstat -tuln | grep :80
```

### Pages Not Loading
```bash
# Verify Apache is running:
ps aux | grep httpd

# Check file permissions:
ls -la /srv/httpd/htdocs/

# Fix file permissions:
chmod 644 /srv/httpd/htdocs/*.html
chmod 755 /srv/httpd/htdocs/
```

### PHP Shows Source Code
```bash
# PHP module not loaded
# Edit httpd.conf and add:
LoadModule php5_module modules/mod_php5.so

# Restart Apache:
/etc/rc.d/rc.httpd restart
```

### Can't Access from Windows
```bash
# Check firewall:
iptables -L | grep 80

# Check if Apache listening:
netstat -tuln | grep 80

# Find Linux IP:
ifconfig

# Access from Windows:
# Open browser: http://LINUX_IP/
```

---

## Assessment Requirements

**Required Deliverables**:
1. Complete exercises 7.1-7.6 (7.7 optional)
2. Document in logbook:
   - Apache configuration findings
   - Screenshots of HTML/PHP in lynx
   - hosts file modifications
   - Answers to exercise questions
3. Screenshots showing:
   - Apache running (ps output)
   - HTML file in lynx
   - PHP output in lynx
   - hosts file with entry

---

## Files and Structure

```
Lab7/
├── README.md (this file)
├── exercise-7.1/
│   ├── README.md
│   └── apache_config.sh
├── exercise-7.2/
│   ├── README.md
│   └── apache_control.sh
├── exercise-7.3/
│   ├── README.md
│   ├── test.html
│   └── create_html.sh
├── exercise-7.4/
│   ├── README.md
│   └── view_web.sh
├── exercise-7.5/
│   ├── README.md
│   ├── nse.php
│   └── create_php.sh
├── exercise-7.6/
│   ├── README.md
│   └── configure_hosts.sh
└── exercise-7.7/
    ├── README.md
    └── auth_setup.sh
```

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
