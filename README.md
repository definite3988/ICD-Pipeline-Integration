# ICD Pipeline Integration

**Automated Test Execution in CI/CD Pipelines**

---

## Project Overview
This project demonstrates how to integrate automated test execution into a CI/CD pipeline using **Docker**, **Jenkins**, and optionally **GitHub Actions**.  

It includes:  
- Dockerized Python tests for consistent execution  
- Automated pipeline integration  
- Test reporting and notifications via Slack/email  
- Parallel execution ready  

---

## Project Structure

icd-pipeline-integration/
├─ tests/ # Automated test scripts
│ └─ test_example.py
├─ Dockerfile # Docker image setup
├─ requirements.txt # Python dependencies
├─ Jenkinsfile # Jenkins pipeline configuration
└─ README.md


---

## Getting Started

### Prerequisites
- Docker installed  
- Python 3.11 installed (optional if using Docker)  
- Jenkins (optional for CI/CD integration)  
- Slack webhook (optional for notifications)  

### Run Tests Locally
```bash
docker build -t icd-test:latest .
docker run --rm icd-test:latest
```
### Jenkins Pipeline
1. Create a new Jenkins Pipeline project
2. Connect it to this GitHub repo
3. Add Slack plugin and webhook (optional)
4. Run pipeline → see test results in JUnit report

## Screenshots

### Local Test Run:
![alt text](image.png)

---

### Skills Showcased
* Scheduling automated test runs in CI/CD
* Dockerizing test environments for parallel execution
* Generating detailed test reports
* Slack/email notifications

### Optional: GitHub Actions
GitHub Actions workflow is included for CI/CD integration. See `.github/workflows/ci.yml.`