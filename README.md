# CODEXIA — Starter MVP

Premier prototype de plateforme de projets informatiques, mobile-friendly.

## Ce que cette version contient
- Interface sombre CODEXIA
- Inscription et connexion par e-mail via Supabase Auth
- Création et liste des projets
- Projets privés/publics (sécurité via Row Level Security)
- Édition simple de fichiers texte
- Enregistrement de fichiers dans la base
- Export JSON du projet
- Recherche et navigation entre Mes projets / Explorer

## 1. Créer Supabase
1. Ouvre https://supabase.com et crée un projet.
2. Va dans SQL Editor, crée une requête et colle le contenu de `supabase.sql`.
3. Clique Run.
4. Va dans Project Settings > API (ou Data API selon l'interface).
5. Copie Project URL et la clé publishable/anon (NE JAMAIS utiliser la service_role dans le navigateur).

## 2. Ajouter les clés au site
Ouvre `public/index.html` et trouve :
`const SUPABASE_URL = "COLLE_ICI_TON_URL_SUPABASE";`
`const SUPABASE_ANON_KEY = "COLLE_ICI_TA_CLE_ANON_SUPABASE";`

Remplace les deux valeurs par ton URL et ta clé publique anon/publishable.

## 3. Tester sur Render
1. Crée un dépôt GitHub et téléverse tous les fichiers de ce dossier en gardant la structure.
2. Dans Render, New > Web Service, connecte ton dépôt.
3. Build Command: `npm install`
4. Start Command: `npm start`
5. Instance type: Free si disponible dans ton compte.
6. Déploie puis ouvre l'adresse fournie par Render.

## Important
- La clé anon/publishable est destinée au navigateur; la sécurité repose sur les règles RLS du SQL.
- N'insère jamais la clé `service_role` dans `public/index.html`.
- Cette version est un MVP. Le partage public, les paramètres de visibilité après création, la suppression, les dossiers, l'export ZIP et les fonctions Git avancées sont à compléter.
- Les projets sont stockés en JSON dans une table, ce qui convient à un prototype. Pour une plateforme importante, il faudra utiliser un stockage de fichiers séparé et ajouter des limites de taille.
