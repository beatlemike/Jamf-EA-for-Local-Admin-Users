<img src="Local%20Admins%20EA%20Icon.png" alt="Local Admins EA" width="128">

# Get Local Admin Users
![platform][platform-Jamf-shield] ![language][language-zshell-shield]

**macOS** extension attribute for use in **Jamf** that reports which local user accounts have administrator privileges.

---

## Overview

| Extension Attribute | Read-Only | Excludes Service Accounts |
|---------------------|-----------|---------------------------|
| [Get Local Admin Users](Get%20Local%20Admin%20Users.zsh) | ✅ | ✅ |

---

## Table of Contents

- [What It Does](#what-it-does)
- [Where It Looks](#where-it-looks)
- [How It Works](#how-it-works)
- [Usage](#usage)
- [Notes for Developers](#notes-for-developers)

---

## What It Does

- Reads the members of the local `admin` group
- Skips system and management accounts
- Returns the remaining admins as a comma-separated list
- Returns `None found` when no other admins exist

---

## Where It Looks

**Local admin group:**
```
/usr/bin/dscl . -read /Groups/admin GroupMembership
```

**Excluded accounts:**
- `root`
- `_mbsetupuser`

---

## How It Works

1. **Collect Admin Users**
   - Reads `GroupMembership` from the local `admin` group with `dscl` and splits it into an array

2. **Filter Excluded Accounts**
   - Loops through each member and adds it to the result unless it matches an excluded account

3. **Clean Up the Result**
   - Strips the trailing comma and space
   - Sets the result to `None found` if nothing is left

4. **Report to Jamf**
   - Echoes the result inside `<result></result>` tags for Jamf to collect

---

## Usage

Intended to be deployed as a Jamf extension attribute:

- Input type: Script, data type: String
- Runs as root during inventory update on all managed Mac computers
- No logged-in user required

---

## Notes for Developers

- Excluded accounts live in the `excluded_users` array in the Excluded Accounts section; add or remove names there
- Only reads `GroupMembership` (short names added directly to the group); admins granted through nested groups (e.g. AD groups) won't show up
- Example output: `<result>jdoe, asmith</result>` or `<result>None found</result>`

[platform-Jamf-shield]: https://img.shields.io/badge/platform-Jamf-blue
[language-zshell-shield]: https://img.shields.io/badge/language-zshell-green
