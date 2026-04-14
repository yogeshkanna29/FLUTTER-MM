

## 1. Check Which GitHub Repo You’re Connected To

```bash
git remote -v
```

## 2. Change GitHub Repository (Remote)

### Option 1: Change to a NEW repo

```bash
git remote set-url origin https://github.com/NEW_USERNAME/NEW_REPO.git
```

### Option 2: Remove old + add new

```bash
git remote remove origin
git remote add origin https://github.com/NEW_USERNAME/NEW_REPO.git
```

### Then push

```bash
git push -u origin main
```

## 3. Check Logged-in Git User (Important)

```bash
git config user.name
git config user.email
```

### Change GitHub Account (if needed)

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

## Bonus

```bash
git remote add origin https://yogeshkanna@bitbucket.org/manufacturing-product/flutter-yk.git
```

