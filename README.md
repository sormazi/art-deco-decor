# Art Deco Decor

Parametric decorative objects for a holiday event: two 12-inch Art Deco clock reproductions and a lightweight five-inch vintage hot-air-balloon ornament. Designed in OpenSCAD and validated with PrusaSlicer for FDM printing.

## Production designs

| Design | Current version | Printable size | Files |
|---|---|---|---|
| Geometric metallic clock | Revision 4 | 304.8 mm diameter | [Clock files](clocks/revision4/) |
| Turquoise, copper and gold clock | Revision 4 | 304.8 mm diameter | [Clock files](clocks/revision4/) |
| Emerald and ivory balloon | v1 | 126.8 × 82.1 mm | [Balloon files](balloons/) |

## Art Deco clocks — Revision 4

<img src="clocks/revision4/Clock_1_Revision4_Front.png" alt="Geometric clock" width="360"> <img src="clocks/revision4/Clock_2_Revision4_Front.png" alt="Turquoise and gold clock" width="360">

Both clocks have 13-number dials, independently adjustable hands and no clock movement. The second includes a stepped bezel, arched numeral frames, and eight equidistant copper-colored radial motifs. Main faces can be printed in one piece on a suitable large-format printer or in four segments for smaller beds.

- [Printing and assembly instructions](clocks/revision4/PRINT_AND_ASSEMBLY.md)
- [Studio fabrication brief](clocks/revision4/STUDIO_BRIEF.md)
- [Validation and reference comparison](clocks/revision4/VALIDATION.md)
- [Print-ready release downloads](https://github.com/sormazi/art-deco-decor/releases/tag/clocks-v4)

## Vintage emerald balloon — v1

<img src="balloons/Balloon_Preview.png" alt="Front and angled views of the double-sided balloon relief" width="750">

Print two matching support-free relief halves and bond them back-to-back for a five-inch ceiling ornament. The emerald and ivory panels, raised cream rope lattice and textured wicker basket are designed for economical manual coloring. Batch plates for 220 mm and 256 mm beds are provided.

- [Printing and finishing instructions](balloons/PRINT_AND_FINISH.md)
- [Cost comparison and validation](balloons/COST_AND_VALIDATION.md)
- [Batch layouts](balloons/Batch_Layouts.png)
- [Print-ready release download](https://github.com/sormazi/art-deco-decor/releases/tag/balloons-v1)

## Working with the models

Open `.scad` files with OpenSCAD. Clock sources share `clock_common.scad`; keep all three files in the same directory. Select the appropriate `part` parameter, preview (F5), render (F6), and export STL. The balloon source exposes `height_mm` for uniform scaling; recheck dimensions and printability after modifications.

The `STL/` folders contain production meshes. `Checks/` contains actual slicer results and mesh validation. The hollow balloon comparator in `balloons/Checks/` is a benchmark, not a recommended production part. Rendered colors are finishing guides and are not encoded in STL files. Machine-specific G-code is deliberately not included.

## Reference and rights

Private work-in-progress repository. The clocks and balloon are reconstructed from supplied reference photography, so do not redistribute the reference images or publicly publish the designs without verifying rights and permissions. No open-source license is asserted for the third-party references.
