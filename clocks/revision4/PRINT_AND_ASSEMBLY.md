# Two 12-inch art deco clocks — Revision 4

Manual-hand, motorless wall decorations. All design cues come from the two pictures embedded in the **Art deco clocks** row of the supplied Google Sheet. CAD units are millimetres.

## Choose the printing arrangement

**Preferred professional studio option:** a calibrated FDM printer with at least 350 × 350 mm of usable XY bed area, a 0.4 mm nozzle, PLA or PLA+, and a flat build plate. Print each `face` STL in one piece. The first clock has a 304.8 mm circular body plus the reference's top hanging loop; its overall height is 326.26 mm. Clock 2 is 304.8 × 304.8 mm. This option avoids front seams.

**Smaller printer option:** if the studio has only a 220 × 220 mm bed, substitute `segment0` through `segment3` for the corresponding `face` STL. The first clock's diagonal cuts preserve the visible hanging loop in one piece. Clock 2's insert and medallion still print as individual complete disks. The artist-facing parts are dimensionally identical except for a 0.20 mm total assembly allowance along the seams. Print one of each segment; do not print both the face and its four segments.

### Dimensions and materials

| Component | Clock 1: geometric metallic | Clock 2: turquoise / brass |
|---|---|---|
| Nominal diameter | 304.8 mm / 12 in | 304.8 mm / 12 in |
| Main face thickness | 4.2 mm backing + 1.2 mm relief, 5.4 mm max | 4.2 mm backing, three distinct levels, bezel up to 16.6 mm |
| Turquoise inset | — | Ø193.0 mm; 2.0 mm backing + 1.6 mm relief |
| Fixed center medallion | Integrated into face | Ø62.0 mm; 2.0 mm backing + 1.6 mm relief |
| Inset / medallion fit | — | 0.5 mm outer radial gap; 0.4 mm center radial gap |
| Lower hand / upper hand | 109 / 85 mm from pivot, 2.2 mm thick | approximately 101.5 / 82 mm from pivot, 2.2 mm thick |
| Lowest hand underside | 6.6 mm above back | 12.6 mm above back |
| Clearance above face in swept radius | 1.2 mm | 1.2 mm above grooved ring (highest outer numeral ring lies outside swept radius) |
| Axial gap between hands | 0.6 mm | 0.6 mm |
| Overall circle | Matte/metallic silver-grey | Matte charcoal/black |
| Raised details | Dark bronze/charcoal | Copper filigree; gold numeral rings and center |
| Hands | Dark bronze/black | Gold/brass |

The first clock's visible pointer center is intentionally about 3.30 mm to the left and 11.00 mm above the body center. Its two lower subsidiary dials each have two fixed spokes and a small center hub. Its Roman chapter ring runs I–XIII in the source's radial stroke style, with IIII at four. The dome and two wings, three upper-left loops, and terminating central arc are traced from the reference. The second pivot is centered. Both have two independently rotating main hands. Clock 2 has thirteen ornate antique-serif numbers, each framed by an inward-facing rounded arch anchored to the outer rim, and eight copper arms spaced exactly 45° apart, joining at their scalloped edges. Its turquoise field is at Z=6.2 mm, gold concentric lines at Z=7.0 mm and copper highlights at Z=7.8 mm; its intermediate dark grooved bezel has a Z=9.8 mm floor and Z=11.4 mm tops, while the black numbered annulus is at Z=15.2 mm and raised gold details at Z=16.6 mm. The apparent iridescence/lighting of the first photo is not modeled as permanent colored sectors.

## STL part list

Every file starts with `Clock_1_` or `Clock_2_` in its own folder.

| Suffix | Quantity per clock | Purpose |
|---|---:|---|
| `face` | 1 | Main one-piece body; **OR** use all four segments |
| `segment0` to `segment3` | 1 each if segmented | Quadrants in assembly coordinates |
| `hand_long` | 1 | Lower rotating hand |
| `hand_short` | 1 | Upper rotating hand |
| `spacer` | 1 | Fixed lower pivot spacer |
| `shim` | 1 | 0.6 mm separator between rotating hands (a nylon/PTFE washer of the same thickness is preferable) |
| `cap` | 1 | Conceals M4 nut; STL is pre-oriented closed end toward build plate |
| `joiner` | 8–12 if segmented | Glue onto back across seams; one-piece bodies don't need these |
| `bumper` | 2–3 optional | Back wall standoffs (adhesive felt pads also work) |
| `inset` | 1 for Clock 2 | Turquoise background with copper perforated relief |
| `center_medallion` | 1 for Clock 2 | Dark fixed hub with gold concentric relief |
| `hanger` | 1 for Clock 2 | Concealed keyhole wall hanger |

### Hardware (not printed)

- Clock 1: one M4 × 16 mm button-head machine screw. Clock 2: one M4 × 22 mm button-head machine screw (or trim and deburr an M4 × 25 mm screw to 22–23 mm under-head length). Use a head ≤8.3 mm diameter and ≤2.65 mm high so it seats in the rear recess. A smooth-shank screw or suitable shoulder screw is preferable where available; a regular M4 machine screw is usable for a manual display with washers. Verify the actual locknut fully engages and its shaft end fits under the cap.
- One M4 nylon-insert locknut per clock (approximately 7 mm across flats).
- One ~0.4–0.6 mm thin M4 washer above the upper hand; nylon/PTFE is useful for friction control. Optional 0.6 mm washer instead of the printed separator.
- A wall-appropriate screw/hook and anchor, with head suitable for the hanging opening. Use epoxy or a material-compatible adhesive only on fixed parts; removable silicone or a tiny piece of tape can secure the decorative cap to the locknut.

The nominal stationary through-hole is Ø4.6 mm and hand bores are Ø4.7 mm: 0.6 and 0.7 mm diametral clearances, respectively, over an M4 shaft. The back head recess is Ø8.5 × 2.65 mm. A 0.6 mm spacer prevents hand-on-hand contact. **Do not rigidly torque the locknut:** adjust it so the pointers remain at a chosen angle but can turn independently. Clean elephant's foot or lightly ream holes if the specific printer requires it. Do not glue either hand or its bearing surface.

## Print settings

- FDM, 0.4 mm nozzle. Verified slicing setup: 0.20 mm layers and first layer, three perimeters, four top and four bottom solid layers, 15% infill, supports off. PLA baseline 210 °C nozzle / 60 °C bed; use the studio's filament-specific profile. For a smoother finish, 0.16 mm layers are also sensible; validate the studio's color-change layer positions.
- Print all STLs in their exported orientations, flat. Place base/segments back-down so the front relief is on top; the hanger pocket faces upward. The cap is already flipped for printing. Use a smooth PEI/appropriate flat plate and allow the big pieces to cool flat. Consider an appropriately sized brim for a large one-piece face; don't add a broad brim to the tight 220 mm Clock 1 quadrants.
- Clock 1: print silver-grey base to Z=4.2 mm and change to dark bronze/charcoal at the next layer, or paint the raised artwork. Print two hands and cap dark bronze separately. Metallic grey is a better practical approximation of the reflective reference than a fixed gold/silver gradient.
- Clock 2: print black bezel; paint raised numeral medallions, numerals and border gold (a color change above Z=15.2 mm produces gold top surfaces while keeping the middle grooved ring dark). Print the inset turquoise, gold from Z=2.0 mm to 2.8 mm, then copper/orange from Z=2.8 mm to 3.6 mm; for cleanest colors, paint the two gold concentric rings and lower-half connecting segments separately from the taller flared copper ornament, or use the studio's multicolor process. Print the center medallion in charcoal up to Z=2.0 mm, then gold. Print hands/cap gold. Use fine metallic paint or a studio's multi-material process; avoid thick paint on fitting surfaces or inside pivots.
- Show the studio both comparison images. The photograph's metal sheen and fine scrollwork are reasonable targets for hand finishing; neither image supports exact hidden depth or pixel-perfect reconstruction.

## Assembly

1. **Optional quadrant assembly.** Lay the four face pieces front-down on a clean flat padded surface, aligning the outer ring. Dry-fit and verify the central hole. Bond the edges with appropriate adhesive. Glue two or three `joiner` plates across each seam on the back, with their long dimension perpendicular to the seam. Keep the central pivot and wall mounting area clear. Let cure flat. Do not fill the pivot with glue; a hairline front seam is normal. For Clock 2, the concealed hanger can bridge the top seam.
2. **Clock 2 only:** dry-fit the Ø193 mm turquoise insert into the circular recess in the bezel, then the Ø62 mm dark/gold medallion into the central opening. Align the central hole with the base; attach the fixed parts with a few thin dabs of appropriate adhesive inside their rims or on their backs. Keep adhesive out of the moving stack and leave recess faces seated flat.
3. Insert the appropriate M4 screw from behind, through the recessed hole. The *order of the stack from the face outward* is: fixed face / medallion → printed lower spacer → long hand → 0.6 mm separator → short hand → thin washer → M4 locknut → decorative cap.
4. Hold the rear screw and tighten the locknut gently. Check each hand can sweep 360° with the other stationary, including directly passing over it, and remains positioned under gravity. If the hands are too loose, tighten the locknut a fraction; if stiff, back it off. If rubbing occurs, check flatness and washer/spacer installation. Do not glue the shaft, nut or rings to the hands. Attach the cap only to the nut with a snug fit, tape or tiny removable silicone dab; it must not clamp the upper pointer.
5. **Wall mounting:** Clock 1 has the integral visible hanging loop copied from the picture. Use a suitably sized hook or screw. Clock 2 uses the separate rear keyhole hanger, adhered vertically on the back near +120 mm above center (wide entry below the narrow retaining slot). Place adhesive only on the hanger's outer contact area, not inside its head pocket. Put two bumpers or equal-thickness felt pads low on the back. For segmented bodies, ensure the rear joiner plates do not prevent the hanger or bumpers from sitting flush, and use appropriately rated wall hardware.
6. Set the finished clock on the wall and manually position the two hands. It is a decoration, **not a working timekeeper**; no movement, motor or electrical mechanism is supplied.

## Editable CAD source

Open `Clock_1_Geometric.scad` or `Clock_2_Turquoise.scad` in OpenSCAD with `clock_common.scad` in the same directory. The default `part="assembly"` shows the assembled model; change the `part` selector and render/export each STL individually. Named dimensions, traced linework and pointer angles can be edited directly. Clock 2's source uses the Cochin Regular font for the antique serif numeral shapes; the delivered STLs already contain the outlines and require no font installation. The size and clearance values above reflect the delivered 12-inch geometry. If you change the body diameter, review the fixed millimetre coordinates used by the second clock before exporting.

`Clock_1_Revision4_Comparison.png` and `Clock_2_Revision4_Comparison.png` pair the sole source images with straight-on and angled renderings of the actual exported CAD mesh assemblies. Detailed validation and the known visual limitations appear in `VALIDATION.md`.
