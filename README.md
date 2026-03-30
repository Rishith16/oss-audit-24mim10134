# Open Source Software Lab — Shell Scripts Collection

**Author:** Ayeti Rishith  
**Registration Number** 24MIM10134
**Course:** Open Source Software  
**Software Focus:** Python  



##  Overview

This project contains a collection of Linux shell scripts designed to explore system-level concepts, open-source software behavior, and practical command-line operations.  

Each script demonstrates a specific aspect of Linux system interaction such as system auditing, package inspection, logging, and automation.



##  Scripts Included

### 1. System Identity Report (`script1.sh`)
- Displays system information:
  - OS name, kernel version, hostname, uptime
- Shows Python installation details
- Confirms open-source license context



### 2. FOSS Package Inspector (`script2.sh`)
- Checks whether a package is installed (RPM-based systems)
- Displays:
  - Version
  - License
  - Summary
- Includes philosophy notes for selected open-source tools



### 3. Disk and Permission Auditor (`script3.sh`)
- Audits important system directories:
  - `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`
- Displays:
  - Permissions
  - Ownership
  - Disk usage
- Checks for Python configuration directories



### 4. Log File Analyzer (`script4.sh`)
- Analyzes log files for specific keywords
- Counts occurrences (default: "error")
- Displays last 5 matching lines
- Useful for debugging and monitoring



### 5. Open Source Manifesto Generator (`script5.sh`)
- Interactive script
- Generates a personalized open-source manifesto
- Saves output to a `.txt` file


##  Requirements

- Linux-based system (Ubuntu / CentOS / Fedora recommended)
- Bash shell
- Python installed (for script 1 relevance)
- RPM-based package manager (for script 2)



## How to Run

1. Make scripts executable:
```chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh```
2. Run scripts:

```./script1.sh
./script2.sh python3
./script3.sh
./script4.sh /var/log/syslog error
./script5.sh
```


## Output Examples

- Script 1: System and Python details printed to terminal
- Script 2: Package status and license info
- Script 3: Directory permissions and disk usage
- Script 4: Keyword analysis from log files
- Script 5: Generated manifesto saved as:
        ```manifesto_<username>.txt```
## Key Learning Outcomes

- Understanding Linux filesystem structure
- Working with shell scripting and automation
- Exploring open-source software concepts
- Analyzing logs and system behavior
- Applying permissions and security basics

## Limitations

- Script 2 works only on RPM-based systems (not APT without modification)
- Log file paths may vary across distributions
- Python configuration directories may not always exist

## Conclusion

This project demonstrates how open-source tools like Python integrate with Linux systems and how shell scripting can be used to analyze, automate, and understand system-level operations effectively.