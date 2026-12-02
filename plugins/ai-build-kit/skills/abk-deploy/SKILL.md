---
name: abk-deploy
description: Drafts human-approved deployment steps for GitHub, Docker, Coolify on Contabo, and Cloudflare.
disable-model-invocation: true
---

# Draft the deployment

## When to use

Run when the launch checks are ready and the user wants a release plan.

## Steps

1. This is a **draft**. Read `deploy/README.md`, the Docker files, the
   launch results, and repo rules. Use known project values or mark them
   missing. Make no Coolify, Cloudflare, GitHub, registry, or server calls.
2. Print exact commands and dashboard steps for the human. Name the GitHub
   repo and commit to release, Docker build context and target platform,
   image tag, registry path, and the digest to record after publication.
3. List the Coolify Docker Image resource on Contabo, image reference,
   internal port, health path, persistent volumes if needed, and runtime
   environment variable **names**. The human enters values in Coolify.
4. Write the Cloudflare DNS record and the order for origin HTTPS, proxied
   DNS, and Full (strict) SSL. Include a smoke test, the last known good
   image digest, and the rollback steps.
5. Give each outward action its own approval prompt, including push if
   needed, image publication, platform changes, DNS or TLS changes,
   smoke requests and rollback if needed. The human performs each approved
   action. Keep every credential value out of the draft and chat.

## Done when

The human has a step-by-step draft, missing values are listed, and each
outward action has its own approval.

## What it writes

The draft in chat, with environment variable names only for secret settings.
