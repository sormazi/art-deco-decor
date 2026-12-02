# Production comparison — emerald vintage balloon

## Recommendation

Produce **10 double-sided relief balloons** (20 matching print halves). Both faces are finished for ceiling suspension. Compared with modeled hollow halves, this option is materially cheaper, flatter to print, and requires no supports. The 127 mm overall height complements the two 304.8 mm clocks instead of competing with them.

The source photograph's balloon, panel rhythm, diamond net, suspension ropes and wicker basket have been reconstructed as printable relief. The front/angled previews are rendered from the actual STL triangle geometry and display the suggested paint colors; they are not photographs or a full-sphere simulation. Fine photographic rope and wicker details are approximated at a printable scale. Actual assembled strength and paint finish have not been physically tested.

## Measured slicing results

OpenSCAD 2021.01 generated the relief and hollow benchmark meshes. PrusaSlicer 2.9.7 generated toolpaths using the same generic FDM material/profile: 0.4 mm nozzle, 0.20 mm layer/first layer height, three perimeters, four solid top/bottom layers, 15% infill, PLA at 1.24 g/cm³, 205/60 °C. The hollow benchmark includes bed supports and a 3 mm brim; the relief does not need supports. Times are generic sequential machine-hours, not promises for an actual printer or studio.

| Test layout | PLA | Machine time | Supports |
|---|---:|---:|---|
| Single relief half | 14.21 g | 1h 58m 20s | None |
| 220 mm plate, 2 halves | 28.41 g | 3h 56m 31s | None |
| 220 mm plate, 3 halves | 42.62 g | 5h 54m 42s | None |
| 256 mm plate, 4 halves | 56.83 g | 7h 52m 45s | None |
| Hollow benchmark half | 38.57 g | 2h 53m 45s | Yes |

One complete two-sided relief is two halves (28.42 g, approximately 3h 57m). One complete hollow benchmark is two supported shells with flat basket/rope geometry (77.14 g including support waste, approximately 5h 48m). The latter requires about 2.7× the filament and 47% more machine time, even before adding fully modeled curved rope detailing; the hollow balloon is therefore not the economical recommendation.

All four production STL files and the benchmark passed actual slicing with no reported errors or warnings. Exact-edge triangle checks found zero nonmanifold edges and zero zero-area triangles; each single ornament is a closed connected shell and each batch has its intended count of disjoint closed shells. The single half measures 82.053 × 126.800 × 2.500 mm; the double-sided ornament thickness is nominally 5.0 mm. Quantities and placements are verified for the indicated square beds only; a printer-specific slicer review is still needed before production.

## Batch comparison and cost model

Assumptions: $25/kg for standard PLA and an illustrative $2/machine-hour low-cost printing arrangement, without paid painting, assembly, setup, sales tax, delivery or commercial markups. This is a planning model, not a vendor quote. On a free/self-service campus machine, omit the machine-hour charge; the material-only column is a useful lower bound. Use 256 mm four-half plates plus a one- or two-half remainder for the relief batch estimates. Hollow shell estimates assume sequential single-half prints.

| Complete units | Construction | PLA (g) | Estimated print hours | Material only | Modeled raw print cost |
|---:|---|---:|---:|---:|---:|
| 5 | One-sided flat back | 71 | 9.9 | $1.78 | $21.51 |
| 10 | One-sided flat back | 142 | 19.7 | $3.55 | $42.95 |
| 20 | One-sided flat back | 284 | 39.4 | $7.10 | $85.89 |
| 5 | **Two-sided relief** | 142 | 19.7 | $3.55 | $42.95 |
| 10 | **Two-sided relief** | **284** | **39.4** | **$7.10** | **$85.89** |
| 20 | **Two-sided relief** | 568 | 78.8 | $14.21 | $171.79 |
| 5 | Hollow 3D benchmark | 386 | 29.0 | $9.64 | $67.56 |
| 10 | Hollow 3D benchmark | 771 | 57.9 | $19.29 | $135.12 |
| 20 | Hollow 3D benchmark | 1,543 | 115.8 | $38.57 | $270.24 |

The recommended 10-unit production run uses five full four-half plates on a 256 mm machine. Alternatively, six three-half plates and one two-half plate fit a 220 mm machine (roughly 39h 25m total sequential time). Multiple printers can reduce elapsed time, subject to reservation limits.

## $500 all-in project budget

| Budget target | Allocation |
|---|---:|
| Two 12-inch Art Deco clocks, raw print | $300 |
| Ten double-sided balloons, raw print | $100 |
| Paint, adhesive, hardware and assembly supplies | $70 |
| Contingency | $30 |
| Total ceiling | **$500** |

Revision 4's two clock estimates use about 623 g of PLA. With ten two-sided balloons the combined project uses around 907 g of filament before waste, prototypes, supports outside the supplied settings or paint. Campus self-service or a low-cost hobbyist is the most promising way to stay within $500; the earlier $811 commercial quote for the raw clocks alone would already exceed it. Do not purchase until clock and balloon production quotes, pickup timing, and finishing costs have been confirmed.
