# StudyFlow OS

**Next-generation, empty-first single-page academic operating system** engineered for university students, with first-class support for the **KTU (APJ Abdul Kalam Technological University)** curriculum.

> **Empty-First Guarantee:** StudyFlow OS starts with a completely empty `localStorage` vault. No fake subjects, fake attendance, fake CIE scores, fake grades, or demo exams are preloaded.

---

## Quick Start (Local Testing)

**Requirement:** [Node.js 20 LTS](https://nodejs.org/) or newer.

### Windows
Double-click `run-windows.bat`, or run in terminal:
```bash
npm install
npm run dev
```

### macOS / Linux
```bash
chmod +x run-mac-linux.sh
./run-mac-linux.sh
```

### Production Build & Typecheck
```bash
npm run build
npm run preview
```

---

## Architecture

- **Frontend:** React 18, TypeScript, Vite 6
- **3D & Motion:** Three.js (procedural studio HDRI + chamfered titanium rings + physical transmission core + WebGL fallback), GSAP + ScrollTrigger, Framer Motion
- **Icons:** Lucide React (zero emoji icons)
- **Persistence:** Versioned `localStorage` vault (`studyflow_os_vault_v1`) + `IndexedDB` binary attachment store (`studyflow_os_attachments`) for Notes
- **Navigation:** Spatial floating dock (desktop), touch-friendly adaptive drawer (mobile), and global **`Ctrl + K` / `⌘ + K`** command palette

## All 12 Integrated Workspaces

1. **Overview** — Live synthesis calculated strictly from entered records
2. **Attendance Guard** — KTU 75% (configurable) threshold, safe-bunk & recovery calculator, history log
3. **CIE Ledger** — Internal exams, assignments, quizzes & lab internals with configurable rules (`Sum`, `Weighted`, `Best of N`)
4. **Timetable** — 7-day weekly schedule with interval-overlap clash detection
5. **SGPA / CGPA** — Multi-semester credit-weighted calculator with editable grade scale & scheme-aware % conversion
6. **Labs** — Experiment tracking across Completion, Observation, Record Submission, and Viva
7. **Credits** — Degree-credit target, category breakdown, Registered / Completed / Pending tracking
8. **Subject & Presets** — Unified course roster (active semester + KTU cross-semester backlogs, Honours, Minor & additional subjects), 21-branch KTU B.Tech presets (`CS`, `IT`, `AI`, `CR`, `AD`, `AM`, `CB`, `CD`, `CC`, `CX`, `EC`, `EE`, `EB`, `EI`, `IC`, `ME`, `CE`, `CH`, `AU`, `MT`, `FS`), and module-by-module topic & revision checklists
9. **Assignments** — Upcoming, Overdue, and Submitted views with priority and subject links
10. **Exams** — Series & end-semester exam timeline with live countdown and prep tracking
11. **Notes** — Subject-linked & quick notebook with local IndexedDB file attachments
12. **Vault Settings** — Student Profile (name, register number, branch, institution), human-readable Text (`.txt`) & JSON backup/export, validated import (`Merge` / `Replace`), `Cruise` / `Calmer` motion, accent lighting (`Violet` / `Ice` / `Cyan`), and exact **`CONFIRM`**-gated Factory Reset

## Preset Curriculum Transparency

Complete **S1–S8** KTU 2024 Scheme curriculum templates (168 semester templates across all **21 KTU B.Tech branches**, totaling 167 academic credits + 3 activity points = 170 degree credits) plus KTU 2019 Scheme `CS` S3 are included in `src/data/presets.ts`:
- **KTU 2024 Scheme — Group A (Information Science):** `CS`, `IT`, `AI`, `CR`, `AD`, `AM`, `CB`, `CD`, `CC`, `CX` — full S1–S8 (20 / 24 / 25 / 24 / 23 / 23 / 17 / 11 cr)
- **KTU 2024 Scheme — Group B (Electrical Science):** `EC`, `EE`, `EB`, `EI`, `IC` — full S1–S8 (including EEE `GBEST213` in S2 and dual-lab S6 with `PCEEL609`; note `IC` S6 Slot B `PCICT602` is flagged for official PDF confirmation)
- **KTU 2024 Scheme — Group C (Physical Science):** `ME`, `CE`, `CH`, `AU`, `MT`, `FS` — full S1–S8 (including CE `GCESL218` in S2, `GZEST605` Design Thinking in S6, and dual-lab S6 for `ME` `PCMEL609` and `CE` `PCCEL609`)
- **KTU 2019 Scheme:** `CS` S3 verified course listing (22 cr)

For S4–S8 Program Electives (`PE..T41N`–`86N`), Open Electives (`OE..T61N`–`83N`), and HMC electives (`UEHUT704`), replace placeholder codes with the exact elective course codes allotted by your college. Always confirm batch-specific Physics/Chemistry pairings and latest KTU revisions against your official syllabus PDF.

## Verification Notes

Generated in a Python-only environment (Node.js/npm/browser were not present during packaging). Static file integrity, TypeScript import/export references, JSON validity, and empty-first vault defaults were checked statically via Python. Run `npm install`, `npm run build`, and test interactively in your browser to complete runtime verification.
