> Déplacé depuis `lowdit-brand/docs/GITHUB-PAGES-LOWDIT.md` le 2026-11-26 : méthode, pas marque.

# GitHub Pages — thèmes Lowdit

Chaque dépôt thème (Minigo, Resugo, Repogo, Sligo, Fromago) embarque :

- `.github/workflows/gh-pages.yml`
- `.github/hugo-site-dir` — par défaut `exampleSite`
- `lowdit-kit/scripts/ci/hugo-pages-build.sh` (workflow réutilisable du kit)

## Choisir la source Hugo

| Cas | `.github/hugo-site-dir` |
|-----|-------------------------|
| Démo / téléchargement du module (contenu fourni) | `exampleSite` |
| Site édité via GitHub à la racine du repo | `.` |

**Priorité de résolution** (script) :

1. Variable d’environnement `HUGO_SITE_DIR` (workflow manual ou secret)
2. Fichier `.github/hugo-site-dir`
3. `hugo.toml` / `config.toml` à la racine → `.`
4. Sinon `exampleSite/`

## Lancer à la main

```bash
../lowdit-kit/scripts/ci/hugo-pages-build.sh "https://owner.github.io/repo/"
```

Pagefind : si `params.lowdit.search = "pagefind"`, le script parent `scripts/build-with-pagefind.sh` est utilisé quand il existe.

## Lot 1 modules (2026-10-21)

| Module | Doc dépôt | État URL org `lowdit.github.io` |
| --- | --- | --- |
| Sligo | `sligo/docs/GITHUB-PAGES.md` | **live** `/sligo/` |
| Repogo | `repogo/docs/GITHUB-PAGES.md` | **live** `/repogo/` |
| Resugo | `resugo/docs/GITHUB-PAGES.md` | **live** `/resugo/` |
| Fromago | `fromago/docs/GITHUB-PAGES.md` | **live** `/fromago/fr/` |
| Vitrine org | `lowdit-site/` (clone local du dépôt `lowdit/lowdit.github.io`) | publier branche `main` → root |

Synthèse vitrine : [`../../lowdit-site/docs/LOT-1-GITHUB-PAGES.md`](../../lowdit-site/docs/LOT-1-GITHUB-PAGES.md).

Un dépôt = **un** site Pages (`/module/` ou custom domain unique). Pour un **sous-domaine autonome** depuis une **section** du même repo : second projet Netlify/Cloudflare, ou second dépôt Pages — [`lowtech-dev-method/docs/SITE-AUTONOME-SECOND-BUILD.md`](lowtech-dev-method/docs/SITE-AUTONOME-SECOND-BUILD.md).

Workflows `gh-pages.yml` : Hugo **0.170.1** extended (défaut du workflow réutilisable `hugo-pages.yml`).
