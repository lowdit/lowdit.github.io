# État du projet — Lowdit Site

Dernière vérification : **2026-12-08** (revue d'alignement ; `./test-all.sh` du 2026-12-07 15:44, 46 verts / 4 rouges ; faits Git relevés le 2026-12-08). Décisions : `../lowtech-dev-method/DECISIONS.md` (D13 : registre unique). Cap : `../lowtech-dev-method/plans/drafts/P-cap-decembre-2026.md`.

Rôle : couche 6 : vitrine de l'organisation (non gelé).

## Faits vérifiés

- Branche `master`, dernier commit `c59c621` (2026-12-07 15:32), 1 commit non poussé.
- **8 fichiers modifiés non commités** (`data/modules.yaml`, `data/status/latest.yaml`, layouts de l'observatoire et de l'accueil, `view-body-class.html`, `score-badge.html`, `module-grid.html`) et 1 fichier non suivi (`header-motion-enabled.html`), plus le workflow `gh-pages.yml` corrigé le 2026-12-08. `bin/boussole` : « HORS CAP ».
- `go.mod` : `minigo` en pseudo-version `20261021…` avec `replace => ../minigo`. Hugo 0.170.1.

## Contrôles exécutés (2026-12-07, `./test-all.sh`)

- Verts : build développement et production ; `check-coque`. Budget CSS : 68 Ko pour un plafond de 74.
- Banc de cascade : 68 écarts sur 9 pages. Frontières : 8 (F2 1, F4 2, F5 4, F8 1).

## Non exécuté ou non vérifié

- `./test-all.sh --render` (ui-check, rendu servi) ; lecteur d'écran et utilisateurs ; CI distante (GitHub Actions).
- Rattachement des 8 fichiers non commités à une étape du cap : non établi.

## Écarts connus

- 2026-12-08 (non commité) : `data/lowdit/modules/lowdit-site.yaml` déclare `product-doc` sur toute page (pages d'observatoire `.lowdit-product`), depuis R2 (D21). Banc kit avant/après : 0 écart.
- Tranché le 2026-12-08 (humain) : `@main`. Le commit `97e44b2` (10:19) avait épinglé `@v0.2.0` ; le working tree le remet sur `@main` (D23), non commité.
- Travail hors cap en cours ; à rattacher à une étape ou à parquer (AGENTS.md racine).
- Le workflow appelait le kit en `@v0.2.0` ; corrigé en `@main` (D23), non commité.

## Prochaine étape (cap)

Aucune ; décision humaine sur le sort des 8 fichiers.
