# DevOps Projects – Docker, Kubernetes & Bash Automation

A collection of practical DevOps projects demonstrating containerization, orchestration, Linux system administration, and Bash scripting automation.

This repository contains three projects:

1. **Wisecow Application Deployment using Docker and Kubernetes**
2. **Linux System Health Monitoring using Bash**
3. **Log File Analyzer using Bash**

---

# 1. Wisecow DevOps Project

## Project Overview

The Wisecow DevOps Project demonstrates how to package an application into a Docker container and deploy it using Kubernetes.

It covers containerization, orchestration, deployment, and service exposure.

## Application Screenshot

![Wisecow Application Screenshot](wisecow-application.png)

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Amazon Linux) | Cloud environment |
| AWS EC2 | Application development and testing |
| Docker | Application containerization |
| Kubernetes | Container orchestration |
| Git | Version control |
| GitHub | Source code management |

## Project Structure

```text
Wisecow-DevOps-Project/
│
├── Dockerfile
├── README.md
├── wisecow-application.png
│
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
│
├── system-monitor/
│   └── system_monitor.sh
│
└── Log-File-Analyzer/
    ├── access.log
    └── log_analyzer.sh
```

## Implementation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/janhvi25-git/Wisecow-DevOps-Project.git
cd Wisecow-DevOps-Project
```

### 2. Build Docker Image

```bash
docker build -t wisecow-app:v1 .
```

### 3. Run Docker Container

```bash
docker run -d --name wisecow-container -p 8080:4499 wisecow-app:v1
```

**Note:** Adjust the container port according to the port configured in your Dockerfile and application.

### 4. Kubernetes Deployment

```bash
kubectl apply -f k8s/deployment.yaml
kubectl get deployments
kubectl get pods
```

### 5. Kubernetes Service

```bash
kubectl apply -f k8s/service.yaml
kubectl get services
```

### 6. Verify Application

```bash
kubectl get all
```

Access the application using the endpoint and port configured in your Kubernetes Service.

## Key Learning Outcomes

- Docker image creation using Dockerfiles.
- Building and running Docker containers.
- Container port mapping.
- Kubernetes Deployment and Service configuration.
- Container orchestration.
- Application deployment and networking.

---

# 2. Linux System Health Monitoring Script

## Project Overview

The System Health Monitoring project is a Bash automation script designed to monitor the health of a Linux system.

It checks important system resources and generates alerts whenever resource usage exceeds predefined thresholds.

## Objectives

- Monitor CPU utilization.
- Monitor memory utilization.
- Check disk space usage.
- Count running processes.
- Generate alerts when thresholds are exceeded.
- Store monitoring results in a log file.

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Amazon Linux) | Operating system |
| Bash Scripting | Automation |
| df | Disk usage monitoring |
| free | Memory monitoring |
| ps | Process monitoring |
| /proc/stat | CPU usage calculation |

## Project Structure

```text
system-monitor/
│
├── system_monitor.sh
└── system_health.log
```

## Monitoring Thresholds

| Metric | Threshold |
|---|---|
| CPU Usage | Above 80% |
| Memory Usage | Above 80% |
| Disk Usage | Above 80% |
| Running Processes | Above 200 |

## Implementation Steps

### 1. Navigate to the Project Directory

```bash
cd system-monitor
```

### 2. Give Execution Permission

```bash
chmod +x system_monitor.sh
```

### 3. Execute the Script

```bash
./system_monitor.sh
```

### 4. Check Monitoring Logs

```bash
cat system_health.log
```

## Expected Output

```text
=================================
     SYSTEM HEALTH MONITOR
=================================

CPU Usage: 15%
Memory Usage: 42%
Disk Usage: 35%
Running Processes: 95

---------- ALERT REPORT ----------

OK: CPU Usage is normal.
OK: Memory Usage is normal.
OK: Disk Usage is normal.
OK: Running Processes is normal.

Monitoring completed.
```

*Actual values depend on the Linux system.*

## Key Learning Outcomes

- Linux system monitoring.
- Bash scripting and automation.
- CPU, RAM, and disk utilization.
- Linux process management.
- Conditional statements and functions.
- Log file generation and alert handling.
- Linux file permissions.

---

# 3. Log File Analyzer Using Bash

## Project Overview

The Log File Analyzer is a Bash scripting project that analyzes web server access logs and generates a summarized report.

It helps identify HTTP errors, frequently requested pages, and IP addresses generating the most requests.

## Objectives

- Count total HTTP requests.
- Identify successful HTTP requests (200).
- Count page not found errors (404).
- Identify server errors (500).
- Find IP addresses with the highest number of requests.
- Identify the most requested web pages.

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Amazon Linux) | Operating system |
| Bash Scripting | Automation |
| AWK | Log data extraction |
| Sort | Sorting log data |
| Uniq | Counting repeated entries |
| WC | Counting records |

## Project Structure

```text
Log-File-Analyzer/
│
├── access.log
└── log_analyzer.sh
```

## Implementation Steps

### 1. Navigate to the Project Directory

```bash
cd Log-File-Analyzer
```

### 2. Give Execution Permission

```bash
chmod +x log_analyzer.sh
```

### 3. Execute the Script

```bash
./log_analyzer.sh
```

### 4. Analyze the Log File

The script reads the `access.log` file and generates a report containing HTTP status codes, IP address statistics, and frequently requested pages.

## Expected Output

```text
================================
       LOG FILE ANALYZER
================================

Total Requests: 9
Successful Requests (200): 6
Not Found Errors (404): 2
Server Errors (500): 1

Most Active IP Addresses:

4 192.168.1.10
3 192.168.1.11
2 192.168.1.12

Most Requested Pages:

3 /index.html
2 /about.html
2 /missing.html
1 /contact.html
1 /error.html

Log Analysis Completed!
```

*The output is based on the sample access.log file.*

## Key Learning Outcomes

- Bash scripting for log analysis.
- Understanding web server access logs.
- HTTP status code analysis.
- Extracting data using AWK.
- Sorting and counting records.
- Identifying frequently requested pages.
- Basic troubleshooting and error analysis.

---

# Technologies Used Across Projects

| Technology | Application |
|---|---|
| Linux | Server administration |
| AWS EC2 | Cloud environment |
| Docker | Containerization |
| Kubernetes | Container orchestration |
| Bash | Automation and scripting |
| Git | Version control |
| GitHub | Source code management |

# Overall Learning Outcomes

Through these projects, I gained practical experience in:

- Linux system administration and monitoring.
- Docker image creation and container management.
- Kubernetes deployments and services.
- Bash scripting and automation.
- System resource monitoring.
- Web server log analysis.
- Application deployment and troubleshooting.
- Git and GitHub version control.

# Future Improvements

- Implement CI/CD using GitHub Actions.
- Publish Docker images to Docker Hub.
- Automate Kubernetes deployments.
- Schedule system monitoring using Cron jobs.
- Extend monitoring with email alerts.
- Analyze real-time web server logs.
- Implement Prometheus and Grafana monitoring.

---

# Author

**Janhvi Bhoyar**

GitHub: https://github.com/janhvi25-git

Project Repository: https://github.com/janhvi25-git/Wisecow-DevOps-Project

