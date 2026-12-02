# Deploy a FastAPI app

This draft goes from a reviewed GitHub revision to a Docker image, then
to Coolify on Contabo and Cloudflare DNS and SSL. The human approves and
performs each outward action. The examples use `APP_DOMAIN`,
`CONTABO_IPV4`, and `IMAGE_REF` as names for project values.

## Local check

From the kit root, run these commands to try the built-in FastAPI starter.

```sh
docker compose -f deploy/docker-compose.yml up --build -d
curl --fail --silent --show-error http://127.0.0.1:8000/health
docker compose -f deploy/docker-compose.yml down
```

The health response should be `{"status":"ok"}`. The app listens inside the
container on port 8000. Compose publishes it only to `127.0.0.1` on the host.
For your own FastAPI project, use its root as the build context when it
contains `pyproject.toml` and `src/`. Set the Compose context to `..` and
the Dockerfile path to `deploy/Dockerfile` in that case. Adjust the Dockerfile
for your app's entry point and use its dependency lockfile for a release.
The Dockerfile ignore file limits the starter context to project metadata
and Python source. List any required templates, static assets or lockfile
there explicitly. Keep local configuration and credentials out of the context.

## Release steps

Use a clean checkout of the approved GitHub commit. Record any previous
image digest and DNS settings. For apps with data, verify a backup and
test a restore before changing the live app. Set up persistent storage
and off-server backups. For SQLite, mount the database directory with
write access for the container's app user.

1. **Approve GitHub access or push, if needed.** Confirm the repository,
   release commit, and branch. Check out the reviewed commit. Run project
   tests, the secret scan, and the local health check before releasing it.
2. **Approve registry access, if needed.** Use GitHub Container Registry
   (GHCR). For a private package, use scoped access for publishing and
   separate read-only access for Coolify. Keep credential values in the
   approved credential stores. Never put them in commands or build args.
3. **Approve image publication.** From the kit root, replace `OWNER` and
   `REVISION` with the GitHub owner and reviewed commit. Use the platform
   that matches the Contabo host. This example uses `linux/amd64`.

   ```sh
   docker buildx build --platform linux/amd64 -f deploy/Dockerfile \
     -t ghcr.io/OWNER/APP:REVISION --push packs/python-fastapi
   docker buildx imagetools inspect ghcr.io/OWNER/APP:REVISION
   ```

   For your own applied FastAPI pack, use `.` as the build context.
   Record the image digest and form `IMAGE_REF` as
   `ghcr.io/OWNER/APP@sha256:DIGEST`.
4. **Approve the Coolify resource and settings.** In the intended project
   and environment, add a **Docker Image** resource on the Contabo server.
   Set the image to `IMAGE_REF`, the internal port to 8000, and the health
   check to `/health`. Use the Coolify proxy and leave host port publishing
   empty. Keep the Contabo network firewall restricted to approved ports.
   Protect private routes and services with authentication. Add scoped
   runtime settings in Coolify, for example `APP_NAME` and `ENVIRONMENT`.
5. **Approve the Cloudflare DNS record.** In the right zone, add or update
   an A record for `APP_DOMAIN` with `CONTABO_IPV4`. Start DNS-only for
   origin certificate setup. Change an AAAA record only when the origin
   actually serves IPv6.
6. **Approve the Coolify deployment and origin HTTPS.** Add the
   `https://APP_DOMAIN` domain in Coolify, deploy the image, and wait for
   a healthy app and a valid origin certificate. Check that the certificate
   matches the hostname before enabling Cloudflare's proxy.
7. **Approve Cloudflare SSL and proxy changes.** Set SSL/TLS to
   **Full (strict)**, then proxy the DNS record. Check the effect on other
   hosts if the SSL setting applies to the whole zone.
8. **Approve the public smoke requests.** Run the command below with the
   actual hostname. Check the main user flow too. Record the revision,
   image digest, smoke results, and rollback target.

   ```sh
   curl --fail --silent --show-error https://APP_DOMAIN/health
   ```

## Rollback

If the health or user-flow check fails, ask for approval to redeploy the
last known good digest in Coolify. If a migration ran, confirm data
compatibility or use the tested restore plan before switching back. Ask
separately before undoing a DNS or SSL change. Get approval to repeat the
smoke requests and record the result.
