# Peptide Calculator

A single-page web app for peptide measurement, dosing, and cycle planning. No build step, no dependencies — one HTML file you can drop into GitHub Pages.

## Features

- **Calculator tab** — pick syringe size (0.3 / 0.5 / 1.0 ml), vial mg, bac water ml, and dose mcg; the app tells you the exact unit mark to pull the syringe to and warns if the dose volume exceeds the syringe.
- **Reconstitution tab** — compute concentration (mcg/ml, mg/ml) and how much peptide each insulin-syringe unit will deliver across all three syringe sizes.
- **Cycle Planner tab** — build a dosing cycle from one or more **phases**:
  - *Active* phases have a dose, a frequency (every N days), and a duration in days
  - *Rest* phases skip N days with no dose
  - Reorder, add, and delete phases — perfect for **titrating up or down**, alternating on/off cycles, or inserting breaks
  - Generates a full schedule with checkboxes to mark doses as taken; tracks cumulative intake, remaining peptide in the vial, and doses left at the current rate
- **Click-to-convert units everywhere** — every quantity in the UI is a chip you can click to switch between μg / mg / g and μl / ml / l. Display flips instantly across the whole UI; canonical SI values stay correct underneath.
- **Persists across reloads** — state lives in `localStorage`. There's also JSON **export/import** so you can back up your cycle or move it between devices, and a **Reset** button to start over.

## Run locally

No build, no dependencies. Either open `index.html` directly in a browser, or:

```
python3 -m http.server 8000
# then visit http://localhost:8000/
```

## Host on GitHub Pages

1. Push this repo to GitHub.
2. Settings → Pages → Source: `Deploy from a branch`, Branch: `main`, Folder: `/ (root)`.
3. Visit `https://<your-username>.github.io/<repo-name>/`.

The `.nojekyll` file ensures GitHub Pages serves the HTML as-is rather than running Jekyll.

## Sanity check (matches `pic.png`)

| Syringe | Vial   | Bac water | Dose       | Pull to |
| ------- | ------ | --------- | ---------- | ------- |
| 0.3 ml  | 15 mg  | 3 ml      | 1000 mcg   | **20**  |
| 0.5 ml  | 10 mg  | 2 ml      | 250 mcg    | **5**   |

## Disclaimer

This is a measurement utility. It does not constitute medical advice. Double-check every calculation against your own math and clinician guidance before dosing anything.
