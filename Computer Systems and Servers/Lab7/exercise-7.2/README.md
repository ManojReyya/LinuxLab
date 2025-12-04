# Exercise 7.2: Running Apache

## Objective
Control Apache daemon and understand process management.

## Apache Control Commands

### Start Apache
```bash
chmod +x /etc/rc.d/rc.httpd    # Make executable first
/etc/rc.d/rc.httpd start
```

### Stop Apache
```bash
/etc/rc.d/rc.httpd stop
```

### Restart Apache
```bash
/etc/rc.d/rc.httpd restart
```

## Questions

### 1. Why Restart After Configuration Changes?

Apache reads its configuration file when it starts. Changing `httpd.conf` while Apache is running means:
- Existing connections use old settings
- New connections still use old settings (cached in memory)
- **Solution**: Restart to reload configuration

Alternative for graceful reload:
```bash
kill -HUP $(pidof httpd)    # Signal to reload
```

### 2. Understanding `ps aux | grep httpd`

**Breakdown**:
- **ps aux**: List all processes (a=all, u=user, x=no terminal)
- **grep httpd**: Filter lines containing "httpd"
- **|**: Pipe (send output to next command)

**Combined**: Show all running httpd processes

### 2b. Expected Output

**When httpd is running**:
```
root     12345  0.0  1.2 245000 18000 ?  Ss  10:30   0:00 /usr/sbin/httpd
nobody   12346  0.0  0.8 245000 12000 ?  S   10:30   0:00 /usr/sbin/httpd
nobody   12347  0.0  0.8 245000 12000 ?  S   10:30   0:00 /usr/sbin/httpd
```

**When httpd is NOT running**:
```
root     12500  0.0  0.1  10000   800 pts/0 S+  10:35   0:00 grep httpd
```
(Only the grep command itself, not httpd)

## Parent Process

### Command: `ps axl | egrep "httpd|PPID"`

This shows:
- PPID (Parent Process ID) column
- All httpd processes

### Understanding Process Hierarchy

```
Parent (root) httpd process
├── Child httpd (nobody)
├── Child httpd (nobody)
└── Child httpd (nobody)
```

**Why multiple processes?**
- Parent listens on port 80
- Children handle individual requests
- More efficient than single process

## Summary

| Task | Command |
|------|---------|
| Start | `/etc/rc.d/rc.httpd start` |
| Stop | `/etc/rc.d/rc.httpd stop` |
| Restart | `/etc/rc.d/rc.httpd restart` |
| Check running | `ps aux \| grep httpd` |
| Find parent PID | `ps axl \| egrep "httpd\|PPID"` |
