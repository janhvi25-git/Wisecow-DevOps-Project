# Wisecow DevOps Project

A containerized application deployed using **Docker and Kubernetes**, demonstrating practical DevOps concepts including containerization, orchestration, deployment and service exposure.

## Project Overview

The Wisecow DevOps Project demonstrates how to package an application into a Docker container and deploy it using Kubernetes.

The project uses Docker to build and run the application in an isolated environment and Kubernetes to manage application deployment and networking.

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Amazon Linux) | Cloud environment |
| AWS EC2 | Application development and testing |
| Docker | Application containerization |
| Kubernetes | Container orchestration |
| Git | Version control |
| GitHub | Source code management |

## Project Architecture

```text
             Developer
                 |
                 v
             Git / GitHub
                 |
                 v
              Dockerfile
                 |
                 v
           Docker Image
                 |
                 v
          Docker Container
                 |
                 v
             Kubernetes
                 |
          +------+------+
          |             |
          v             v
      Deployment      Service
          |             |
          v             v
       Application   Network Access
```

## Project Structure

```text
Wisecow-DevOps-Project/
│
├── Dockerfile
│
├── .gitignore
│
├── README.md
│
└── k8s/
    ├── deployment.yaml
    └── service.yaml
```

## Implementation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/janhvi25-git/Wisecow-DevOps-Project.git
```

Navigate into the project:

```bash
cd Wisecow-DevOps-Project
```

### 2. Build the Docker Image

```bash
docker build -t wisecow-app:v1 .
```

Verify the image:

```bash
docker images
```

### 3. Run the Docker Container

```bash
docker run -d --name wisecow-container -p 8080:4499 wisecow-app:v1
```

**Note:** Adjust the container port according to the port configured in your Dockerfile and application.

Check running containers:

```bash
docker ps
```

### 4. Kubernetes Deployment

Apply the Kubernetes deployment configuration:

```bash
kubectl apply -f k8s/deployment.yaml
```

Check the deployment:

```bash
kubectl get deployments
```

Check the pods:

```bash
kubectl get pods
```

### 5. Kubernetes Service

Apply the service configuration:

```bash
kubectl apply -f k8s/service.yaml
```

Check the service:

```bash
kubectl get services
```

### 6. Verify the Application

Check the status of your Kubernetes resources:

```bash
kubectl get all
```

Access the application using the endpoint and port configured in your Kubernetes Service.

## Useful Docker Commands

```bash
docker ps
docker images
docker logs wisecow-container
docker stop wisecow-container
docker rm wisecow-container
```

## Useful Kubernetes Commands

```bash
kubectl get pods
kubectl get deployments
kubectl get services
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl delete -f k8s/
```

## Key Learning Outcomes

- Understanding Docker image creation using Dockerfiles.
- Building and running Docker containers.
- Understanding container port mapping.
- Writing Kubernetes Deployment and Service YAML files.
- Deploying containerized applications on Kubernetes.
- Managing Kubernetes pods, deployments and services.
- Using Git and GitHub for version control.
- Understanding practical DevOps deployment workflows.

## Future Improvements

- Implement CI/CD using GitHub Actions.
- Publish Docker images to Docker Hub.
- Automate Kubernetes deployments.
- Implement monitoring and logging.
- Deploy the application using a cloud hosting platform.

## Author

**Janhvi Bhoyar**

GitHub: https://github.com/janhvi25-git

Project Repository: https://github.com/janhvi25-git/Wisecow-DevOps-Project

---

⭐ If you find this project useful, feel free to explore the repository and learn from the implementation.# Wisecow DevOps Project

A containerized application deployed using **Docker and Kubernetes**, demonstrating practical DevOps concepts including containerization, orchestration, deployment and service exposure.

## Project Overview

The Wisecow DevOps Project demonstrates how to package an application into a Docker container and deploy it using Kubernetes.

The project uses Docker to build and run the application in an isolated environment and Kubernetes to manage application deployment and networking.

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Amazon Linux) | Cloud environment |
| AWS EC2 | Application development and testing |
| Docker | Application containerization |
| Kubernetes | Container orchestration |
| Git | Version control |
| GitHub | Source code management |

## Project Architecture

```text
             Developer
                 |
                 v
             Git / GitHub
                 |
                 v
              Dockerfile
                 |
                 v
           Docker Image
                 |
                 v
          Docker Container
                 |
                 v
             Kubernetes
                 |
          +------+------+
          |             |
          v             v
      Deployment      Service
          |             |
          v             v
       Application   Network Access
```

## Project Structure

```text
Wisecow-DevOps-Project/
│
├── Dockerfile
│
├── .gitignore
│
├── README.md
│
└── k8s/
    ├── deployment.yaml
    └── service.yaml
```

## Implementation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/janhvi25-git/Wisecow-DevOps-Project.git
```

Navigate into the project:

```bash
cd Wisecow-DevOps-Project
```

### 2. Build the Docker Image

```bash
docker build -t wisecow-app:v1 .
```

Verify the image:

```bash
docker images
```

### 3. Run the Docker Container

```bash
docker run -d --name wisecow-container -p 8080:4499 wisecow-app:v1
```

**Note:** Adjust the container port according to the port configured in your Dockerfile and application.

Check running containers:

```bash
docker ps
```

### 4. Kubernetes Deployment

Apply the Kubernetes deployment configuration:

```bash
kubectl apply -f k8s/deployment.yaml
```

Check the deployment:

```bash
kubectl get deployments
```

Check the pods:

```bash
kubectl get pods
```

### 5. Kubernetes Service

Apply the service configuration:

```bash
kubectl apply -f k8s/service.yaml
```

Check the service:

```bash
kubectl get services
```

### 6. Verify the Application

Check the status of your Kubernetes resources:

```bash
kubectl get all
```

Access the application using the endpoint and port configured in your Kubernetes Service.

## Useful Docker Commands

```bash
docker ps
docker images
docker logs wisecow-container
docker stop wisecow-container
docker rm wisecow-container
```

## Useful Kubernetes Commands

```bash
kubectl get pods
kubectl get deployments
kubectl get services
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl delete -f k8s/
```

## Key Learning Outcomes

- Understanding Docker image creation using Dockerfiles.
- Building and running Docker containers.
- Understanding container port mapping.
- Writing Kubernetes Deployment and Service YAML files.
- Deploying containerized applications on Kubernetes.
- Managing Kubernetes pods, deployments and services.
- Using Git and GitHub for version control.
- Understanding practical DevOps deployment workflows.

## Future Improvements

- Implement CI/CD using GitHub Actions.
- Publish Docker images to Docker Hub.
- Automate Kubernetes deployments.
- Implement monitoring and logging.
- Deploy the application using a cloud hosting platform.

## Author

**Janhvi Bhoyar**

GitHub: https://github.com/janhvi25-git

Project Repository: https://github.com/janhvi25-git/Wisecow-DevOps-Project

---

