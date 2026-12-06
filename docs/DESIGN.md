---
name: Urban Collage System
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1c1b1b'
  surface-container: '#201f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353534'
  on-surface: '#e5e2e1'
  on-surface-variant: '#d0c6ab'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#999077'
  outline-variant: '#4d4732'
  surface-tint: '#e9c400'
  primary: '#fff6df'
  on-primary: '#3a3000'
  primary-container: '#ffd700'
  on-primary-container: '#705e00'
  inverse-primary: '#705d00'
  secondary: '#59dad1'
  on-secondary: '#003734'
  secondary-container: '#00a8a0'
  on-secondary-container: '#003532'
  tertiary: '#f8f8de'
  on-tertiary: '#303221'
  tertiary-container: '#dbdbc3'
  on-tertiary-container: '#5f604d'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#ffe16d'
  primary-fixed-dim: '#e9c400'
  on-primary-fixed: '#221b00'
  on-primary-fixed-variant: '#544600'
  secondary-fixed: '#79f6ed'
  secondary-fixed-dim: '#59dad1'
  on-secondary-fixed: '#00201e'
  on-secondary-fixed-variant: '#00504c'
  tertiary-fixed: '#e4e4cc'
  tertiary-fixed-dim: '#c8c8b0'
  on-tertiary-fixed: '#1b1d0e'
  on-tertiary-fixed-variant: '#474836'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353534'
typography:
  display-xl:
    fontFamily: Bricolage Grotesque
    fontSize: 80px
    fontWeight: '800'
    lineHeight: '1.0'
    letterSpacing: -0.04em
  headline-lg:
    fontFamily: Bricolage Grotesque
    fontSize: 48px
    fontWeight: '800'
    lineHeight: '1.1'
  headline-lg-mobile:
    fontFamily: Bricolage Grotesque
    fontSize: 36px
    fontWeight: '800'
    lineHeight: '1.1'
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-sm:
    fontFamily: Space Grotesk
    fontSize: 14px
    fontWeight: '600'
    lineHeight: '1.2'
spacing:
  base: 8px
  gutter: 24px
  margin-mobile: 16px
  margin-desktop: 64px
  collage-overlap: -32px
---

## Brand & Style

This design system blends the precision of dark-mode urban technology with the raw, tactile energy of a physical scrapbook. It targets creative professionals and agencies who want to project both technical competence and unbridled imagination. 

The aesthetic is a high-contrast mix of **Brutalism** and **Tactile Collage**. It utilizes "digital paper cutouts," halftone grain, and hand-drawn flourishes to break the rigidity of the grid. The emotional response is one of energy, authenticity, and "controlled chaos"—where every pixel feels intentionally placed but humanly crafted.

## Colors

The palette is anchored by a deep charcoal base to maintain a "tech" foundation, while the accent colors provide the "scrapbook" vibrance.

*   **Primary (Vibrant Yellow):** Used for critical calls to action, high-impact headings, and "tape" textures.
*   **Secondary (Teal):** Used for illustrative elements, secondary buttons, and halftone overlays.
*   **Tertiary (Cream):** Acts as the "paper" substitute. Used for text readability on dark backgrounds and as the base color for cutout UI elements.
*   **Neutral (Charcoal):** The canvas. It provides the urban, professional depth that keeps the collage from feeling juvenile.

## Typography

Typography is used as a structural and decorative element. 

*   **Headlines:** Utilize **Bricolage Grotesque** for its quirky, variable-width nature that mimics paper-cut letters. Large displays should often be tilted slightly (1-2 degrees) to enhance the "pasted-on" feel.
*   **Body:** **Inter** provides a necessary grounding of legibility and modern tech-aesthetic.
*   **Labels/UI:** **Space Grotesk** adds a subtle technical/monospaced flavor to navigation and small metadata, bridging the gap between the urban and the creative.

## Layout & Spacing

This system uses a **Fluid Grid** with intentional disruptions. While the underlying structure is a 12-column grid, elements frequently break the container through absolute positioning to create a "layered desk" look.

*   **The Overlap:** Key imagery and "paper" components should use negative margins (`collage-overlap`) to sit on top of other content blocks.
*   **Rhythm:** Vertical spacing is generous (80px - 120px between sections) to prevent the collage elements from feeling cluttered.
*   **Mobile Adaption:** On mobile, overlaps are reduced to 8px-12px to maintain hit-area integrity, and font sizes scale down significantly to ensure the display type doesn't break.

## Elevation & Depth

Depth is not achieved through soft shadows, but through **Tonal Stacking** and **Hard Drop Shadows**.

1.  **Level 0 (Base):** Charcoal (#121212) with a subtle grain/noise texture.
2.  **Level 1 (Surface):** Teal or Yellow surfaces with a 1px solid black border.
3.  **Level 2 (Cutouts):** Cream (#F5F5DC) surfaces with "torn edge" SVG masks.
4.  **Shadows:** Use "Hard" shadows: `4px 4px 0px 0px rgba(0,0,0,1)`. This creates a comic-book or sticker-like appearance rather than realistic depth.
5.  **Overlays:** Halftone patterns (dots) should be applied as a multiply layer over images to give them a printed-press feel.

## Shapes

The shape language is primarily **Sharp (0)** or **Irregular**. 

*   Standard containers should have 0px border radius to maintain the urban/brutalist edge.
*   Interactive elements (buttons) use sharp corners but may have a "hand-drawn" SVG border overlay to soften the feel.
*   Images should utilize "torn paper" masks or "sticker" white borders (4px-8px solid Cream) to distinguish them from the background.

## Components

### Buttons
Primary buttons are Vibrant Yellow with a heavy 2px black border and a 4px black hard offset shadow. On hover, the shadow disappears as if the button is being "pressed" into the paper.

### Chips/Tags
Styled like "label maker" strips or masking tape. Use Teal or Yellow with sharp edges and a slight rotation (randomized between -2deg and 2deg).

### Cards
Cards are treated as "Polaroids" or "Flyers." They feature a Cream background, large padding (24px), and use the secondary font for descriptions. Images within cards should have a halftone filter.

### Input Fields
Inputs are simple 2px solid Teal borders on the charcoal background. The focus state turns the border Yellow and adds a "hand-drawn" squiggly underline.

### Lists
Lists are separated by horizontal "scratches" or dashed lines rather than clean solid rules. Bullet points are replaced with hand-drawn stars or "X" marks.

### Special Decorators
*   **Washi Tape:** Semi-transparent Teal/Yellow rectangles placed over the corners of images.
*   **Doodles:** Hand-drawn arrows and underlines in Teal to guide the eye toward CTAs.