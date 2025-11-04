# 🚀 Quick Start - GitHub Pages Deployment

## ⚡ Γρήγορη Εγκατάσταση (5 λεπτά)

### Βήμα 1: Εγκατάσταση Git (ΜΟΝΟ ΜΙΑ ΦΟΡΑ)

1. **Κατεβάστε:** https://git-scm.com/download/win
2. **Εγκαταστήστε** (κάντε Next σε όλα - default options είναι OK)
3. **ΚΡΙΣΙΜΟ:** Κλείστε και ανοίξτε ξανά το PowerShell/VS Code

### Βήμα 2: GitHub Repository Setup

1. **Πηγαίνετε στο:** https://github.com/new
2. **Repository name:** `ba-presentation`
3. **Description:** `Business Analysts Chapter Presentation`
4. **Public** ✓ (πρέπει να είναι Public!)
5. **ΜΗΝ επιλέξετε:** README, .gitignore, ή license
6. Κάντε click **"Create repository"**

### Βήμα 3: Auto-Deploy

Ανοίξτε PowerShell στο φάκελο `BA` και τρέξτε:

```powershell
cd "c:\Users\ofragkog\OneDrive - OTE\Domain Leader\Presentations\Cursor\BA"
.\deploy.ps1
```

Το script θα:
- ✅ Ελέγξει το Git
- ✅ Προετοιμάσει το repository
- ✅ Θα σας ρωτήσει για GitHub username
- ✅ Θα σας οδηγήσει step-by-step

### Βήμα 4: Enable GitHub Pages

Μετά το push:

1. **Πηγαίνετε στο:** https://github.com/YOUR_USERNAME/ba-presentation/settings/pages
2. **Source:** Deploy from a branch
3. **Branch:** `main`
4. **Folder:** `/ (root)`
5. **Save**

### Βήμα 5: Done! 🎉

Το site θα είναι διαθέσιμο σε 1-2 λεπτά στο:
```
https://YOUR_USERNAME.github.io/ba-presentation/
```

---

## 🔄 Ενημέρωση (όταν αλλάξετε το HTML)

```powershell
cd "c:\Users\ofragkog\OneDrive - OTE\Domain Leader\Presentations\Cursor\BA"
git add .
git commit -m "Update presentation"
git push
```

---

## ❓ Troubleshooting

### "Git is not recognized"
→ Το Git δεν είναι εγκατεστημένο ή δεν έχετε restart το terminal

### "Authentication failed"
→ Χρειάζεστε Personal Access Token:
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token → Select `repo` scope
3. Χρησιμοποιήστε το token ως password

### "Repository not found"
→ Βεβαιωθείτε ότι:
- Το repository είναι Public
- Το όνομα είναι σωστό
- Το έχετε δημιουργήσει στο GitHub πρώτα

---

**Need help?** Check `GITHUB_SETUP.md` for detailed instructions.

