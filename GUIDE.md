# Curses Mod (Ten Hearts) – Step-by-Step Guide

**Honest status:** I could not compile or run this mod. I checked the files by script and by reading them, and I used version numbers that I confirmed other working Fabric 1.21.4 projects use. The first build on GitHub might still fail. If it does, see **Part 5** and send me the error text. That is normal and usually a one-line fix.

**What you get:** The mod contains everything from the datapack (all mechanics, boss bar, scoreboards, the same commands) **plus** a real damage cap. Every hit on a cursed player is changed to exactly 1 heart *before* health is taken. That means a huge hit no longer kills you from full health, which the datapack alone could not do.

You do **not** need to know any code and you do **not** need Java on your own computer. GitHub builds the mod file for you on its own computers.

---

## Part 1 – Get ready to play with Fabric (about 5 minutes)

Skip any step you already did.

1. Install Fabric for 1.21.4: go to **fabricmc.net/use/installer**, download the installer, run it, choose **Minecraft version 1.21.4**, click **Install**. This adds a "fabric-loader-1.21.4" profile in the Minecraft Launcher.
2. Download **Fabric API** for 1.21.4 (version **0.117.0 or newer**) from **modrinth.com/mod/fabric-api** (choose game version 1.21.4, loader Fabric).
3. Put the Fabric API `.jar` file into your Minecraft **mods** folder.
   - Open the Minecraft Launcher → Installations → hover the Fabric profile → click the folder icon → open the **mods** folder (create it if missing).
   - Or on Windows press `Win + R`, type `%appdata%\.minecraft\mods`, press Enter.

---

## Part 2 – Put the project on GitHub (about 10 minutes)

1. Go to **github.com** and click **Sign up**. Make a free account and confirm your email.
2. Click the **+** at the top right → **New repository**.
   - Repository name: `curses-mod`
   - Choose **Public** (free and simplest).
   - Do **not** tick "Add a README".
   - Click **Create repository**.
3. On your computer, **unzip** `CursesMod_1.21.4_source.zip`. You get a folder `curses-mod` with `src`, `build.gradle`, `gradle.properties`, `settings.gradle`, `GUIDE.md` and `PASTE_INTO_GITHUB_build.yml`.
4. On the empty repository page, click the link **"uploading an existing file"**.
5. Open the unzipped `curses-mod` folder. Select **everything inside it** (the `src` folder and all the files) and **drag it all** into the GitHub page. Wait until every file finishes uploading.
   - Drag the *contents* of the folder, not the folder itself. After upload, the list on GitHub should show `src` and `build.gradle` at the top level.
6. Scroll down and click the green **Commit changes** button. The build is not set up yet, so nothing runs.

---

## Part 3 – Add the build instructions (about 3 minutes)

I cannot ship the hidden `.github` folder reliably through a web upload, so you create that one file by hand.

1. On your repository page, click **Add file → Create new file**.
2. In the file name box type exactly: `.github/workflows/build.yml`
   - When you type each `/`, GitHub turns the part before it into a folder. This is correct.
3. Open `PASTE_INTO_GITHUB_build.yml` from the unzipped folder in Notepad (or any text editor), select all, copy it.
4. Paste it into the big text box on GitHub.
5. Click **Commit changes…** (green button) → **Commit changes**.

This commit starts the first build automatically.

---

## Part 4 – Download your mod file (about 5 minutes of waiting)

1. Click the **Actions** tab at the top of your repository.
2. You will see a run called **Build mod**. A yellow circle means it is working. Wait about 3–6 minutes (the first time is slowest).
3. When the circle turns into a **green check**, click the run's name.
4. Scroll to the bottom to the **Artifacts** section and click **curses-mod-jar**. A ZIP downloads.
5. Unzip it. Inside is `curses-1.0.x.jar`. That is your mod.
   - If you see two jars, use the one **without** `-sources` in the name.

If you see a **red X** instead, go to **Part 5**.

---

## Part 5 – If the build fails (red X)

1. Click the red run → click the red **Build** step → scroll to the lines marked in red or containing `error:` or `FAILED`.
2. Select the red text around it (about 30 lines is plenty), copy it, and paste it to me. Say it is the Curses mod build.
3. I will send back a fixed file. To apply it: on GitHub open the file → click the pencil icon → paste the new content → **Commit changes**. The build restarts by itself and you repeat Part 4.

---

## Part 6 – Install and test

1. Copy `curses-1.0.x.jar` into the same **mods** folder as Fabric API.
2. Start Minecraft with the **fabric-loader-1.21.4** profile.
   - **Important:** do **not** also install the earlier datapack ZIP. The mod already contains it.
3. Create a **new test world** (Creative mode is fine, cheats ON).
4. Run `/function curses:ten_hearts`. You should see the red "Heart Recovery" bar and 10 hearts.
5. Test the damage cap. Switch to **Survival** (`/gamemode survival`), then:
   - `/damage @s 1` → you should lose exactly **1 heart**.
   - `/damage @s 100` → you should lose exactly **1 heart** and stay alive.
6. Healing: see **How healing works** below.
7. At 3 hearts or less you should become fast and weak. At 8 hearts or more you should get Strength.
8. `/function curses:none` turns everything off again.

If the game crashes at startup, find `.minecraft/logs/latest.log`, copy the part near the word `Exception` or `Mixin`, and paste it to me.

---

## Using it on a server

Put the mod jar **and** Fabric API in the server's `mods` folder. Players do **not** need the mod to join (they only need it for singleplayer). Figura is client-side only and is installed separately by each player.

---

## What changed compared with the datapack

| | Datapack only | This mod |
|---|---|---|
| Each hit = exactly 1 heart | Fixed after the hit (tiny flicker) | Fixed before health drops |
| A 20+ damage hit at full health | Kills you | Takes exactly 1 heart |
| Everything else (healing timer, boss bar, hunger, Heartbeat, scoreboards, commands) | Yes | Same, unchanged |

Scoreboard names for Figura are the same as in the datapack README: `th_active`, `th_health`, `th_maxhealth`, `th_timer`, `th_secs`, `th_progress`, `th_heartbeat`. Remember that scores only reach clients when an objective is shown in a display slot (`/scoreboard objectives setdisplay list th_health`).

## Remaining limitations

- Void damage and `/kill` still kill you on purpose.
- A hit that lands during the short "invulnerable" flash after another hit can count as a second full heart if it was stronger than the first.
- Absorption hearts (golden apples etc.) absorb part of the 1 heart before health is touched.
- All other healing is cancelled (potions, golden apples, natural regeneration). Natural regeneration may flicker slightly. `/gamerule naturalRegeneration false` removes that if you are alone.
- Not compiled or tested by me (see the top of this guide).
- The commands are still `/function curses:ten_hearts` and `/function curses:none`. A friendlier `/curses ...` command is a possible next step once this version builds.

---

## Updating to a newer version (what you do when I send a new ZIP)

1. Unzip the new `CursesMod_1.21.4_source.zip`.
2. On your GitHub repository click **Add file → Upload files**.
3. Drag the **contents** of the unzipped folder in again (the `src` folder and all files). Files with the same name are replaced.
4. Click **Commit changes**. The build starts by itself. Do **not** re-create the `.github` build file; it is already there.
5. When the **Actions** run is green, download the new `curses-mod-jar` and unzip it.
6. In your `mods` folder **delete the old `curses-....jar`** (two copies of the mod crash the game), then add the new one.

## Change log

- **1.0.1:** Healing is now blocked at the source for Ten Hearts players only (natural regeneration with full hunger, potions, golden apples). Only the curse's own 30-second heal works. Other players are not affected.
- **1.0.2:** Healing takes **30 seconds** instead of 60. Speed II + Weakness I now start at **3 hearts or less**. **Strength I** is given at **8 hearts or more**. New scoreboard `th_strength` (1 = Strength active).
- **1.0.3:** **Healing fixed:** it now restores exactly **1 heart** (it was giving 2). **New: Cursed Beam.** Hold a **stick** and right-click: a purple "Cursed Beam" bar fills for 3 seconds, then a beam shoots 30 blocks in the direction you are looking. It deals **14 damage (7 hearts)** to everything it touches and **costs you 1 heart**. It cannot start (or is cancelled) if you have 1 heart or less. A solid block stops the beam. It only works for players with Ten Hearts active.

## Cursed Beam – how to use and test

1. `/function curses:ten_hearts`
2. Hold **nothing** in either hand, look at the air (not a block or mob), and **press and HOLD right-click**.
3. While you hold, a **pink bar fills over your XP bar** for 1.5 seconds and you **cannot move**. **If you let go before it is full, it cancels** (nothing is spent). If you keep holding, a salmon-pink beam fires up to **100 blocks**, deals 14 damage (7 hearts) and costs you **2 hearts**.
4. You need **more than 2 hearts** to start a beam (you hear a "no" sound otherwise).
5. To fire again you have to release and press again. You can't charge a beam and a heal at the same time.
6. Test on a mob: `/summon zombie ~ ~ ~5`, then aim at it.

**Important:** Minecraft sends nothing to the server when you right-click with an empty hand, so the mod now also has a small **client part**. Everyone who uses the beam must have this mod installed on their own game (singleplayer is automatic). On a server, the mod must be on the server **and** on the players who use the beam. Right-clicking a block, a mob or a chest with an empty hand does **not** fire the beam.

- **1.0.4:** Beam is now **pink** and is fired with an **empty hand only** (the stick no longer works). The mod now has a client part for this.
- **1.0.5:** Beam is now **red** (same red as the hearts). You must **hold** right-click for the whole 3 seconds and letting go cancels it. You move slower (Slowness I) while charging.
- **1.0.6:** Charge time is now **1.5 seconds**. The charge bar has **no name**. The beam is a slightly more **salmon** red.
- **1.0.7:** Beam colour changed to **salmon pink**.
- **1.0.8:** Healing now takes **15 seconds**. The healing bar and the beam charge bar are now **salmon pink** (the mod redraws Minecraft's *yellow* boss-bar colour, which vanilla doesn't use, so it applies automatically). The "Heart Recovery" title is salmon pink too.

**About the bar colour:** it is drawn by me and not previewed in the game. If it looks too light, too dark or the edges look odd, tell me what to change. Any other mod or server that uses a *yellow* boss bar will show this pink instead.
- **1.0.9:** **Hunger bar:** actions no longer use up hunger for Ten Hearts players, and the bar is topped up to full twice a second, so it stays full. The **healing bar** now looks exactly like the beam bar (no title, same segments, same salmon pink). A small salmon-pink **particle aura** surrounds Ten Hearts players.

## How healing works (Hollow Knight style)

- Directly above your normal health bar you see **nine small "soul" hearts** (same width as the health bar; they move up a row if you wear armour). Each fills from the bottom up.
- They **never refill by themselves.** The only way to fill them is to **deal damage**: **two hearts of damage you deal fill one soul heart** (so one heart of damage fills half a soul heart). Taking damage does not empty them.
- **Hold Shift (crouch) for 1.5 seconds** to spend one full soul heart and heal **1 heart**. Keep holding to do it again. You must be missing health and have at least one full soul heart.
- You **cannot move** while healing (you can let go of Shift to stop).
- The Cursed Beam does **not** refill the soul hearts.
- If you **can't heal** (no full soul heart, or full health) crouching is just normal crouching. When you can heal, crouching shows enchanting-table style particles and freezes you; there are more particles while the heal charges.

**How to test:** run `/function curses:ten_hearts`, take damage (`/damage @s 4`), crouch for 1.5 seconds. Nothing should happen because the soul hearts start empty. Hit a mob until a soul heart fills, then crouch again. You should get 1 heart back every 1.5 seconds while you hold Shift, until the soul hearts run out.

**Scoreboards (Figura):** `th_timer` is now the soul bar in ticks (0-8100), `th_secs` in seconds (0-405), `th_progress` in percent, and the new `th_ready` is how many hearts the bar can heal right now (0-9).

- **1.1.0:** Healing reworked as above. The beam is **denser**. Everything is a little **redder** (beam, aura, bar colour) but still pink. Damage dealt by projectiles may or may not count (melee counts); I can't test which.
- **1.1.1:** The top bar is now **nine hearts** that fill one by one (45 seconds each). You can no longer charge a **beam and a heal at the same time** (whichever starts first blocks the other). The passive aura and the pink crouch particles are **removed**; the enchanting particles stay. The beam can never refill the bar (anything counted for 3 ticks after a beam is thrown away).

**About the hearts:** they are drawn by me, they use the hidden *blue* boss-bar colour (made invisible so only the hearts show), and I have not seen them in the game. If they look too big, too small, or the colours are off, tell me. Any other mod or server that uses a blue boss bar would show it invisible.
- **1.2.0:** The soul hearts **no longer refill by themselves**. The beam costs **2 hearts**. The soul hearts are now drawn **just above your health bar** (no longer at the top). The beam bar is drawn **over the XP bar** (pink) and only while charging. You **can't move** while healing or charging the beam. The old boss bars are gone.

**About the new HUD (please read):** the hearts and the beam bar are drawn with the *action bar* text line using custom pictures, so I can't see exactly where they land. They should sit just above your armour/health row and exactly over the XP bar, but they can be a few pixels off. If they are, tell me which way and by how many pixels, and I will nudge them. Also: other action-bar messages (for example a music disc "now playing") are replaced by this HUD, the "held item name" text can briefly overlap the hearts, and the XP *level number* stays visible. In Accessibility settings, keep **"Background for Chat Only"** on (it is on by default) or a dark box will appear behind the hearts.
**Freezing:** movement is stopped by temporarily setting your walking speed and jump to zero. Creative-mode flying is not stopped, and knockback can still push you.
- **1.2.1:** Soul hearts now fill at **half** the old rate (2 hearts of damage = 1 soul heart). Soul hearts are the **same width as your health bar** and sit **directly above it** (above the armour row if you wear armour). Crouching is normal crouching unless you can actually heal. The beam is **thinner** (bar and particles live shorter) and goes up to **100 blocks**.
