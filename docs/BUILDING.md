# Building and validating

Driftloom is now a native Omarchy Quickshell plugin. It has no build step, executable, Flatpak manifest or Arch package. The Omarchy shell interprets the QML files from the plugin directory.

Validate the repository root and run the local tests:

```sh
omarchy plugin validate .
npm run check
npm test
```

`omarchy plugin validate` checks the manifest contract. The tests exercise the existing rope-engine regression checks and statically check that the plugin manifest points to the native bar widget and that the panel retains its charm, rope, drag and persistence controls. They do not compile QML or start the shell.

Omarchy itself clones the repository during `omarchy plugin add`; there is no separate plugin build artifact. The workspace's read-only `.git` metadata prevents committing a tag or verifying a source archive here.
