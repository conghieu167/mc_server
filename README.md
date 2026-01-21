# Linux (Ubuntu) Minecraft Server 
**Role:** System Administrator | **Tech Stack:** Ubuntu, Bash, Java, Systemd

## 1. Project Overview
* Deploying and running a high-performance minecraft server on Linux. The system is optimized for High concurrency, High Availability.
## 2. Architecture & Features
* **OS:** Ubuntu Server 22.04 LTS.
* **Security:** * Dedicated User (Non-root execution).
    * UFW Firewall (Allow only SSH & App port).
    * SSH Hardening (Disable Root Login).
* **Performance:** * Custom JVM Flags (Aikar's Flags) for G1GC Optimization.
    * PaperMC Core for multi-threading handling.
* **Automation:**
    * Auto-restart on crash (Systemd Service).
    * Automated Daily Backup with 7-day Retention Policy.

## 3. Configuration Details in files
