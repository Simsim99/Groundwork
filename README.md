# groundwork

Infrastructure as code: a two-tier system — a public front host and a
private database host — described in Terraform and configured with Ansible.


## Variant

**A — Local (Docker-as-servers).** Containers act as servers: provisioned
by Terraform (Docker provider), configured by Ansible. Zero cost, zero
cloud account, infinite rebuilds. This is a simulation.

## Status

In progress. Current state: repository skeleton only.

## Roadmap

- [x] Repo bootstrapped (.gitignore, skeleton)
- [ ] Architecture diagram (docs/architecture.md)
- [x] Terraform: network + two hosts (R1)
- [ ] Terraform: variables + outputs
- [ ] Ansible: generated inventory
- [ ] Ansible: roles (common, frontend, database)
- [ ] Idempotence proof (2nd run changes nothing)
- [ ] Destroy and rebuild from zero
- [ ] Secrets generated, never typed