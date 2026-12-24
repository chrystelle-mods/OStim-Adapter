# OStim Adapter

SKSE plugin for Skyrim SE/AE that presents OStim's API to other mods and carries it out with SexLab. It is for people who
run SexLab and want to use mods written for OStim.

Calls to OStim's Papyrus functions and C++ interfaces are translated into SexLab calls. SexLab's scene events are translated
back into the events and listener callbacks OStim would send.

This is an adapter, not a copy of OStim: it has no animations or scene engine of its own. Scenes are played by SexLab with
the animations registered there.

**Do not install it alongside OStim.** It uses OStim's own file names (`OStim.dll`, `OStim.esp` and OStim's script names), so
it takes OStim's place.

## Runtime requirements

- Skyrim Special Edition or Anniversary Edition
- SKSE64
- Address Library for SKSE Plugins
- SexLab, either the classic version or SexLab P+. P+ is detected by its `SexLabThread.pex` script, which classic SexLab doesn't have. `OStim.log` says which version was detected.

## What is covered

- Starting, stopping and querying scenes, and moving between their stages
- Scene searches and scene metadata. Each stage of a SexLab animation is presented as one OStim scene.
- Climax, excitement, undressing and bed functions
- OStim's Papyrus events for the start, scene change, climax and end of a scene
- OStim's `Threads`, `Graph`, `Furniture`, `Settings` and `SexToys` C++ interfaces. `Settings` only stores
  exported values, and `SexToys` accepts calls but does nothing.

Functions without a SexLab counterpart still exist, so scripts that use them load, but they do nothing and return an empty
value. These include animation speed, sequences, expressions, equip objects, changing furniture during a scene, OStim's bars
and its settings menu. [`contract/ostim-coverage.md`](contract/ostim-coverage.md) lists every function; those marked `inert`
are the ones that do nothing.

- The C++ interfaces are not given to Accurate Penetration, which has its own SexLab support.
- If OSL Aroused or SLO Aroused NG is installed, its OStim listener is stopped while its SexLab listener is running, so that
  a scene is not counted twice.

Other DLLs can tell the adapter from OStim by its export `bool IsAdapted()`, which returns true.

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
