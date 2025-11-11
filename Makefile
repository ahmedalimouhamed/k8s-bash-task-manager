.PHONY: deploy test clean

deploy:
	@./scripts/deploy.sh

test:
	@./scripts/test-api.sh

clean:
	@./scripts/teardown.sh

status:
	@kubectl get pods,services -n myapp-production

logs-backend:
	@kubectl logs -l app=backend --tail=50 -n myapp-production


logs-frontend:
	@kubectl logs -l app=frontend --tail=50 -n myapp-production
