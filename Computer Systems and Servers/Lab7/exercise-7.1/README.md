# Exercise 7.1: Configuring Apache

## Objective
Understand Apache configuration file structure and enable PHP support.

## Tasks

### 1. Open httpd.conf
```bash
vi /etc/httpd/httpd.conf
```

### 2. Understanding Comments
Lines starting with `#` are comments - they explain configuration directives without being executed.

**Purpose of comments**:
- Document configuration
- Provide examples
- Explain options
- Keep disabled directives (commented out)

### 3. Find ServerName
Search in vi with: `?ServerName`

**Default Value**: Usually commented out or `www.example.com:80`

**Purpose**: Hostname for the server, used in HTTP headers and redirects

### 4. Find DocumentRoot  
Search with: `?DocumentRoot`

**Default Value**: `/srv/httpd/htdocs/` (in Slackware)

**Purpose**: Directory where web files (HTML, PHP, etc.) are stored

### 5. Enable PHP Module
Find and uncomment: `Include /etc/httpd/mod_php.conf`

**Change from**:
```
#Include /etc/httpd/mod_php.conf
```

**Change to**:
```
Include /etc/httpd/mod_php.conf
```

**Purpose**: Loads PHP module, enabling PHP script execution

## Configuration Example

```apache
ServerName www.example.com:80
DocumentRoot "/srv/httpd/htdocs"

# PHP support
Include /etc/httpd/mod_php.conf
```

## Summary

| Setting | Purpose |
|---------|---------|
| **ServerName** | Hostname Apache uses |
| **DocumentRoot** | Where web files stored |
| **Include mod_php.conf** | Enable PHP execution |

After editing, save with: `:wq`

Apache requires restart for changes to take effect.
