# 3D Apartment Walkthrough

A first-person 3D walkthrough of a two-bedroom apartment, built with **Three.js** from the original 2D floor plan.
Walk through every room with the keyboard and mouse, like a PC game.

- **Rooms:** Living room (with reading nook), Bedroom 1, Bedroom 2, Kitchen, Bathroom 1, Bathroom 2, Balcony 1, Balcony 2
- **Everything is real 3D geometry:** walls, floors, ceilings, doors with frames, glazed windows, furniture, plants and balcony railings. No image walls, panoramas or external model files.
- **Plain HTML + CSS + JavaScript.** There is no build step. Three.js loads from the jsDelivr CDN.

## Project structure

```
apartment-3d/
├── index.html              ← the entire app (HTML, CSS, JavaScript; textures are generated in code)
├── README.md               ← this file
└── start-local-server.bat  ← Windows helper: runs a local web server and opens the app
```

## Controls

| Key / input | Action |
|---|---|
| **W A S D** (or arrow keys) | Walk forward / left / back / right |
| **Mouse** | Look around (up, down, left, right) |
| **Shift** | Walk faster |
| **Space** | Jump |
| **E** | Open / close the door you are facing |
| **1 – 8** | Teleport: 1 Living Room · 2 Bedroom 1 · 3 Bedroom 2 · 4 Kitchen · 5 Bathroom 1 · 6 Bathroom 2 · 7 Balcony 1 · 8 Balcony 2 |
| **N** | Day / night lighting |
| **F** | Fullscreen |
| **R** | Reset position |
| **H** | Show / hide the controls panel |
| **Esc** | Release the mouse and open the pause menu |

The pause menu (Esc) has room shortcuts, graphics quality, mouse sensitivity, day/night, fullscreen and reset.
The on-screen buttons (top right) do the same once the mouse is released.

If a browser refuses to capture the mouse, the walkthrough still starts. Hold the **left mouse button and drag** to look around.

## Run it locally

An internet connection is needed the first time, because Three.js is downloaded from `cdn.jsdelivr.net`.

### Option A: double-click (Windows)
Double-click **`start-local-server.bat`**. It starts a local server with Python (or Node.js if Python isn't installed) and opens **http://localhost:8000** in your browser. Close the black window to stop the server.

### Option B: command line
From inside the `apartment-3d` folder, run either command:

```bash
python -m http.server 8000
# or
npx serve -l 8000 .
```

Then open **http://localhost:8000** in Google Chrome.

### Option C: open the file directly
`index.html` also works when opened straight from disk in Chrome (right-click → Open with → Google Chrome).

## Upload to GitHub

1. Create a new empty repository on GitHub (for example `apartment-3d`).
2. In a terminal inside the `apartment-3d` folder:
   ```bash
   git init
   git add .
   git commit -m "3D apartment walkthrough"
   git branch -M main
   git remote add origin https://github.com/<your-username>/apartment-3d.git
   git push -u origin main
   ```
   Alternatively, open the empty repository on github.com, choose **Add file → Upload files**, drag in `index.html`, `README.md` and `start-local-server.bat`, then commit.

## Deploy on Vercel (no build step)

**From GitHub**
1. Go to <https://vercel.com/new> and import the GitHub repository.
2. Use these settings:
   - **Framework Preset:** `Other`
   - **Root Directory:** the folder that contains `index.html` (`./` if the repository root is `apartment-3d`)
   - **Build Command:** leave empty (or override it with nothing)
   - **Output Directory:** leave empty / `.`
   - **Install Command:** leave empty
3. Click **Deploy**. Vercel serves `index.html` at the root URL.

**From the command line**
```bash
npm i -g vercel
cd apartment-3d
vercel          # preview deployment
vercel --prod   # production deployment
```
When asked about settings, accept the defaults. No build command is needed.

GitHub Pages and Netlify also work the same way, since the app is a single static `index.html`.

## Customising

All dimensions are editable at the top of the `<script type="module">` in `index.html`:

```js
const CONFIG = {
  name: 'My Apartment',
  SCALE: 0.0085,          // metres per floor-plan pixel (apartment ≈ 12.2 m × 9.2 m)
  wallHeight: 2.7,
  doorHeight: 2.1,
  eyeHeight: 1.65,
  walkSpeed: 1.9, runSpeed: 3.4,
  mouseSensitivity: 0.0021,
  kitchenDoorFromLiving: true,
  ...
};
```

- **Rooms, walls, doors and windows** are listed in `ROOMS` and `buildWalls()`. Positions use the pixel coordinates of the original 1440 × 1080 floor-plan image.
- **Furniture** is placed in `furnish()`, room by room.
- **Teleport points** are listed in `SPAWNS`.

## Notes on the floor plan

- The plan shows the kitchen and Bathroom 2 as one room at the bottom right, reached only from Bedroom 2.
  - Here it is split by a wall. Bathroom 2 keeps the door from Bedroom 2, and the kitchen gets a door from the living room.
  - Set `kitchenDoorFromLiving: false` to enter the kitchen through Bathroom 2 instead.
- A few items were moved slightly so doorways and walking routes stay clear:
  - the hall armchair and its footstool
  - the plants near doors
  - the fridge (placed where the plan shows the stove; the hob sits on the main counter)
- The wardrobes in both bedrooms and the shower over the Bathroom 2 tub were added for completeness. They don't block any door or route.

## Performance

- Static geometry is merged into a few dozen draw calls.
- Sun shadows are only re-rendered when something changes.
- A small pool of real lights follows you from room to room.
- Graphics presets:
  - **Low:** no shadows, reduced resolution, for older laptops
  - **Medium:** default
  - **High:** sharper shadows, full resolution
- The FPS counter is in the bottom-right corner.

## Browser support

Made for Google Chrome on Windows. It also works in Edge and other Chromium browsers, and in Firefox. It needs WebGL 2.
