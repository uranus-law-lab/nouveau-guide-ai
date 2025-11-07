## Raccourcis clavier utiles (Windows) — Cursor / VS Code

> Astuce: tous les raccourcis se changent dans Fichier → Préférences → Raccourcis clavier. Chercher une commande (ex. "Cursor: Chat") puis cliquer sur l’icône crayon pour définir votre touche.

### Chat Cursor (panneau et inline)
- Ouvrir le Chat Cursor: via la barre latérale (icône Chat) ou via la Palette (Ctrl+Shift+P → taper "Cursor: Chat").
- Inline Chat sur une sélection: Ctrl+Shift+P → "Cursor: Inline Chat" (assignez une touche dédiée, ex. Ctrl+Alt+I).
- Lancer une action sur le code sélectionné (expliquer, améliorer, corriger): utilisez les commandes Cursor dans la Palette (Ctrl+Shift+P), assignez des touches pour gagner du temps.
- Envoyer la sélection au chat: sélectionner du texte → lancer "Cursor: Chat – Ask about Selection" (attribuez une touche, ex. Ctrl+Alt+Q), sinon passez par la Palette.

### Navigation / Productivité
- Palette de commandes: Ctrl+Shift+P
- Ouvrir fichier rapide: Ctrl+P
- Rechercher dans le fichier: Ctrl+F
- Rechercher/remplacer dans le fichier: Ctrl+H
- Rechercher global (workspace): Ctrl+Shift+F
- Basculer la barre latérale: Ctrl+B
- Terminal intégré: Ctrl+`
- Git (source control): Ctrl+Shift+G
- Explorateur d’extensions: Ctrl+Shift+X
- Basculer panneaux (problèmes/terminal/output): Ctrl+J

### Édition
- Multicurseur: Alt+Click
- Sélection suivante (occurrence): Ctrl+D
- Sélectionner toutes les occurrences: Ctrl+Shift+L
- Aller à la définition: F12
- Peek definition: Alt+F12
- Ouvrir/fermer pliage: Ctrl+K Ctrl+L / Ctrl+K Ctrl+0

### Fenêtres / Volets
- Ouvrir l’aperçu Markdown: Ctrl+Shift+V
- Aperçu Markdown à côté: Ctrl+K V
- Fractionner l’éditeur: Ctrl+\
- Naviguer entre les éditeurs: Ctrl+Tab
- Aller au précédent/suivant: Alt+← / Alt+→

### Markdown & Preview (pour le livre)
- Ouvrir "Markdown Preview Enhanced" (si installé): Ctrl+Shift+P → "Markdown Preview Enhanced: Open Preview to the Side".
- Personnaliser le style (Notion-like): Ctrl+Shift+P → "Markdown Preview Enhanced: Customize CSS".
- Export MPE: Ctrl+Shift+P → "Markdown Preview Enhanced: Export (PDF/HTML)".

### Créer vos propres raccourcis pour le Chat Cursor
1) Ouvrir Fichier → Préférences → Raccourcis clavier.
2) Chercher "Cursor:" pour lister toutes les commandes du Chat (ex. "Cursor: Chat", "Cursor: Inline Chat").
3) Cliquer sur l’icône crayon → appuyer la combinaison voulue (ex. Ctrl+Alt+C pour ouvrir le Chat, Ctrl+Alt+I pour l’Inline Chat) → Entrée.
4) Synchroniser/exporter vos keybindings: Fichier → Préférences → Paramètres → taper "keybindings" → ouvrir `keybindings.json` pour sauvegarder/partager.

### Conseils d’usage avec le Chat
- Préparer une sélection courte et ciblée avant de demander (meilleures réponses, moins de bruit).
- Préciser le contexte (fichier/section/objectif) dans la requête.
- Préférer des verbes d’action: "résume", "réécris de façon plus concise", "ajoute un exemple".
- Itérer: reformuler et affiner selon le rendu.

---

Si tu veux, je peux ajouter des keybindings par défaut recommandés (par exemple Ctrl+Alt+C pour ouvrir le Chat et Ctrl+Alt+I pour l’Inline Chat) directement dans un `keybindings.json` à la racine à importer.


