<!-- SPDX-License-Identifier: LGPL-3.0-or-later -->
# cjfs - JuiceFS helpers

Generic checks and scripts for [JuiceFS](https://juicefs.com) deployments on Kubernetes. c-level code: no deployment and no
facts about any particular installation; those stay in the deploying repositories (the filesystem side in the `nixfs`
family, the gateway in `nixs3`).

| File | What it does |
|---|---|
| `bin/cjfs-check-options` | One set of client settings for every volume: the shared `juicefs gateway` Deployment carries the required flags and has no resource limits, and every `mountPodPatch` entry of the CSI driver ConfigMap has the same options, resources and probe as the others (only the StorageClass name and cache directory differ), the required options, and no limits. Documented exceptions are listed in environment variables, so an exception cannot hide any other difference. Needs `jq` and `yq`. |
| `tests/run.sh` | Runs the check against the fixtures and a deliberately drifting copy. |

```
CJFS_CACHE_DIR_FMT=/var/cache/juicefs/%s cjfs-check-options gateway-deployment.yaml csi-configmap.yaml
```

The variables (`CJFS_GW_FLAGS`, `CJFS_MOUNT_OPTS`, `CJFS_EXCEPT_NO_BACKUP`, ...) are documented in the script header.

## Design direction

Design decisions for the system this repository is part of.

- nixs3 deploys S3 gateways and mounts; cvgw, crfs, cswd and cjfs hold the code.

## License

LGPL-3.0-or-later, see `LICENSE` and `COPYING`.
