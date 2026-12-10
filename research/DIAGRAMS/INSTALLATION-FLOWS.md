# Installation and lifecycle diagrams

## Overlay/window lifecycle

Driftloom currently uses a regular app window. It has no global overlay surface or compositor control path; the diagram describes the shipped window boundary.

```mermaid
stateDiagram-v2
  [*] --> Closed
  Closed --> WindowOpening: desktop launch
  WindowOpening --> LibraryVisible: local UI loaded
  LibraryVisible --> LibraryVisible: drag / browse / settings
  LibraryVisible --> Closed: close window
```

## Native Arch installation

```mermaid
flowchart LR
  SRC[Driftloom source checkout] --> MP[makepkg]
  MP --> PKG[Local .pkg.tar.zst]
  PKG --> PAC[pacman -U, user action]
  PAC --> BIN[/usr/bin/driftloom]
  PAC --> DATA[/usr/share/driftloom/ui]
  PAC --> USER[User WebKit profile retained on remove]
```

The project built a package artifact but did not execute the installation step.

## Flatpak installation

```mermaid
flowchart LR
  SRC[Driftloom checkout] --> FB[flatpak-builder]
  FB --> LOCAL[Local Flatpak repo or bundle]
  LOCAL --> INSTALL[flatpak install, user action]
  INSTALL --> APP[org.example.Driftloom placeholder]
  APP --> PORTAL[GTK image chooser via desktop portal]
```

No Flatpak build or portal test was run. Application ID is provisional.

## Omarchy plugin integration

```mermaid
flowchart TD
  USER[User copies plugin into Omarchy plugin directory] --> VALIDATE[omarchy plugin validate]
  VALIDATE --> ENABLE[omarchy plugin enable]
  ENABLE --> WIDGET[BarWidget.qml and WidgetButton]
  WIDGET --> HELPER[driftloom-launch]
  HELPER --> NATIVE{native command exists?}
  NATIVE -- yes --> NATIVE_APP[driftloom]
  NATIVE -- no --> FLATPAK{Flatpak ID installed?}
  FLATPAK -- yes --> FLATPAK_APP[flatpak run org.example.Driftloom]
  FLATPAK -- no --> ERROR[explain app is missing]
```

The manifest validator and both detection branches passed; plugin installation/enabling did not occur.
