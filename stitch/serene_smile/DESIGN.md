# Design System Strategy: The Gentle Guardian

## 1. Overview & Creative North Star
The "Gentle Guardian" is the Creative North Star for this design system. In a moment of pediatric dental emergency, the UI must transition from a tool into a digital embrace. We move beyond the "medical template" by utilizing **Organic Asymmetry** and **Soft-Touch Layering**. 

Unlike rigid healthcare apps, this system avoids harsh grids and clinical coldness. Instead, it uses overlapping "pebble" shapes, generous breathing room (negative space), and a sophisticated editorial scale. By treating the screen as a series of soft, tactile layers rather than a flat form, we provide a sense of calm authority that de-escalates stress for both the parent and the child.

## 2. Colors & Surface Philosophy
The palette balances the "Urgent" (Tertiary/Error) with the "Calming" (Primary/Secondary). 

### The "No-Line" Rule
To maintain a premium, friendly feel, **1px solid borders are strictly prohibited** for sectioning. Structural boundaries must be defined exclusively through background shifts:
*   Use `surface-container-low` for secondary sections sitting on a `surface` background.
*   Use `surface-container-lowest` (#ffffff) to make critical information "pop" against a `surface-container` backdrop.

### Surface Hierarchy & Nesting
Depth is achieved through a "Stacked Paper" metaphor. 
*   **Base:** `background` (#f6faf8).
*   **Level 1 (Content Areas):** `surface-container` (#e8efed).
*   **Level 2 (High Priority Cards):** `surface-container-lowest` (#ffffff).
*   **Level 3 (Floating Actions):** Use `surface-bright` with a 12px backdrop-blur for a "frosted glass" effect.

### Signature Textures & Gradients
Main CTAs (like "Find an Emergency Dentist") should not be flat. Apply a subtle linear gradient from `primary` (#006d4e) to `primary_fixed_dim` (#78e9bb) at a 135° angle. This provides a "jewel-like" depth that signals professionalism and high-end care.

## 3. Typography: Editorial Warmth
We utilize a pairing of **Plus Jakarta Sans** (Display/Headline) for its modern, open apertures and **Be Vietnam Pro** (Title/Body) for its exceptional legibility and soft terminal endings.

*   **Display LG/MD (Plus Jakarta Sans):** Used for reassuring "hero" messages (e.g., "We're here to help."). 
*   **Headline SM (Plus Jakarta Sans):** Used for emergency categories. The rounded nature of this typeface reduces the "threat" level of medical terms.
*   **Title MD (Be Vietnam Pro):** Reserved for instructional headers. 
*   **Body LG (Be Vietnam Pro):** The workhorse for step-by-step guidance. The 1rem size ensures readability even if a parent’s hands are shaking.

## 4. Elevation & Depth: Tonal Layering
Traditional shadows are often too "heavy" for a child-focused app. We use **Ambient Softness**.

*   **The Layering Principle:** Instead of a shadow, place a `surface-container-lowest` card on top of a `surface-container-high` background. The slight shift in hex value creates a "soft lift."
*   **Ambient Shadows:** For floating action buttons, use a shadow with a 32px blur, 0px offset, and 6% opacity using the `on_surface` color.
*   **The "Ghost Border" Fallback:** If a boundary is required for accessibility (e.g., input fields), use `outline_variant` (#aab4b2) at **15% opacity**. Never use a 100% opaque border.
*   **Glassmorphism:** Use for navigation bars. Set the background to `surface` at 80% opacity with a `blur(20px)` to allow the soft mint and blue tones to bleed through as the user scrolls.

## 5. Components

### Buttons (The "Safe-Tap" System)
*   **Primary:** Large (height: 4rem / `spacing-12`), rounded (`rounded-full`), using the signature Gradient.
*   **Secondary:** `secondary_container` background with `on_secondary_container` text. No border.
*   **Tertiary/Urgent:** When a situation is dire, use `tertiary_container` (#feb246). This "warm amber" signals caution and urgency without the "stop/danger" panic of pure red.

### Cards & Emergency Selectors
*   **Prohibition:** No divider lines between list items. 
*   **Styling:** Use `spacing-4` (1.4rem) of vertical white space between cards. Cards should use `rounded-lg` (2rem) to feel approachable.
*   **States:** On press, a card should scale down slightly (98%) and shift from `surface-container-low` to `surface-container-highest`.

### Input Fields
*   **Styling:** Pills-shaped (`rounded-full`). 
*   **Background:** `surface-container-high`. 
*   **Focus:** Transition to a `primary` ghost-border (20% opacity) and a subtle glow.

### New Component: The "Reassurance Badge"
A small, floating pill using `secondary_fixed_dim` that sits at the top of emergency screens, containing illustrative icons (e.g., a friendly tooth) and text like "Dentist-Verified Guidance."

## 6. Do’s and Don'ts

### Do:
*   **Use Intentional Asymmetry:** Let illustrations bleed off the edge of `surface-container` cards to create a custom, high-end feel.
*   **Use Large Tap Targets:** All interactive elements must be at least 48dp, but aim for 64dp for emergency actions.
*   **Prioritize Iconography:** Use soft, illustrative icons with rounded strokes. Avoid "sharp" medical symbols (needles, scalpels).

### Don't:
*   **Don't use 1px Dividers:** They create visual "noise" and feel dated. Use tonal shifts.
*   **Don't use Pure Red for non-life-threatening errors:** Use the `tertiary` (Amber) scale to keep the parent calm but focused.
*   **Don't use Square Corners:** Every corner must have at least a `rounded-sm` (0.5rem) radius to maintain the "Friendly" brand pillar.
*   **Don't overcrowd:** If the screen feels full, increase the `spacing` scale usage. White space is a functional tool for clarity during a crisis.