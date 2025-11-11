#!/bin/bash
echo "Buiilding docker images..."
docker build -t backend:latest backend/
minikube image load backend:latest

docker build -t frontend:latest frontend/
minikube image load frontend:latest

echo "Deploying to kubernetes..."
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/redis-deployment.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml

echo "Waiting for services to be ready..."
kubectl wait --for=condition=available --timeout=60s deployment/backend-deployment -n myapp-production
kubectl wait --for=condition=available --timeout=60s deployment/frontend-deployment -n myapp-production

echo "Application deployed successfully!"
echo "Frontend Service:"
kubectl get service frontend-service -n myapp-production