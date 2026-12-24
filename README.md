# ORBITAL — Warframe Collection Tracker

A local-first Warframe collection tracker prototype.

## Preview

Open `index.html` or `preview.html` in a modern browser. The preview stores checklists in that browser's localStorage.

## React + TypeScript source

The Vite app is in `react-app/`. Run:

```bash
cd react-app
npm install
npm run dev
```

## Current features (v0.5)

- Pitch-black interface with purple/red accents.
- Search and category filters.
- Expandable item cards; clicking the card opens/closes its details.
- Item descriptions loaded from the community Warframe item catalogue when available, with a Warframe Wiki search link.
- Item images loaded from the WFCD/WarframeStat image CDN when available; token-order matching handles naming variants. Brysko has an official promotional-art fallback.
- Component ownership and complete-item ownership tracking.
- Optional components excluded from completion percentages.
- Special melee subcomponents are nested under their parent weapons instead of appearing as standalone items.
- Progress saved locally in the current browser.

## Data sources and limitations

Item metadata and icon filenames are requested from the community-maintained WFCD Warframe items catalogue via the WarframeStat API/CDN. This is a community resource, not an official Digital Extremes service. Descriptions may be unavailable for newly released or unusual entries; in that case, the card links to a Warframe Wiki search.

This remains a local prototype. Shared accounts, Supabase synchronisation, and verified item-by-item crafting recipes are not yet implemented.


## Mastery estimate (v0.5)

ORBITAL now lets each profile mark items as mastered separately from owned. The estimated rank is calculated from mastered equipment XP using the standard MR thresholds (2,500 × rank² through MR30, then 147,500 per Legendary Rank, with LR6 at 3,135,000 XP). The full-database potential is shown separately. It excludes Star Chart nodes, Junctions, Railjack/Drifter Intrinsics and other sources not tracked here. This is an equipment-only approximation, not an account profile lookup.

Mastery XP values: ordinary rank-30 weapons 3,000; Kuva/Tenet/Coda weapons and Paracesis 4,000; Warframes and eligible companions 6,000. Kavasa Prime Collar is a cosmetic collar and is excluded.


## v0.6 additions

- Expanded catalogue to 653 records, including non-Prime Sentinels, robotic weapons, Kubrows, Kavats, Deimos companions, MOAs, Hounds, Archwings, Archguns, Archmelees, Necramechs, modular weapon mastery entries, K-Drives and the Railjack Plexus.
- Added a Star Chart & Intrinsics progression view for Normal and Steel Path Junctions, approximate Origin System node counts by region, Tau missions, and Railjack/Drifter Intrinsics.
- Mastery XP now includes tracked equipment and progression sources. The reference non-Founder pool is displayed as 3,244,138 XP (LR6); the current catalogue/progression records are not yet a complete reconciliation to that reference total, and the remaining gap is intentionally visible rather than silently attributed to nonexistent items.
- Kitgun chambers are represented once in Modular Weapons, not separately as Primary and Secondary entries. Duplicate names are counted once for mastery.
- Tau currently has two playable mission regions, Fornax and Perita. Natahgasa is a hub/vendor location, not a third playable node map. Update 45 lists 12 Tau missions and first-time Mastery rewards for Normal and Tau Steel Path.

Progress is saved locally in the same browser. Existing ownership, component and mastered-item storage keys are preserved; the new Star Chart/Intrinsic state uses `orbital-progression-v1`.


## v0.7 interface updates
- Added subtle scroll-reveal and hover/press transitions, with reduced-motion support.
- Clicking the Mastery Estimate panel opens the Mastered Items view; a sidebar shortcut is also available.
- Enlarged Star Chart and Intrinsics typography, cards, rows and controls.
- Completed Star Chart checkboxes become green achievement tiles; Intrinsic rows are highlighted when a rank is entered.

## v0.8 changes
- Removed scroll-reveal entrance animations that caused opacity/position lag and made updates feel like page refreshes; kept lightweight hover feedback.
- Progression inputs now update without rebuilding the entire view, preventing scroll jumps and making checkbox changes immediate.
- Fixed the Tau Perita checkbox key mismatch so all Fornax and Perita mission checkboxes persist and show the green completed state.
- Replaced Origin System numeric node-count fields with clearer regional progress sliders.
- Expanded the progression layout across the available page width, with responsive columns.
- Added a deliberate Reset Progression control for clearing saved Star Chart, Tau and Intrinsics data in this browser. This is useful if old test values are already stored locally and inflating the mastery estimate.


## v1.0 update
- Restored the Mastery Rank panel visibility by removing hidden reveal-state dependence and disabling page-level reveal/refresh motion.
- Mastered view now always displays an Account Progression panel, including an explanatory empty state when no progression XP has been recorded.
- Expanded catalogue from 653 to 802 unique records using the supplied missing-item audit (151 additions), including Excalibur Umbra and the listed melee and Syndicate weapons.
- Removed the duplicate Prism Dual Decurions entry; Prisma Dual Decurions remains.
- Exported a refreshed category-organized audit list.


## v1.3 changes
- Restored subtle scroll-triggered reveal animations with reduced-motion accessibility support.
- Sorted items alphabetically within every category, including Warframes.
- Added collection-only categories for Primed Mods, Frame Arcanes, Primary Weapon Arcanes, Secondary Weapon Arcanes, Melee Arcanes, Zaw Arcanes, Kitgun Arcanes, Amp Arcanes, and Incarnons.
- Collection-only records are ownership trackers and explicitly award 0 Mastery XP; they do not show a Mastered button or affect the mastery estimate.


## v1.3 changes
- Removed card expansion-on-click and press/scale motion; component details open only through the Components control. Scroll reveal remains enabled without replaying on already revealed cards.
- Added Normal / Prime filters within the Melee category.
- Restored the Star Chart & Intrinsics navigation entry and made the long sidebar list independently scrollable.
- Reordered sidebar categories into a Warframe-oriented sequence.
- Added distinct owned-not-mastered (amber) and mastered (green) card states.
- Improved progression slider tracks with a dark unfilled segment and live purple completion fill.
- Added rotating planet-style icons and a gently animated Railjack illustration.
- Added MENTALICITY · ALPHA v1.3 credits.


## Accounts and cloud saves
See [ACCOUNT-SETUP.md](ACCOUNT-SETUP.md) for Supabase authentication, Google login, database security, and Cloudflare environment configuration.
