#  Rent-a-Ride – End-to-End DevOps Project

##  Project Overview

Rent-a-Ride is a vehicle rental web application that allows users to explore and book vehicles online. This project focuses on implementing an end-to-end DevOps workflow to automate application building, testing, containerization, deployment, infrastructure provisioning and monitoring.

The application is enhanced with modern DevOps tools and AWS cloud services to achieve a more reliable, scalable and automated deployment process.

##  Project Objectives

- Automate application build and deployment using Jenkins.
- Containerize frontend and backend using Docker.
- Manage source code using Git and GitHub.
- Provision AWS infrastructure using Terraform.
- Automate server configuration using Ansible.
- Deploy and manage containers using Kubernetes.
- Implement monitoring using Prometheus and Grafana.
- Perform Docker image vulnerability scanning using Trivy.
- Reduce manual deployment efforts through CI/CD automation.

##  Technologies Used

| Category | Tools |
|---|---|
| Version Control | Git, GitHub |
| Frontend | React.js, Vite |
| Backend | Node.js, Express.js |
| Database | MongoDB |
| CI/CD | Jenkins |
| Containerization | Docker, Docker Compose |
| Container Registry | Docker Hub |
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Container Orchestration | Kubernetes |
| Web Server | Nginx |
| Monitoring | Prometheus, Grafana |
| Security Scanning | Trivy |
| Operating System | Ubuntu Linux |

##  DevOps Architecture

```text
             Developer
                 |
                 v
             GitHub Repo
                 |
                 v
               Jenkins
                 |
          +------+------+
          |      |      |
          v      v      v
        Build   Test   Trivy
          |      |      |
          +------+------+
                 |
                 v
            Docker Build
                 |
                 v
             Docker Hub
                 |
                 v
          AWS Infrastructure
              Terraform
                 |
                 v
            AWS EC2 Server
                Ansible
                 |
                 v
           Docker / Kubernetes
                 |
                 v
               Nginx
                 |
          +------+------+
          |             |
          v             v
       Frontend       Backend
          |             |
          |          MongoDB
          |
          v
        Users

        Monitoring
             |
       +-----+-----+
       |           |
       v           v
   Prometheus   Grafana
```

##  Project Structure

```text
Rent-a-Ride/
│
├── backend/
├── client/
│
├── docker/
│   ├── backend/
│   │   └── Dockerfile
│   └── frontend/
│       └── Dockerfile
│
├── nginx/
│   └── default.conf
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── ansible/
│   ├── inventory.ini
│   └── playbook.yml
│
├── kubernetes/
│   ├── namespace.yaml
│   ├── backend-deployment.yaml
│   ├── backend-service.yaml
│   ├── frontend-deployment.yaml
│   └── frontend-service.yaml
│
├── monitoring/
│   ├── prometheus/
│   │   └── prometheus.yml
|   ├── grafana/
|   |     ├── provisioning/
|   |     |       ├── datasources/
|   |     |       |       └── prometheus.yml
|   |     |       └── dashboards/
|   |     |              └── dashboard.yml
|   |     └── dashboards/
|   |             └── rentaride-dashboard.json
│   └── docker-compose.monitoring.yml
│
├── scripts/
│   ├── deploy.sh
│   ├── backup.sh
│   ├── health_check.sh
│   └── install_dependencies.sh
│
├── Jenkinsfile
├── docker-compose.yml
├── .gitignore
└── README.md
```

##  Implementation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/nishantbaul/Rent-a-vehicle

cd Rent-a-Ride
```

### 2. Run the Application Locally

Install backend dependencies:

```bash
cd backend
npm install
```

Start backend:

```bash
npm run dev
```

Open another terminal:

```bash
cd client
npm install
npm run dev
```

Configure the required environment variables for MongoDB, authentication, Cloudinary and email services.

### 3. Docker Containerization

Build backend image:

```bash
docker build -f docker/backend/Dockerfile -t rentaride-backend:v1 .
```

Build frontend image:

```bash
docker build -f docker/frontend/Dockerfile -t rentaride-frontend:v1 .
```

Run containers using Docker Compose:

```bash
docker compose up -d --build
```

Check running containers:

```bash
docker ps
```

### 4. AWS Infrastructure Provisioning Using Terraform

Terraform is used to automate AWS infrastructure creation.

Infrastructure includes:

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance

Commands:

```bash
cd terraform

terraform init

terraform fmt

terraform validate

terraform plan

terraform apply
```

### 5. Server Configuration Using Ansible

Ansible automates EC2 server configuration and software installation.

```bash
cd ansible

ansible -i inventory.ini webservers -m ping

ansible-playbook -i inventory.ini playbook.yml
```

### 6. CI/CD Pipeline Using Jenkins

Jenkins automates the application delivery process.

Pipeline stages:

1. Source Code Checkout
2. Dependency Installation
3. Application Testing
4. Frontend Build
5. Docker Image Build
6. Trivy Security Scan
7. Docker Hub Image Push
8. Application Deployment

Configure the GitHub repository and required credentials in Jenkins before executing the pipeline.

### 7. AWS EC2 Deployment

Deploy the Docker containers on AWS EC2.

```bash
docker pull YOUR_DOCKERHUB_USERNAME/rentaride-backend:v1

docker pull YOUR_DOCKERHUB_USERNAME/rentaride-frontend:v1
```

Start the application using the configured Docker Compose deployment or deployment scripts.


```

### 8. Kubernetes Deployment

Kubernetes is used to manage application containers.

Deploy application resources:

```bash
kubectl apply -f kubernetes/namespace.yaml

kubectl apply -f kubernetes/
```

Check pods:

```bash
kubectl get pods -n rentaride
```

Check services:

```bash
kubectl get services -n rentaride
```

### 9. Monitoring Using Prometheus and Grafana

Prometheus collects infrastructure and container metrics.

Grafana provides dashboards to visualize monitoring data.

Monitoring includes:

- CPU utilization
- Memory utilization
- Disk usage
- Network traffic
- Container status
- Application health

##  Security Implementation

- Trivy image vulnerability scanning.
- Secure environment variable management.
- AWS Security Groups.
- SSH access restricted to authorized IP addresses.
- Jenkins credentials management.
- Avoid committing passwords and API keys to GitHub.

##  Expected Project Outcomes

- Automated application build and deployment.
- Consistent application environments using Docker.
- Automated AWS infrastructure provisioning.
- Reduced manual server configuration.
- Container orchestration using Kubernetes.
- Improved application visibility through monitoring.
- Early identification of container vulnerabilities.

##  Future Enhancements

- Implement AWS EKS for managed Kubernetes.
- Configure HTTPS using SSL certificates.
- Integrate AWS CloudWatch.
- Add automated database backup and recovery.
- Implement centralized logging using Loki.
- Introduce Helm charts for Kubernetes deployments.
- Add automated rollback strategies.
- Implement advanced DevSecOps practices.

## Learning Outcomes

Through this project, I gained practical experience with:

- Git and GitHub version control.
- Docker and container management.
- Jenkins CI/CD pipeline implementation.
- AWS cloud infrastructure.
- Terraform infrastructure automation.
- Ansible configuration management.
- Kubernetes container orchestration.
- Prometheus and Grafana monitoring.
- Trivy container security scanning.

##  Author

**Nishant Baul**

GitHub: https://github.com/nishantbaul/Rent-a-vehicle


##  Acknowledgements

Original application source code:

https://github.com/jeevan-aj/Rent-a-Ride

This repository builds upon the original Rent-a-Ride application and adds DevOps automation and deployment configurations.

---

**Note:** This is a learning and portfolio project. Update the implementation details, screenshots and outcomes to reflect the features you have actually completed and tested.