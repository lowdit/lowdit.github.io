# Choix spécifiques — vitrine lowdit-site

> Packs : [`PILOTE-PACK-COMPTES-RENDUS.md`](PILOTE-PACK-COMPTES-RENDUS.md) · statut observatoire : [`STATUS-OBSERVATOIRE.md`](STATUS-OBSERVATOIRE.md)

## Fiche univers (config effective)

```yaml
universe:
  id: lowdit-site
  url: https://lowdit.fr
  métier: "Vitrine écosystème Lowdit — packs, moteurs, exemples"
  model: hub
  sheet: catalog
  reason: >-
    Modèle hub de minigo (plusieurs parcours : packs, référent, moteurs) avec
    la feuille catalog, sobre (index, listes, tuiles) — pas la feuille
    thinktank du hub (en-tête nuit dense).
  compositions:
    - landing   # accueil vitrine, partial home/vitrine.html
    - kiosk     # grille packs data/packs.yaml
    - dashboard # page status (layout status-observatory)
  outputs: [HTML]
  localSkin: layouts + assets vitrine (pas de views/*.css métier dédiée)
```

**Lecture Hugo** (`config/_default/hugo.toml`) : `model = "hub"`, `[params.lowdit.models.hub] sheet = "catalog"`, `listStyle = "timeline"`, accueil via le partial du site `home/vitrine.html`.

## `data/packs.yaml`

Le champ `model` de chaque pack est une **recommandation pack**, pas la config du site courant. Il nomme un modèle déclaré par un module (contrôle : `bin/lint-hugo-variations.py`).

## Références

- Guide rédacteur : `lowdit-kit/docs/MODELES.md`
- Revue config : `lowtech-dev-method/plans/done/REVUE-CONFIG-HUGO-VARIATIONS-2026-11-13.md`
