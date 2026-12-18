# Infrastructure

Cloudflare Access secured with Auth0 and passkey only login

![SSH Demo](docs/demo.gif)

## Overview

Terraform configuration for my infrastructure

- Cloudflare Access is secured with Auth0
- Auth0 Action and Forms enforce login with passkey only
- A DNS based Adblock policy
- A Cloudflare Tunnel accessible via SSH at [meerkat.patkub.vip](https://meerkat.patkub.vip/)

### Description

Implemented Cloudflare Zero Trust access controls using Cloudflare Access and Auth0 OpenID Connect (OIDC) to secure internal infrastructure. Enforced phishing-resistant, passkey-only authentication using a custom Auth0 Post-Login Action. Secured remote access via short-lived SSH certificates and Cloudflare Tunnels, enabling passwordless SSH/VNC connections without exposing ports or managing static SSH keys. Provisioned and managed all Cloudflare and Auth0 resources using Terraform to ensure repeatable infrastructure-as-code deployments.

## Usage

- Connect to Cloudflare Zero Trust team: `epicpatka`.
- Login with a passkey.
- Use `warp-cli target list` to show available targets.
- Use `ssh meerkat` to connect using cloudflared.

## Cloud Configuration

Prerequisites: [Terraform](https://developer.hashicorp.com/terraform/install)

<details>
<summary>Create a Cloudflare Account API Token with the following permissions (expand)</summary>

[Cloudflare Account API Token](https://developers.cloudflare.com/fundamentals/api/get-started/account-owned-tokens/)

Entire Epicpatka\@gmail.com's Account account

- Access: Policies Write
- Access: Policies Read
- Access: Apps Write
- Access: Apps Revoke
- Access: Apps Read
- Cloudflare One Networks Write
- Cloudflare One Networks Read
- Cloudflare One Connector: WARP Write
- Cloudflare One Connector: WARP Read
- Cloudflare One Connector: cloudflared Write
- Cloudflare One Connector: cloudflared Read
- Access: Organizations, Identity Providers, and Groups Revoke
- Zero Trust Report
- Zero Trust Read
- Zero Trust Write
- Access: Organizations, Identity Providers, and Groups Write
- Access: Organizations, Identity Providers, and Groups Read

patkub.vip in Epicpatka\@gmail.com's Account

- DNS Read
- DNS Write
</details>

Reference `terraform.tfvars.example`.

Create `terraform.tfvars` with:

```bash
# Cloudflare Account API Token ( https://developers.cloudflare.com/fundamentals/api/get-started/account-owned-tokens/ )
cf_api_token                        = "..."
# Cloudflare Domain Overview Account ID
cf_account_id                       = "..."
# Cloudflare Domain Overview API Zone ID
cf_zone_id                          = "..."
# Cloudflare Access Team Name
cf_access_team                      = "..."

# Auth0 M2M Application Details
AUTH0_DOMAIN                        = "..."
AUTH0_CLIENT_ID                     = "..."
AUTH0_CLIENT_SECRET                 = "..."

# Passkey Policy Settings
# Number of logins without a passkey (min: "1")
MAX_LOGINS_WITHOUT_PASSKEY          = "3"
```

Run:

```bash
terraform init
terraform apply
```

- `terraform init` - Initialize prepares your workspace so Terraform can apply your configuration.
- `terraform plan` - Plan allows you to preview the changes Terraform will make before you apply them.
- `terraform apply` - Apply makes the changes defined by your plan to create, update, or destroy resources.
- `terraform test` - Runs unit tests.

## Server Configuration

Follow: [SSH with Access for Infrastructure: Configure SSH Server](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/use-cases/ssh/ssh-infrastructure-access/#7-configure-ssh-server)

Follow: [Short-lived certificates (legacy)](https://developers.cloudflare.com/cloudflare-one/access-controls/applications/non-http/short-lived-certificates-legacy/)

Configure server with:

```bash
chmod +x ./scripts/server/install.sh
./scripts/server/install.sh
```

### Individual Scripts

- `./scripts/server/ufw/ufw.sh` - Allows connections from WARP devices
- `./scripts/server/sshd/sshd.sh` - Setup sshd for Meerkat

## Client Configuration

Reference: [Short-lived certificates (legacy): Connect as a user](https://developers.cloudflare.com/cloudflare-one/access-controls/applications/non-http/short-lived-certificates-legacy/#7-connect-as-a-user)

Configure client devices with:

```bash
chmod +x ./scripts/client/install.sh
./scripts/client/install.sh
```

- Adds client-side cloudflared SSH host for meerkat
- Adds Cloudflare Zero Trust certificate to npmrc
- Patches SDKMAN! to automatically import Cloudflare Zero Trust certificate when installing a Java JDK

### Individual Scripts

- `./scripts/client/ssh/ssh.sh` - Adds SSH host for meerkat
- `./scripts/client/npm/npm.sh` - Configures npmrc
- `./scripts/client/sdkman/patch.sh` - Patches SDKMAN!

## Dev Setup

Prerequisites: [Node.js v22 LTS](https://nodejs.org/en/download), [pnpm](https://pnpm.io/installation)

Install dependencies

```bash
pnpm install
```

Lint

- `pnpm check` - Lint with Biome and apply formatting changes, lint fixes, and assist actions
- `pnpm check:ci` - Check formatting, linting, and assist actions with Biome

Run tests

- `pnpm test` - Run unit tests
- `pnpm test:watch` - Automatically re-run tests when files change

Demo

- Demo created with [vhs](https://github.com/charmbracelet/vhs)
