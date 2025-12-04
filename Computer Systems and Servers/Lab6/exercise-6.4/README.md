# Exercise 6.4: Optional Exercises

## Overview
These optional exercises explore advanced email concepts: IMAP protocol and PGP encryption.

---

## Exercise 1: IMAP (Internet Message Access Protocol)

### Background: What is IMAP?

**IMAP** (Internet Message Access Protocol) is an advanced email protocol:
- **Version**: Currently IMAP4 (RFC 3501)
- **Port**: 143 (standard), 993 (IMAPS with SSL)
- **Alternative to**: POP3
- **Purpose**: Access mail on server without downloading

### Key Differences: POP3 vs IMAP

| Aspect | POP3 | IMAP |
|--------|------|------|
| **Operation** | Downloads to client | Accesses on server |
| **Mail Copy** | Local copy | On server |
| **Multiple Devices** | Sync problem | Seamless sync |
| **Bandwidth** | Downloads full mail | Selective download |
| **Offline Access** | Yes (after download) | Only downloaded parts |
| **Folder Management** | Limited | Full server-side folders |
| **Complexity** | Simple | More complex |
| **Common Use** | Desktop clients | Mobile + desktop |

### IMAP Advantages

1. **Multi-Device**
   - Check mail from multiple devices
   - All see same state
   - No duplication issues

2. **Server-Side Management**
   - Create folders on server
   - Move mail between folders
   - All devices see changes

3. **Selective Download**
   - Download headers only
   - Download full message later
   - Save bandwidth

4. **Offline Folders**
   - Cache mail locally
   - Work offline
   - Sync when reconnected

### IMAP Disadvantages

1. **Requires Network**
   - Can't fully work offline
   - Needs server connection
   - More bandwidth per request

2. **Storage**
   - Mail stays on server
   - Server storage costs
   - Quota limits

3. **Complexity**
   - More complex protocol
   - Slower than POP3
   - More CPU intensive

### IMAP Session Example

```
telnet localhost 143

* OK IMAP4rev1 server ready
A001 LOGIN bob bob
* FLAGS (\Answered \Flagged \Deleted \Seen \Draft)
* OK [PERMANENTFLAGS (\Answered \Flagged \Deleted \Seen \Draft)] Permanent flags
* OK [UIDVALIDITY 1234567890] UIDVALIDITY
* 5 EXISTS                    ; 5 messages
* 0 RECENT                    ; 0 new
* OK [UNSEEN 1] First unseen  ; Message 1 is unseen
A001 OK LOGIN completed

A002 SELECT INBOX
* 5 EXISTS
* 0 RECENT
* OK [UIDVALIDITY 1234567890] UIDVALIDITY
* OK [UIDNEXT 6] UIDNEXT
A002 OK SELECT completed

A003 FETCH 1 BODY.PEEK[HEADER]
* 1 FETCH (BODY[HEADER] {...})
A003 OK FETCH completed

A004 LOGOUT
* BYE IMAP4rev1 server terminating
A004 OK LOGOUT completed
```

### IMAP Features

| Feature | Purpose |
|---------|---------|
| **CREATE** | Create new folder |
| **DELETE** | Delete folder |
| **LIST** | List folders |
| **FETCH** | Get message(s) |
| **STORE** | Set flags |
| **SEARCH** | Search messages |
| **APPEND** | Save message to folder |
| **COPY** | Copy message to folder |
| **EXPUNGE** | Delete marked messages |

### Setting up IMAP

**Install IMAP Server**:
```bash
# Slackware:
# Install dovecot or cyrus-imapd

# Debian/Ubuntu:
sudo apt-get install dovecot-imapd

# CentOS/RHEL:
sudo yum install dovecot
```

**Enable in inetd** (if available):
```bash
# Edit /etc/inetd.conf
# Uncomment imap line

# Restart inetd:
sudo kill -HUP $(pidof inetd)
```

### When to Use IMAP vs POP3

**Use IMAP when**:
- Multiple devices accessing mail
- Want server-side folder management
- Mobile + desktop use
- Need to stay synchronized

**Use POP3 when**:
- Single device only
- Want full offline access
- Prefer simplicity
- Want mail downloaded locally

---

## Exercise 2: PGP Encryption

### Background: What is PGP?

**PGP** (Pretty Good Privacy):
- **Full name**: Pretty Good Privacy
- **Modern variant**: GnuPG (GPG) - open source
- **Purpose**: Encrypt/sign emails and files
- **Encryption**: Public key cryptography
- **Standard**: OpenPGP (RFC 4880)

### How PGP Works

#### Key Pairs
- **Public Key**: Shared with others, encrypts messages
- **Private Key**: Secret, decrypts messages
- **Anyone** can encrypt with public key
- **Only owner** can decrypt with private key

#### Process

**Encryption**:
```
Plaintext + Recipient's Public Key → Encrypted Message
```

**Decryption**:
```
Encrypted Message + Your Private Key → Plaintext
```

**Digital Signature**:
```
Message + Your Private Key → Signed Message
(Recipient uses your public key to verify)
```

### Key Concepts

| Concept | Meaning |
|---------|---------|
| **Public Key** | Share with everyone |
| **Private Key** | Keep secret |
| **Key Fingerprint** | Short key identifier |
| **Key Signing** | Verify someone's public key |
| **Trust Network** | Web of trust |
| **Keyserver** | Public key repository |

### PGP Email Workflow

#### Sending Encrypted Email
1. Get recipient's public key
2. Encrypt message with their public key
3. Send encrypted message
4. Recipient decrypts with their private key

#### Signing Email
1. Sign message with your private key
2. Send signed message
3. Recipient verifies with your public key
4. Proves message came from you

### Using GPG (GnuPG)

#### Generate Key Pair
```bash
gpg --gen-key

# Interactive process:
# 1. Select key type (RSA usually)
# 2. Key size (2048 or 4096 bits)
# 3. Validity period
# 4. Name and email
# 5. Passphrase (protect private key)
```

#### List Keys
```bash
gpg --list-keys               # Public keys
gpg --list-secret-keys        # Private keys
```

#### Export Public Key
```bash
gpg --export -a bob > bob.key  # To file
gpg --export -a bob           # To screen
```

#### Encrypt File
```bash
gpg -e -r bob@localhost file.txt
# Creates file.txt.gpg

# Decrypt:
gpg -d file.txt.gpg
```

#### Sign Message
```bash
gpg --clearsign file.txt
# Creates file.txt.asc (text signature)

# Verify:
gpg --verify file.txt.asc
```

#### Encrypt and Sign
```bash
gpg -e -s -r bob@localhost file.txt
```

### Integrating with Email

#### Using mutt with GPG
```bash
mutt -e 'set pgp_default_version=gpg'

# In mutt compose:
# Ctrl+K: Include public key
# Ctrl+P: Select PGP operation (encrypt/sign/both)
```

#### Using Thunderbird with GPG
- Install Enigmail extension
- Configure GPG/PGP
- Compose window has encryption options
- Automatically sign/encrypt

#### Command Line Signing/Encrypting
```bash
# Create message file
echo "Secret message" > message.txt

# Encrypt for bob
gpg -e -r bob@localhost message.txt
# Creates message.txt.gpg

# Bob receives and decrypts:
gpg message.txt.gpg
# Prompts for passphrase
# Outputs plaintext message
```

### Security Considerations

#### Strong Passphrases
- ✓ Long (20+ characters)
- ✓ Mix of character types
- ✓ Not dictionary words
- ✗ Don't write down
- ✗ Don't share

#### Key Management
- **Backup**: Backup private key securely
- **Expiration**: Set key expiration date
- **Revocation**: Create revocation certificate
- **Storage**: Keep private key secure

#### Trust Issues
- Only use keys you've verified
- Use key signing parties
- Check key fingerprints
- Use key servers cautiously

### PGP Limitations

1. **Complexity**
   - Learning curve
   - Key management overhead
   - Not trivial for average user

2. **Adoption**
   - Not widely used
   - Email system support varies
   - Legacy compatibility issues

3. **Usability**
   - Passwords/passphrases needed
   - Key distribution
   - Lost key = lost access

### Modern Alternatives

| Alternative | Purpose |
|-------------|---------|
| **TLS/SSL** | Transport layer encryption (easier) |
| **S/MIME** | Certificate-based email security |
| **STARTTLS** | Upgrades SMTP to encrypted |
| **PGP/GPG** | End-to-end encryption (most secure) |

### When to Use PGP

**Use PGP when**:
- Maximum security needed
- Don't want mail server to see content
- Sending sensitive information
- Need digital signatures
- Complying with security policies

**Don't use PGP when**:
- Simplicity is priority
- Recipients don't support it
- Sender/recipient issues acceptable
- TLS/SSL is sufficient

---

## Summary: Email Security Comparison

| Method | Encryption | Auth | Ease | Use |
|--------|-----------|------|------|-----|
| **Plain SMTP** | None | None | Easy | Legacy |
| **SMTP-AUTH** | None | Yes | Easy | Basic |
| **TLS/SSL** | Transport | Maybe | Easy | Recommended |
| **S/MIME** | Full | Cert | Medium | Corporate |
| **PGP/GPG** | Full | Key | Hard | Maximum security |

---

## Research Tasks

### 1. IMAP Research

Investigate:
- How are IMAP folders stored on server?
- What's UIDVALIDITY used for?
- How do IMAP sync issues occur?
- Compare IMAP4rev1 to older IMAP2/3

### 2. PGP Research

Investigate:
- What is the "Web of Trust"?
- How do key signing parties work?
- What's the difference between X.509 and OpenPGP?
- How does PGP key recovery work if private key is lost?

### 3. Email Security Research

Investigate:
- What is DKIM and how does it work?
- What is SPF records?
- What is DMARC?
- How do these prevent email spoofing?

### 4. Implementation Project

Set up:
- Generate PGP keypair
- Export public key
- Encrypt a test message
- Sign a test message
- Share public key with classmate
- Exchange encrypted messages

---

## Files in This Exercise
- `README.md` - This file with IMAP and PGP information
- `pgp_setup.sh` - Optional script for GPG setup
- `imap_reference.txt` - IMAP command reference
