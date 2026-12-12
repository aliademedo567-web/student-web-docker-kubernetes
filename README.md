# Student Web App — Docker & Kubernetes

A small static website used to demonstrate building a Docker image, running a container, publishing the image to Docker Hub, and deploying it to Kubernetes with **3 replicas**.

## Project files

- `index.html` — webpage structure
- `style.css` — page styling
- `script.js` — click counter interaction
- `Dockerfile` — builds the Nginx-based Docker image
- `deployment.yaml` — Kubernetes Deployment with 3 replicas

## Requirements

- Docker Desktop (or Docker Engine)
- A Docker Hub account
- Kubernetes enabled in Docker Desktop, or a Kubernetes cluster with `kubectl` configured

## 1. Build the Docker image

Open a terminal in this project folder and run:

```bash
docker build -t student-web:1.0 .
```

## 2. Run the container locally

```bash
docker run -d --name student-web-container -p 8080:80 student-web:1.0
```

Open this address in your browser:

```text
http://localhost:8080
```

To check that the container is running:

```bash
docker ps
```

To stop and remove it after testing:

```bash
docker stop student-web-container
docker rm student-web-container
```

## 3. Publish the image to Docker Hub

Log in:

```bash
docker login
```

Tag the image. Replace `YOUR_DOCKERHUB_USERNAME` with your actual Docker Hub username:

```bash
docker tag student-web:1.0 YOUR_DOCKERHUB_USERNAME/student-web:1.0
```

Push it:

```bash
docker push YOUR_DOCKERHUB_USERNAME/student-web:1.0
```

Your image page will be:

```text
https://hub.docker.com/r/YOUR_DOCKERHUB_USERNAME/student-web
```

## 4. Configure Kubernetes

Open `deployment.yaml` and replace:

```yaml
image: YOUR_DOCKERHUB_USERNAME/student-web:1.0
```

with your real image name, for example:

```yaml
image: mydockername/student-web:1.0
```

Save the file.

## 5. Deploy to Kubernetes

Make sure Kubernetes is enabled and `kubectl` is connected to the intended cluster. Then run:

```bash
kubectl apply -f deployment.yaml
```

Check the Deployment:

```bash
kubectl get deployments
```

Check the Pods:

```bash
kubectl get pods
```

You should see **3 Pods** with the `student-web` application.

To inspect details:

```bash
kubectl describe deployment student-web-deployment
```

To remove the Deployment:

```bash
kubectl delete -f deployment.yaml
```

## Important notes

- `replicas: 3` tells Kubernetes to maintain three Pods for this Deployment.
- Each Pod runs one container based on the image published to Docker Hub.
- `containerPort: 80` is the port Nginx listens on inside the container.
- This project uses a static website, so it does not require Hibernate or a database.
- The Kubernetes file is a Deployment only. A Service is not included because it was not requested in the assignment.

## Submission checklist

- [ ] `Dockerfile`
- [ ] Docker Hub image link
- [ ] `deployment.yaml`
- [ ] GitHub repository containing all project files
