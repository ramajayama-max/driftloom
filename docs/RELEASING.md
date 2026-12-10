# Preparing a plugin release

1. The owner supplied `https://github.com/ramajayama-max/driftloom.git`; verify the destination is empty and its target branch is `main` before pushing. Local `main` and `origin` are configured.
2. Review the root manifest ID, version, license, and QML entry point.
3. Run `omarchy plugin validate .`, `npm run check`, and `npm test` on the supported development environment.
4. Test install, placement, click-to-open, charm selection, drag/toss, persistence, disable, and removal in a disposable Omarchy user profile or VM.
5. Commit and tag only after those tests pass. The initial commit was pushed to `origin/main`; Git confirmed the remote commit SHA and repository file tree. Recheck the remote before future pushes.

Do not publish a separate Arch package or Flatpak from this project: Driftloom is distributed as an Omarchy plugin repository.
