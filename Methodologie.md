## Objectif
- Formaliser un guide de travail pour ecrire le livre avec Cursor et maintenir une structure claire dans `Test livre`.

## Organisation du dossier
- `sources/` pour les chapitres en cours d'ecriture (un fichier `.md` par chapitre).
- `notes/` pour la documentation, recherches et brainstormings.
- `outils/` pour les scripts ou gabarits utilises lors de la production.
- `archives/` pour conserver les versions importantes exportees ou valides.
- `Methodologie.md` (ce fichier) garde la reference du workflow.

## Workflow de redaction
- **Ideation**: capturer les idees brutes dans `notes/idees.md` ou un fichier dedie par chapitre.
- **Planification**: definir la structure globale du livre et les objectifs de chaque chapitre.
- **Redaction**: ecrire dans `sources/chapitre-X.md`, en travaillant section par section.
- **Relecture**: faire passer la relecture orthographique et stylistique, puis annoter les points a retravailler.
- **Validation**: geler le chapitre, le deplacer si besoin dans `archives/` apres export ou publication interne.

## Utilisation de Cursor
- Travailler dans des branches thematiques (ex. `chapitre-intro`) lorsque des changements majeurs sont prevus.
- Utiliser les commentaires inline pour noter les questions ou TODO sur des sections precises.
- Se servir des requetes a l'IA pour reformuler, verifier la coherence et proposer des variantes.
- Suivre les diffs pour visualiser les evolutions et garder la trace des decisions.

## Markdown: apercu ameliore et bonnes pratiques
- Installer l'extension "Markdown Preview Enhanced" (MPE): ouvrir Extensions (Ctrl+Shift+X), chercher le nom, installer.
- Ouvrir l'apercu ameliore: clic droit dans un `.md` → "Open Preview to the Side (Enhanced)" ou via Ctrl+Shift+P → "Markdown Preview Enhanced: Open Preview to the Side".
- Personnaliser le style (look type Notion): Ctrl+Shift+P → "Markdown Preview Enhanced: Customize CSS" puis coller votre CSS (mise a jour en direct sur l'apercu).
- Raccourcis utiles: Ctrl+Shift+V (apercu), Ctrl+K V (apercu a cote), Ctrl+Shift+P (commande rapide), Ctrl+Shift+X (extensions).
- Export propre: Ctrl+Shift+P → "Markdown Preview Enhanced: Export (PDF)" ou "Export (HTML)" pour des rendus soignes.
- Bonnes pratiques Markdown pour le livre:
  - Utiliser des titres hierarchiques clairs (`#`, `##`, `###`) et des sections courtes.
  - Preferer les listes a puces et numerotees pour la lisibilite.
  - Ajouter des tableaux lorsque necessaire (MPE rend bien les tableaux Markdown).
  - Utiliser les notes/callouts pour mettre en avant avertissements et conseils (support MPE).
  - Diagrammes: utiliser Mermaid via MPE pour schemas rapides.
  - Medias: stocker les images dans `sources/assets/` et lier en chemin relatif (ex. `![legende](assets/fig1.png)`).
  - Cohesion editoriale: uniformiser ponctuation, citations et conventions (noms propres, acronymes).

## Gestion des versions
- Exporter regulierement une version globale du livre (PDF ou ePub) pour verifications externes.
- Documenter dans `notes/journal.md` les decisions editoriales et les validations importantes.
- Taguer les jalons majeurs (ex. fin de premiere version d'un chapitre) avec un nom explicite dans `archives/`.

## Suivi des taches
- Maintenir une liste des TODO par chapitre dans chaque fichier ou dans `notes/todolist.md`.
- Prioriser les taches selon l'impact sur la progression du livre.
- Planifier les relectures croisees et les validations finales par section.

## Planning type
- **Debut de semaine**: mise a jour du plan, definition des objectifs de chapitres.
- **Milieu de semaine**: redaction profonde et interactions avec l'IA pour enrichir le contenu.
- **Fin de semaine**: relecture, synthese des acquis, mise a jour d'`archives/` et du journal de bord.

