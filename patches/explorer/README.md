Forage, the file explorer (lapin-ux #71): patches on top of COSMIC Files (pin in `../../cosmic-files.commit`).
The dialog footer patch in `../dialog/` goes first. `apply-patches.sh` applies both, in order:

  ./apply-patches.sh ~/src/cosmic-files

Every Lapin look here is gated on `config::lapin_session()` (XDG_CURRENT_DESKTOP
contains LapinUX, or LAPIN_UX_DIALOG=1). In COSMIC's own session the app is stock.
Packaged as forage (replaces cosmic-files and the old lapin-explorer package; see `../../PKGBUILD`).
