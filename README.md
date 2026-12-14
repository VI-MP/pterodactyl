# VI:MP for Pterodactyl

Everything to host VI:MP servers on a Pterodactyl panel: the egg (`egg-vi-mp.json`, made by `build-egg.py`), the
Docker image (`Dockerfile`), the start script (`start.sh`) and `vimp-autoupdate` (a systemd timer that restarts a
server when its branch or release has something new). The full guide is [GUIDE.md](GUIDE.md).

## Set up a node (once per Wings node, as root)

From this repo instead of the main one:

```
git clone https://github.com/VI-MP/pterodactyl.git
docker build -t ghcr.io/bcortezf/vimp-pterodactyl:latest pterodactyl
bash pterodactyl/install-autoupdate.sh
```

The image keeps the name the egg asks for (`ghcr.io/bcortezf/vimp-pterodactyl:latest`). It is not published:
Wings cannot pull it and uses the copy built on the node. Then import `egg-vi-mp.json` in the panel (Admin → Nests
→ Import Egg) and create servers with it, as [GUIDE.md](GUIDE.md) says. To update a node later: `git -C pterodactyl
pull` and run `install-autoupdate.sh` again.

## Where it comes from

The files are those of the main repo's `examples/pterodactyl` folder ([VI-MP/VI-MP](https://github.com/VI-MP/VI-MP));
its README is [GUIDE.md](GUIDE.md) here, so the paths in it (`VI-MP/examples/pterodactyl`) are the main repo's. The
[Sync](.github/workflows/sync.yml) workflow copies them here every hour from the `develop` branch, only when they
pass [`tools/check.sh`](tools/check.sh) (the egg is valid JSON, the scripts parse). A change goes into the main repo;
do not edit the files here, the next sync would undo it.
