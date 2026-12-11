# Azure monitoring laboratory — infrastructure specification

This resource-group-scoped Bicep template defines a proposed Azure host for the existing disposable Linux monitoring lab in `lab/`. It does not alter the operational Windows monitoring environment or the existing GitHub-hosted deployment workflow.

## Resources

- Azure virtual network and dedicated monitoring subnet
- Network security group with default Azure rules and no custom inbound allow rules
- Private network interface (no public IP resource)
- Ubuntu 22.04 LTS VM, configurable size, managed OS disk and SSH-key authentication

The existing `lab/` Compose files describe the monitoring workload separately. This template does not install Docker, start containers, configure private management connectivity or provide an explicit outbound Internet path. These would require additional authorised design and implementation before using the host. The resource group must already exist for any future deployment. Address ranges and VM size are illustrative and must be reviewed before use.

## Static verification (no Azure sign-in)

From the repository root with Azure CLI installed:

```powershell
az bicep install
az bicep version
az bicep lint --file infrastructure/azure/main.bicep
az bicep build --file infrastructure/azure/main.bicep --outfile "$env:TEMP/network-monitor-template.json"
az bicep build-params --file infrastructure/azure/main.bicepparam --outfile "$env:TEMP/network-monitor-parameters.json"
```

The GitHub Actions workflow repeats the checks and publishes the compiled ARM template and example parameters as an artifact. It has read-only repository permissions and contains no Azure authentication or deployment steps. The Bicep tool version is printed in the logs. No subscription, resource group or VM is created by these checks. GitHub Actions usage is subject to the repository's runner allowance.

`main.bicepparam` contains an intentionally invalid SSH key placeholder for static compilation. Never commit a private key or password. Replace the placeholder with an authorised public key only if a deployment is separately approved. Linting and compilation do not verify subscription policies, regional capacity, quotas, cost or successful runtime behaviour. This is specification evidence for S18, not evidence of an Azure deployment.
