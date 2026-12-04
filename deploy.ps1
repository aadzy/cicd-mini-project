$tag = git rev-parse --short HEAD
docker build -t cicd-webapp:$tag --build-arg BUILD_NUMBER=$tag app
kubectl apply -f k8s\namespace.yaml
kubectl apply -f k8s\service.yaml
(Get-Content k8s\deployment.yaml -Raw) -replace 'cicd-webapp:0', "cicd-webapp:$tag" | kubectl apply -f -
kubectl rollout status deployment/cicd-webapp -n cicd-demo --timeout=120s
kubectl get pods -n cicd-demo