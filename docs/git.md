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

## 1. Push your renamed branch to remote (new name)

```bash
git push origin 01_user_management_crud_operations
```

## 2. Set upstream tracking to the new branch

```bash
git branch --set-upstream-to=origin/01_user_management_crud_operations
```

## 3. (Optional) Delete old remote branch

```bash
git push origin --delete user_management_crud_operations
```

## Quick one-liner (recommended)

```bash
git push -u origin 01_user_management_crud_operations
```
