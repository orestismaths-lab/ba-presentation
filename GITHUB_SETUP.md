# Οδηγίες για GitHub Pages Setup

## Βήμα 1: Εγκατάσταση Git

1. **Κατεβάστε το Git:**
   - Πηγαίνετε στο: https://git-scm.com/download/win
   - Κατεβάστε και εγκαταστήστε το Git for Windows
   - Κατά την εγκατάσταση, επιλέξτε τις default επιλογές

2. **Επαναλάβετε το terminal/PowerShell** μετά την εγκατάσταση

3. **Ελέγξτε την εγκατάσταση:**
   ```powershell
   git --version
   ```

## Βήμα 2: Ρύθμιση Git (πρώτη φορά)

```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Βήμα 3: Δημιουργία GitHub Repository

1. **Πηγαίνετε στο:** https://github.com/new
2. **Repository name:** `ba-presentation` (ή ό,τι θέλετε)
3. **Description:** "Business Analysts Chapter Presentation"
4. **Public** (πρέπει να είναι Public για GitHub Pages)
5. **Μην επιλέξετε** "Add a README file", "Add .gitignore", ή "Choose a license"
6. Κάντε click **"Create repository"**

## Βήμα 4: Deployment Commands

Ανοίξτε PowerShell στο φάκελο `BA` και τρέξτε:

```powershell
# Μεταβείτε στο σωστό directory
cd "c:\Users\ofragkog\OneDrive - OTE\Domain Leader\Presentations\Cursor\BA"

# Initialize Git repository
git init

# Προσθέστε όλα τα αρχεία
git add .

# Κάντε commit
git commit -m "Initial commit - BA Presentation"

# Προσθέστε το remote repository (αντικαταστήστε YOUR_USERNAME και REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Set main branch
git branch -M main

# Push στο GitHub
git push -u origin main
```

**Σημείωση:** Θα σας ζητηθεί GitHub username και password/token. Αν χρησιμοποιείτε 2FA, θα χρειαστείτε Personal Access Token.

## Βήμα 5: Ενεργοποίηση GitHub Pages

1. **Πηγαίνετε στο repository** στο GitHub
2. **Settings** → **Pages** (στο αριστερό menu)
3. **Source:** Επιλέξτε "Deploy from a branch"
4. **Branch:** `main`
5. **Folder:** `/ (root)`
6. Κάντε click **"Save"**

## Βήμα 6: Προσπέλαση

Μετά από 1-2 λεπτά, το site θα είναι διαθέσιμο στο:
```
https://YOUR_USERNAME.github.io/REPO_NAME/
```

Για παράδειγμα: `https://ofragkog.github.io/ba-presentation/`

---

## Personal Access Token (αν χρειάζεται)

Αν το Git ζητάει authentication:

1. **GitHub** → **Settings** → **Developer settings** → **Personal access tokens** → **Tokens (classic)**
2. **Generate new token (classic)**
3. **Note:** "Git Operations"
4. **Expiration:** Επιλέξτε duration
5. **Scopes:** Επιλέξτε `repo` (full control)
6. **Generate token**
7. **Αντιγράψτε το token** (θα το δείτε μόνο μια φορά!)
8. Χρησιμοποιήστε το token ως password όταν το Git το ζητήσει

---

## Ενημέρωση (αν αλλάξετε το HTML)

```powershell
git add .
git commit -m "Update presentation"
git push
```

Το GitHub Pages θα ενημερωθεί αυτόματα σε 1-2 λεπτά.

---

## Troubleshooting

### "Repository not found"
- Ελέγξτε ότι το repository name είναι σωστό
- Ελέγξτε ότι το repository είναι Public

### "Authentication failed"
- Χρησιμοποιήστε Personal Access Token αντί για password
- Ελέγξτε ότι το token έχει `repo` scope

### "Page not found" μετά το deployment
- Περιμένετε 2-3 λεπτά (χρειάζεται χρόνος για deploy)
- Ελέγξτε ότι το αρχείο ονομάζεται `index.html`
- Ελέγξτε Settings → Pages ότι είναι enabled

