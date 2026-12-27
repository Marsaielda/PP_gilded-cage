# Gilded Cage: design note

Agreed 2026-12-27. Short on purpose; we add to it as decisions are made.

## What this project is

A showcase of two versions of the same game:

1. **The original**: the group's school version, unchanged.
2. **The remake**: a new version made by Marsaielda, based on the original.

## The original

- A school group project for the Interaction Design and Technology master at Chalmers.
- Credit: "a school group project" plus the game's own in-game credits. More info may be added later.
- Public: fine. Another group member already has the game on their itch.io page, and the work was meant
  for the members' portfolios.
- Marsaielda's part: the textures for everything except the player character, and the story.
- Source: `C:\Users\Marsaielda\Documents\GitHub\Gilded_Cage` (repo `Phozel/Gilded_Cage`). That folder is
  only read, never changed.
- Brought in as a **plain copy** in `original/`, without the school repo's git history. A link to the
  school repo and its history can be added later.
- Left out of the copy: the Godot cache (`.godot/`, regenerated), and four design source files the game
  doesn't use: `test new background 2.psd` (66 MB), `Images for the Expo Poster.ai` and `.pdf` (5 MB each),
  `Gilded_Cage_Poster.pdf` (99 MB, just under GitHub's 100 MB limit). *(To confirm.)*
- Made with **Godot 4.5**, Compatibility renderer, 640×360 pixel art. Opening it in a newer Godot (4.7.2)
  may update some files slightly. That is OK in this copy, but we don't commit such changes unless needed
  (for example for the web export).

## Structure

One repo, `Marsaielda/PP_gilded-cage`:

```
original/      the school version (Godot project)
remake/        the new version (Godot project)
docs/          this note
README.md      what it is, credits
```

## The remake

- Starts as a **copy of the original** (only the project name and README differ), so there is always a
  game that runs. It changes step by step from there. Git stores identical files once, so the copy costs
  almost nothing in repo size.
- Godot 4.7.2, GDScript, Compatibility renderer (works in the browser).
- The player character gets a new look. The textures Marsaielda made can be reused.
- What to keep, change and add: **to discuss after the first commit.**

## Browser play (later)

Both versions should be playable in the browser (Godot web export), so they can be framed on the portfolio
like Heaven's Library. Not linked from the portfolio until the project is further along.

Things to keep in mind for then:

- The original's music is uncompressed WAV (about 60 MB). A web build will be large and slow to load. For the
  remake, convert the music to Ogg. For the original, we accept it or decide then.
- The original runs borderless full screen (`window/size/mode=3`); in a web page frame that needs a check.

## First round (done when)

- This note agreed.
- The original copied into `original/` and credited.
- The remake's Godot project set up as a copy of the original. Nothing changed beyond that.
