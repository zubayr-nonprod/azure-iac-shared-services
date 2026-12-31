# azure-iac-shared-services



Infrastructure-as-Code repository (`azure`) managed with Terraform.

## Structure

```
.
├── docs/                       # Documentation
├── iac/
│   └── ws-default/   # Terraform working directory
│       ├── main.tf             # Root module composition
│       ├── terraform.tf        # Terraform settings, backend, required providers
│       ├── providers.tf        # Provider configuration
│       ├── variables.tf        # Input variables
│       ├── outputs.tf          # Output values
│       ├── locals.tf           # Local values
│       └── data.tf             # Data sources
├── modules/                    # Reusable child modules
├── scripts/                    # Helper scripts
└── .github/workflows/          # CI/CD and manual workspace workflows
```

Additional workspaces can be added under `iac/` as `ws-<name>/`.

## Workflow

- Open a PR to `main` to run `terraform plan`.
- Merge to `main` to run `terraform apply`.

## Adding a workspace

Run the **Add Terraform Workspace** workflow (Actions tab → *Run workflow*)
and provide a workspace name. It scaffolds `iac/ws-<name>/` from the shared
template and opens a pull request with the new workspace.

## Destroying a workspace

1. In **Actions → Destroy Terraform Workspace → Run workflow**, select `main`.
2. Enter the workspace name without `ws-` (e.g. `storage` for
   `iac/ws-storage`). Leave **apply_destroy** unchecked and **confirmation**
   empty. Review the **Terraform Destroy Plan** log, including shared dependencies.
3. To delete all resources Terraform manages in that state, start a new run
   with the same name, check **apply_destroy** and enter `iac/ws-storage`
   in **confirmation** for this example. This run creates and immediately applies
   a fresh destroy plan. Both runs use `production-azure`.

For a full teardown, back up the Backstage database first. Destroy `storage`
before `containers` because the PostgreSQL firewall configuration reads AKS
outbound IPs. Destroy `base` last, after checking its resource groups for
other workloads. The workflow runs one workspace at a time and does not
check dependencies across states.

The folder and backend remain. A later apply can recreate the resources,
including after a shared module or pipeline change. For permanent removal,
delete the folder by PR after a successful destroy.

## Updating from the template

This repo was scaffolded with [Copier](https://copier.readthedocs.io).
To pull later improvements from the template, run:

```
copier update
```
