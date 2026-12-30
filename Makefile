#   make all      init, plan, apply, configure, verify
#   make verify   prove both tiers talk (psql login + public http)
#   make destroy  interactive on purpose — a human gates "no undo"

TF_DIR      := terraform
ANSIBLE_DIR := ansible
INVENTORY   := inventory.ini

.PHONY: all init plan apply configure verify destroy install-collections

all: init plan apply install-collections configure verify

init:
	cd $(TF_DIR) && terraform init

plan:
	cd $(TF_DIR) && terraform plan

apply:
	cd $(TF_DIR) && terraform apply -auto-approve

install-collections:
	cd $(ANSIBLE_DIR) && ansible-galaxy collection install -r requirements.yml

configure: install-collections
	cd $(ANSIBLE_DIR) && ansible-playbook -i $(INVENTORY) bootstrap.yml
	cd $(ANSIBLE_DIR) && ansible-playbook -i $(INVENTORY) site.yml

verify:
	cd $(ANSIBLE_DIR) && ansible-playbook -i $(INVENTORY) verify.yml
	curl -fsS http://localhost:8080/ > /dev/null && echo "http: OK - public port serves the landing page"

destroy:
	cd $(TF_DIR) && terraform destroy