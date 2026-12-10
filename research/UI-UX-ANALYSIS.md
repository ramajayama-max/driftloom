# UI/UX analysis

> Historical note: this report analyzed the desktop prototype and Hangly references. The current product UI is the compact Omarchy bar widget and popup described in [docs/OMARCHY-PLUGIN.md](../docs/OMARCHY-PLUGIN.md).

## Reference evidence

The public Hangly README describes a notification-area entry point and a Customize window with Library, Create/Studio, Appearance and About. Its keyboard table lists Ctrl+1..4 for those pages, Ctrl+F search, Ctrl+D favorite, Alt+Up/Down ordering, Ctrl+Shift+O visibility and Ctrl+W close. Changelog text describes collections/cards, rope shelf/favorites, Appearance controls, welcome form, Creator Studio, tray menu and temporary pop-ups. This is author documentation; source XAML/screenshots were not retrieved and visual reference parity was not attempted.

## Driftloom component inventory

- GTK top-level desktop window, dark forest/stone theme, own abstract loop icon.
- Side rail: Library, Create, Settings.
- Top bar: title and hanging/paused state.
- Canvas stage: rope, charm, settle and shuffle actions; drag/toss.
- Shelf: search, All/Favourites/Recent filters, rope style, charm cards.
- Create page: local image picker, preview/name, add and delete own charm.
- Settings: standard/elastic, full/reduced, rope reach, charm size, stage visibility, local reset.
- Footer status says offline by default.

## Accessibility / compatibility

Controls are HTML buttons and labels, search and canvas have accessible names, keyboard shortcuts are supported, and CSS honors `prefers-reduced-motion`. Current UI has no screen-reader/browser automation run and no light theme. UI is a regular resizable GTK window; transparent click-through, multi-monitor movement, scaling, keyboard capture and focus have not been tested due the inaccessible display in the build context.
