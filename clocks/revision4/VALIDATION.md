# Digital validation and visual comparison — Revision 4

## Scope and software

- Source: the two PNG assets extracted from row 9 of the linked Google Sheet under “Art deco clocks (reference pics below)”. Clock 1 is 339 × 318 pixels; Clock 2 is 323 × 318 pixels and cropped on both sides. No other visual source was used.
- CAD: OpenSCAD 2021.01 evaluated the editable SCAD files and exported each final component as a binary STL through its CGAL solid engine.
- Slicer: PrusaSlicer 2.9.7 performed an actual G-code slicing run on all 27 final STLs. The whole-face files were tested individually on a 350 × 350 mm virtual FDM bed; the other components were tested individually on a 220 × 220 mm bed. The common virtual profile used a 0.4 mm nozzle, 0.20 mm layers, three perimeters, 15% infill, four top/bottom layers, no supports, and no skirt/brim. This is a general process check, not a specific studio's production machine profile.
- Mesh validation independently inspected actual STL triangle connectivity, area, extents and signed solid volume. The straight-on color views were rendered from those actual meshes in their assembled positions (the host's OpenSCAD offscreen OpenGL renderer was not available). The visual comparison is thus based on the print geometry, not an illustration of it.

## Results

| Check | Result |
|---|---|
| All STL exports | 27/27 completed |
| Topology | 27/27 single connected solids, every exact STL edge shared by two triangles, positive signed volume; no zero-area triangles |
| Actual PrusaSlicer toolpath generation | **27/27 passed**, no error or warning messages from these runs |
| One-piece Clock 1 including tab | 304.800 × 326.257 × 5.400 mm; fits 350 mm bed |
| One-piece Clock 2 | 304.800 × 304.800 × 16.600 mm; fits 350 mm bed |
| Largest Clock 1 quadrant | 215.381 × 173.716 × 5.400 mm; fits 220 mm bed, tight at longest side |
| Clock 2 quadrant | Each at most 152.297 × 152.297 × 16.600 mm; fits 220 mm bed |
| Clock 2 colored inset | Ø193.000 × 3.600 mm; fits 220 mm bed |
| Clock 2 fixed center medallion | Ø62.000 × 3.600 mm; fits 220 mm bed |
| Back thickness | 4.2 mm (both); 1.55 mm of solid backing above recessed screw head, with additional face/hub material |
| Principal visible relief | 1.2 mm (Clock 1); 1.6 mm grooved middle ring, 1.4 mm outer gold details, 0.8 mm gold web and 1.6 mm copper inset relief (Clock 2) |
| Typical smallest structural line | 1.76 mm for Clock 1's linework; 1.3–1.4 mm for Clock 2's fine web arcs; principal letters are thickened and perforations are ≥3 mm |
| Moving-hand thickness | 2.2 mm for all four, positive web width around pivots and cutouts |

The tapered pointed ends and fine serif tips necessarily narrow at their very ends, so the slicer's extrusion width will slightly round those details. The relief and all other print geometry passed the indicated profile. Actual printer calibration, first-layer adhesion and material shrinkage still require studio-specific verification.

### Independent rotation — swept-envelope check

For the first clock the lower pointer starts at Z=6.6 mm above the flat rear face; all static clock geometry stops at Z=5.4 mm. Its radial extent is 109.0 mm about the offset pivot; even adding the 11.49 mm offset gives a worst-case radius of 120.49 mm, inside the Ø304.8 mm circle. The second pointer extends 85.0 mm. Clock 2's lower pointer begins at Z=12.6 mm and its swept radius is 101.5 mm: the tallest fixed surface *within that sweep* is the intermediate grooved ring at Z=11.4 mm. Its higher outer numbered ring (Z=16.6 mm) and the inward-protruding numeral arch backings extend only to approximately r=120.3 mm, outside both hand sweeps. The upper pointer extends 82.0 mm. Both clocks also have a 0.60 mm axial separation between the two hands. As a result, apart from the intended central bearing contacts, any relative angle across the full 360 degrees remains geometrically clear of the fixed face and other hand. Neither clock has circuitry or a clock movement.

This is a digital envelope calculation, not a physical rotation test. Bench-test the assembled hands and adjust the locknut before hanging; tolerances, coating thickness and actual printed flatness affect friction.

### Indicative studio planning estimates

PrusaSlicer's generic single-part toolpaths (one-piece bodies, standard assembly components, without optional segmented joiners) imply roughly:

| Clock | Extruded plastic volume | Approximate PLA mass at 1.24 g/cm³ | Total print hours (sequential, generic test profile) |
|---|---:|---:|---:|
| Clock 1 | 177 cm³ | 220 g | 23.3 h |
| Clock 2 | 325 cm³ | 403 g | 38.3 h |

Ask the studio for its real estimate and finishing charges. Parallel printing can reduce elapsed time; modern fast professional printers may substantially change these estimates. These validation G-code files are deliberately not supplied because the final machine and its firmware/profile are unknown.

## Visual comparison and limits

### Clock 1 — geometric metallic

The CAD retains the circular body and integral hanger, paired perimeter rings and Roman I–XIII chapter ring (IIII at four), overlapping divisions and central lattice, the lower circular motifs and two small subsidiary dials, the hollow diamond long hand and narrower pointed hand. The chapter ring was retraced by polar-unwrapping the source photo and measuring stroke positions: its numbers are radial bars, V shapes and X shapes that reach the inner and outer rims, rather than freestanding typographic numerals. The faint or unresolved IX was reconstructed in the lower-left gap using the user's explicit thirteen-number clarification; the exact original IX placement cannot be verified. The upper dome is an arc with two wings closing its base, the axis does not cross its interior, and the large left dial has exactly three small loops. The main large central arc ends at the lower circular motif, rather than crossing it. Each small subsidiary dial contains two fixed spokes and a central hub; exact hand angles remain an approximation. Photo highlights probably reflect the original surface finish; the solid gray CAD material color does not duplicate them.

### Clock 2 — copper, turquoise and gold

The CAD retains the gold outlined outer chapter ring above a separately stepped charcoal ring containing rectangular grooved segments above the recessed turquoise circle. Revision 4 preserves thirteen evenly spaced numerals sculpted in an expressive antique Cochin serif treatment approximating the source's vintage railway-sign lettering, and replaces their circular medallions with rounded inward-facing arches. Each arch has two straight sides joined to the outer gold rim and a semicircular inner head, with the inner chapter line ending where it meets the arch rather than crossing it. The gold relief is supported on matching raised dark backing tabs. The eight perforated orange-copper arms are exactly 45° apart, expand outward from the dark/gold central medallion, flare at the rim, and merge into each other through a connected scalloped outer edge. Two separate-height gold concentric circles and lower-half connecting chords lie below the taller copper relief. The two gold hands have looped and flared ends. The image crops left and right portions of the original; the hidden numerals and exact bezel depth cannot be verified from the source. Heights are functional approximations of the observed depth order. The perforations approximate the visible ornament with printable interconnected shapes: exact curls and individual scroll patterns are not recoverable. The crop/perspective, photo watermark and lighting are not part of the physical design.

The two actual comparison PNGs are included in the package. No claims of pixel-perfect or production-printed equivalence are made. The wall mounting, thicknesses, screws, spacers, snap/adhesive cap retention and other hidden structure are functional design decisions, since the rear photographs and original measurements are not available.
