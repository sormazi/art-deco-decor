# Vintage emerald hot air balloon — production brief

**Target quantity:** 10 complete ceiling ornaments, approx. 5 in (127 mm) tall. The design follows the supplied reference balloon: emerald-green and ivory stripes, cream diamond-shaped rope lattice, suspension ropes, and a brown woven basket. Color is a finishing specification; ordinary STL files do not store colors.

## Print files

- `Hot_Air_Balloon.scad`: editable OpenSCAD source. Set `height_mm` to change the overall scale (re-check minimum features, hanging hole, and batch clearances if scaled). Set `part="relief"` for a print half; `part="assembly"` shows two colored halves.
- `STL/Balloon_Relief_Half.stl`: print **two identical halves per complete balloon**. One half can also be used as a one-sided flat-backed ornament, with its back painted if desired.
- `STL/Balloon_Batch_220mm_2halves.stl`: 2 halves on one 220 × 220 mm plate, suitable for the final/remainder batch.
- `STL/Balloon_Batch_220mm_3halves.stl`: 3 halves on a 220 × 220 mm square usable plate; one is rotated to pack the silhouette efficiently.
- `STL/Balloon_Batch_256mm_4halves.stl`: 4 halves on a 256 × 256 mm square usable plate. Check nozzle exclusion zones on the actual printer before using this tight layout.
- A hollow-body benchmark was sliced for comparison only; it is not the selected production design. It omits the curved relief rope lattice and is a lower-detail manufacturing comparator, not a production-ready hollow ornament.

Each half is a single piece, about 82 × 127 × 2.5 mm, printed flat with a 1.4 mm base backing. The net, strips and wicker weave are sculpted in relief. The integrated 3.2 mm hanging hole is aligned when the halves are joined.

## Recommended FDM settings

- Standard PLA (ivory/cream is easiest to finish), 0.4 mm nozzle.
- 0.20 mm layer height, 3 perimeters, 4 top/bottom solid layers, 15% infill, no supports. Default comparison: 205 °C nozzle / 60 °C bed; change temperature to match the filament and printer.
- Print flat-back-down, no supports. Do not scale only one axis. Check thin ropes and wicker in the slicer preview, and confirm bed usable area (especially the 256 mm plate).
- Print one prototype before batching. For the 10-unit plan use 20 halves: five four-half plates on a 256 mm machine, or six three-half plates plus one two-half plate on 220 mm. Batch files are alternatives, not extra quantities.

## Paint and assembly

1. Remove any brim gently, lightly sand the seam/back if necessary, and confirm the two halves fit back-to-back with the hanger holes aligned. Do not sand through the narrow suspension ropes.
2. Print in cream/ivory PLA or use cream primer. Paint alternating raised longitudinal panels emerald green (suggested swatch #0B653F) and leave the remaining panels ivory (#F4EAD3).
3. The raised lattice, edge cord and suspension ropes remain cream/gold-cream (#E1CFA9); brush off paint from adjacent panels. Paint the basket warm brown (#8D542C), with a lighter wicker dry-brush (#B77F4C) and a dark brown top opening. The source has no additional ornamentation.
4. Use an adhesive compatible with PLA, bonding the flat backs across the entire overlap and particularly around the hanger/rope/basket joints. Align the halves and allow the adhesive to cure completely according to its instructions. Retouch the perimeter seam if necessary.
5. Suspend through both aligned holes using suitable lightweight line and the venue's approved attachment method. Test each assembled piece and its bond before installing; do not suspend over people unless installation has been approved by event facilities staff.

## Economical color strategy

For ten pieces, one material plus manual painting is recommended. Each relief has four color regions crossing at the same layer, so a simple filament change at a single Z height cannot reproduce the reference. True multicolor hardware could reproduce the design with additional color assignment and purge material, but the raw STLs carry no color assignments. A high-quality manual finish avoids purge waste and is straightforward on the raised rope net.

The relief's rear geometry matches its front when two copies are bonded, so both sides are decorative when hanging and the silhouette keeps the reference's proportions. The assembled thickness is nominally 5 mm, not a full sphere.

See `COST_AND_VALIDATION.md` for measured slicer results, batch estimates and budget recommendations.
