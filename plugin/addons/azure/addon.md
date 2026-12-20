---
name: azure
description: Adds the rules for work on Azure resources with the az command
readers: pm, developer, qa, code-analyzer, bug-hunter
section: Azure
---

# Azure add-on

The profile's "Azure" section names the subscriptions and resource groups in scope, and the roles that may run `az`.

- Only the roles that the section names run `az`, and only against the subscriptions and resource groups in scope. Each command names its subscription.
- Reading is routine: logs, metrics, resource state and configuration that holds no secrets.
- A command that creates, changes, restarts or deletes a resource needs the user's approval. A specialist never runs one. It returns the need to the PM, and the PM asks the user.
- No agent runs a command that prints secrets, such as keys, connection strings, and the values of app settings or Key Vault secrets, unless the user asks for that command.
- Raw output stays in a temporary folder outside the repository. A committed file quotes only a short excerpt, under the hygiene rules of the role contract.
- `az login` belongs to the user. An agent that finds no login stops and returns the need.
