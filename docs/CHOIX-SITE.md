# Choix spécifiques — vitrine lowdit-site

> Packs : [`PILOTE-PACK-COMPTES-RENDUS.md`](PILOTE-PACK-COMPTES-RENDUS.md) · statut observatoire : [`STATUS-OBSERVATOIRE.md`](STATUS-OBSERVATOIRE.md)

## Fiche univers (config effective)

```yaml
universe:
  id: lowdit-site
  url: https://lowdit.fr
  métier: "Vitrine écosystème Lowdit — packs, moteurs, exemples"
  siteProfile: hub
  view: catalog
  reason: >-
    Profil hub (plusieurs parcours : packs, référent, moteurs) avec posture
    catalogue sobre (index, listes, tuiles) — pas l'observatoire thinktank
    (header nuit dense). Si view était omis, hub dériverait en thinktank
    (resolve-view Minigo).
  compositions:
    - landing   # accueil vitrine, partial home/vitrine.html
    - kiosk     # grille packs data/packs.yaml
    - dashboard # page status (layout status-observatory)
  outputs: [HTML]
  localSkin: layouts + assets vitrine (pas de views/*.css métier dédiée)
```

**Lecture Hugo** (`config/_default/hugo.toml`) : `siteProfile = "hub"`, `view = "catalog"`, `listStyle = "timeline"`, accueil via layout site (`ds-home` / vitrine selon évolution).

## `data/packs.yaml`

Les champs `siteProfile` et `view` sur chaque pack sont des **recommandations pack**, pas la config du site courant. Ils doivent utiliser le vocabulaire fermé (voir `bin/lint-hugo-variations.py`).

## Références

- Guide rédacteur : `lowdit-brand/brand/GUIDE-VARIATIONS-STYLES-REDACTEUR.md`
- Revue config : `lowtech-dev-method/plans/done/REVUE-CONFIG-HUGO-VARIATIONS-2026-11-13.md`
