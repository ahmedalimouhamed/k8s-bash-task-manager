#!/bin/bash
API_URL=$(minikube service frontend-service -n myapp-production --url)
curl "$API_URL/api/data"