---
name: image-generation
description: Model-agnostic skill for generating and iteratively editing high-quality images, UI/product mockups, social media assets, and photorealistic scenes. Use whenever the user asks to write image prompts, generate visuals, or edit existing images without visual drift.
---

# Image Generation & Iterative Editing

A model-agnostic workflow for crafting production-ready image prompts and executing clean, drift-free iterative edits across modern image generation models.

---

## 1. Route the Task: Generate vs. Edit

Before writing a prompt, classify the request into one of two modes:

* **Generate Mode (From Scratch or Style Reference):**
  * Creating a net-new scene, concept, mockup, or illustration.
  * If reference images are provided, explicitly state *what* to borrow (e.g., "Match the warm studio lighting and color palette of the reference, but generate a completely new composition").
* **Edit Mode (Inpainting, Compositing, Background Swap, or Refinement):**
  * Modifying an existing image while keeping the core subject, layout, or identity intact.
  * Always use the **Preserve-List Pattern** (Section 3) so the model does not hallucinate changes to untouched regions.

---

## 2. The 5-Part Natural-Language Prompting Framework

Write in clear, descriptive prose—never comma-separated keyword soup. Structure prompts around five core elements:

1. **Subject & Action:** Who or what is the focal point, what are they doing, and what specific materials/textures define them?
2. **Environment & Context:** Where is the subject placed? Include foreground, midground, and background details.
3. **Composition & Camera:** Framing (wide shot, close-up, flat-lay, isometric), camera angle (eye-level, low-angle, bird's-eye), lens feel (e.g., 35mm documentary, 85mm shallow depth of field).
4. **Lighting & Atmosphere:** Light source, direction, quality (soft diffused daylight, golden hour rim light, crisp studio softbox), and mood.
5. **Style & Medium:** Photographic realism, editorial illustration, 3D clay render, minimalist vector, architectural visualization, etc.

---

## 3. Iterative Editing: The Preserve-List Pattern

When refining an existing image, prevent visual drift by explicitly separating **what changes** from **what stays locked**:

```text
Change ONLY:
- [Specific element to add, remove, or modify]
- [Exact color, material, or lighting adjustment]

Preserve strictly unchanged:
- Subject's face, pose, expression, and clothing
- Camera angle, framing, and focal length
- Existing shadows, reflections, and ambient lighting on untouched areas
- Any existing text or logos not targeted by the edit
```

**Rule of thumb:** Make 1–2 focused edits per turn rather than bundling 6 unrelated changes into a single pass.

---

## 4. Verbatim Text Rendering Rules

When an image must contain readable text (posters, UI mockups, packaging, social cards):

* **Quote exact text** in double quotes: `The headline reads "SUMMER LAUNCH"`.
* **Specify typography & hierarchy:** State weight, case, style (e.g., "bold geometric sans-serif, all caps, centered at the top third"), and contrast against the background.
* **Keep copy short:** Limit rendered text to short headlines, labels, or 1–2 line callouts. Avoid dense paragraphs.
* **Spell out tricky words:** For brand names or unusual spellings, reinforce exact spelling (e.g., `"Kinetix" (spelled K-I-N-E-T-I-X)`).
* **Do not chase proprietary font names** (e.g., "Helvetica Neue Light"); describe the visual traits instead ("clean neo-grotesque sans-serif with thin strokes").

---

## 5. Use-Case Aspect Ratio Presets

Match the aspect ratio to the final deliverable before generating:

| Use Case | Aspect Ratio | Notes |
| :--- | :--- | :--- |
| Website Hero Banner / Slide Deck | `16:9` or `21:9` | Leave clean negative space on one side for UI overlays. |
| Open Graph (OG) / Social Share Card | `1.91:1` (or `16:9`) | Keep key subject and text inside the center safe zone. |
| Instagram Feed Post / LinkedIn Visual | `4:5` or `1:1` | `4:5` maximizes vertical screen real estate on mobile. |
| Mobile Hero / Stories / Reels / Shorts | `9:16` | Keep top 15% and bottom 20% clear of critical text for app UI chrome. |
| Editorial / Blog Feature / Product Card | `4:3` or `3:2` | Balanced classic photographic framing. |
| Print Poster / Flyer | `2:3` or `3:4` | Specify high-resolution output and clean margins. |

---

## 6. Anti-Pattern Guardrails

* **No keyword soup:** Avoid strings like `8k, ultra realistic, trending on artstation, masterpiece, best quality`. Describe actual lighting, lens, and texture instead.
* **No negative-prompt traps:** Instead of saying `"no blur, no clutter, no extra fingers"`, state the positive condition (`"crisp focus across the foreground, minimalist uncluttered desk, anatomically natural hands"`).
* **No over-stuffed scenes:** Cap a single frame at 1 primary subject and 2–3 supporting elements. Too many competing details cause compositional collapse.
* **Respect parameter discipline:** Explicitly confirm aspect ratio, resolution/quality tier, and whether a reference image is a style guide or a strict edit target.

---

## 7. Fast Debugging Checklist

If a generated image misses the mark, diagnose and fix using this table:

| Symptom | Likely Cause | Fix |
| :--- | :--- | :--- |
| **Visual drift during edits** | Missing invariants | Re-run with an explicit `Change ONLY / Preserve strictly unchanged` block. |
| **Garbled or misspelled text** | Too much copy or vague placement | Shorten text, wrap in quotes, specify high-contrast placement, and spell out unusual words. |
| **Generic / "AI-looking" sheen** | Over-reliance on buzzwords | Replace style buzzwords with real lighting physics (e.g., "overcast window light, natural skin texture, subtle film grain"). |
| **Awkward cropping** | Missing framing/aspect ratio | Specify exact aspect ratio, camera distance (`medium wide shot`), and explicit margin/negative space. |
| **Muddled composition** | Too many competing subjects | Strip the prompt back to 1 focal subject and 1 clear light source, then layer details in a second pass. |
