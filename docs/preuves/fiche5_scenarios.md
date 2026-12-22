# Scenarios de detection (22/12/2026)

Chaque essai est une Pull Request fermee sans fusion. Tous les controles `check` sont au vert.

| Modification | Pull Request | Execution | Resultat observe |
|---|---|---|---|
| Un fichier de dev/application | #6 | https://github.com/Sahellwl/infrastructures-programmables/actions/runs/51168967102 | Seul dev/application est traite |
| dev/network et dev/application | #7 | https://github.com/Sahellwl/infrastructures-programmables/actions/runs/51168984744 | network (fin 21:03:20 UTC) avant application (debut 21:03:28) |
| README seul | #8 | https://github.com/Sahellwl/infrastructures-programmables/actions/runs/51168999690 | Aucun job de matrice |
| Module application seul | #9 | https://github.com/Sahellwl/infrastructures-programmables/actions/runs/51169011255 | Aucun job de matrice |
| dev/application et staging/network | #10 | https://github.com/Sahellwl/infrastructures-programmables/actions/runs/51169029143 | Un job par composant, en parallele |

Les plans de dev/application ne sont pas produits : le reseau de dev etait detruit, ce que le commentaire de la Pull Request indique.
