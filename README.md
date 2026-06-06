# Liquid Quick Panel

A beautiful **Liquid Glass** Quick Control Panel for Windows, built with Flutter.

**No installation required on your PC** — the .exe is built automatically using GitHub Actions.

## How to Get the .exe (No Flutter Needed on Your Computer)

### Step 1: Upload to GitHub

1. Extract the zip you downloaded.
2. Create a **new repository** on GitHub (make it public or private).
3. Upload **all files and folders** (including the hidden `.github` folder) into the new repo.
   - Or use Git to push:
     ```bash
     git init
     git add .
     git commit -m "Initial commit"
     git branch -M main
     git remote add origin https://github.com/YOUR_USERNAME/liquid-quick-panel.git
     git push -u origin main
     ```

### Step 2: Build the .exe with GitHub Actions (Free & Automatic)

After pushing:

1. Go to your repository on GitHub.
2. Click the **Actions** tab.
3. You should see a workflow called **"Build Windows .exe"**.
4. Click **"Run workflow"** (top right) → **Run workflow** to trigger it manually.
5. Wait 4–8 minutes for the build to finish.

### Step 3: Download the .exe

Two easy ways:

**Option A – Artifacts (Fastest)**
- Go to the completed workflow run.
- Scroll down to **"Artifacts"**.
- Download `liquid-quick-panel-windows`.
- Extract the zip → you will find `liquid_quick_panel.exe` inside.

**Option B – GitHub Release (Permanent download link)**
- The workflow also automatically creates a Release.
- Go to your repo → **Releases** tab.
- Download the `liquid_quick_panel.exe` directly.

You can now run the `.exe` on any Windows computer with **zero installations**.

## What’s Inside
- Authentic Liquid Glass UI (iOS 26 style)
- Working toggles and sliders
- Floating draggable window
- Fully functional

## Notes
- The first build may take a bit longer.
- GitHub gives you 2000 free minutes per month for Actions.
- The .exe is completely standalone.

Enjoy the liquid glass effect!
