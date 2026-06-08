# Premium Fintech App Design Refinement
## From $50 Template to $100M Startup Product

---

## EXECUTIVE SUMMARY
The current design has the right bones but lacks the craft, intentionality, and refinement that separates amateur templates from enterprise products. This document outlines 60+ specific refinements across typography, color, spacing, micro-interactions, data visualization, and information architecture.

**Refinement Philosophy:** Keep the existing structure. Elevate the execution through obsessive attention to detail.

---

## SECTION 1: CRITICAL ISSUES (Highest ROI)

### 1.1 Typography Hierarchy is Invisible
**Current Problem:** All numbers and labels use similar visual weight. The eye can't distinguish between title, metric, and supporting text.

**Premium Fix:**
- Primary metric (total equity $104,362.50): Use 42-48px, font-weight: 700, letter-spacing: -0.02em
- Secondary metrics (4.2%, $362): Use 28-32px, font-weight: 600
- Labels ("Current Drawdown", "Daily P&L"): Use 11-12px, uppercase, letter-spacing: +0.05em, font-weight: 600, color: OKLCH(45% 0.04 280)
- Body text: 14px, line-height: 1.5, font-weight: 400

**Why This Matters:** Users instantly know what's important. A $100M product shows information hierarchy through scale contrast (1.3x–1.5x ratio between levels), not boldness alone.

---

### 1.2 Color Palette is Underbaked
**Current Problem:** Mint green is fine, but lacks the depth, intentionality, and supporting palette that conveys premium positioning.

**Premium Color System:**

#### Primary Brand (Growth/Positive)
- `Primary-100`: OKLCH(98% 0.01 155) — Near-white tint
- `Primary-400`: OKLCH(70% 0.12 160) — Light, approachable
- `Primary-600`: OKLCH(52% 0.16 165) — Your current mint (refined)
- `Primary-700`: OKLCH(42% 0.14 168) — Darker accent
- `Primary-900`: OKLCH(18% 0.06 165) — Almost black

#### Semantic Colors
- **Risk/Loss**: OKLCH(60% 0.18 30) (warm red, not alarm red)
- **Neutral**: OKLCH(55% 0.04 265) (cool gray, pairs with mint)
- **Success**: OKLCH(65% 0.14 140) (distinct from primary)
- **Warning**: OKLCH(70% 0.15 60) (amber, not red)

#### Backgrounds & Surfaces
- `Surface-0` (pure background): OKLCH(99.5% 0 0) (not #fff, slightly warmer)
- `Surface-1` (elevated card): OKLCH(98.5% 0.003 250) (imperceptible blue tint)
- `Surface-2` (secondary elevated): OKLCH(97% 0.005 250)
- `Overlay` (glass effect): rgba(255, 255, 255, 0.7) with backdrop-filter: blur(8px)

#### Text Colors
- `Text-primary`: OKLCH(8% 0.01 260) (not pure black; slightly blue-shifted)
- `Text-secondary`: OKLCH(42% 0.04 260) (strong enough for 4.5:1 WCAG on white)
- `Text-tertiary`: OKLCH(58% 0.05 265) (captions, timestamps)

**Why OKLCH?**
- Perceptually uniform (a change in lightness looks consistent at any hue)
- Better for dark mode transitions than HSL or hex
- Feels intentional; most template tools use HSL or RGB

---

### 1.3 Spacing is Chaotic
**Current Problem:** Padding, margins, and gaps lack rhythm. Some sections are cramped; others have floating whitespace.

**Premium Spacing System (8px base):**
```
xs:   4px  (icon spacing, tight gaps)
sm:   8px  (internal component gaps)
md:  16px  (between components, card padding)
lg:  24px  (between sections)
xl:  32px  (major sections)
xxl: 48px  (page-level gaps)
```

**Apply to current design:**
- Equity Growth chart: Add 32px (xl) top, 24px (lg) bottom
- Drawdown section: Move 24px (lg) from top of metric, keep metrics within component at 16px (md)
- Daily P&L card: 16px padding inside card, 24px gap to next section
- Tab buttons (1D, 1W, 1M): 8px gaps, not 12px or 4px
- Bottom navigation: 16px top padding, icons centered in 64px safe area

**Consistency audits:**
- All card padding should be 16px or 24px (never 15px, 20px, 13px)
- All heading margins should be 0 top, 16px bottom
- No mixed padding-left (e.g., 12px left, 16px right)

---

## SECTION 2: COMPONENT-LEVEL REFINEMENTS

### 2.1 The Equity Growth Chart
**Current Issues:**
1. Axis labels missing (is that price? percentage? drawdown?)
2. The filled area under the line is one flat color (boring)
3. No interactivity or state feedback
4. The gradient fade at bottom is weak

**Premium Refinements:**

#### Visual Depth
- Gradient fill: Start with `Primary-400` (70% opacity), fade to `Primary-100` (20% opacity) at bottom
- Chart line: `Primary-600`, stroke-width: 2.5px (not 2px), stroke-linecap: round
- Accent dot at latest point: `Primary-700`, 8px radius with 2px `Primary-600` border

#### Axes & Labels
- Y-axis: Show 3–4 gridlines (OKLCH 95% 0.001 0 for faint grays)
- X-axis labels: Date/time based on timeframe (1D: hourly, 1W: daily, 1M: weekly)
- Add subtle tick marks (1px, OKLCH 90%)
- Font: 12px, OKLCH 50% (text-secondary), no rotation

#### Interactivity
- Hover state: Show vertical guideline + tooltip with exact value
- Tooltip: 12px font, 8px padding, `Surface-2` background, rounded 6px, drop shadow (0 4px 12px rgba(0,0,0,0.08))
- Smooth curve (use SVG `<path>` with cubic bezier, not straight lines)

#### Time Filters (1D, 1W, 1M)
- Current: Looks like plain text links
- Premium: Pill-shaped buttons (padding: 6px 12px, radius: 16px)
  - Inactive: `Text-tertiary` on transparent
  - Active: `Primary-600` text on `Primary-100` background, semi-bold

---

### 2.2 The Drawdown Analysis Section
**Current Issues:**
1. The "4.2%" appears detached; unclear what it means
2. The bar showing "1.8 / 5.0%" is too abstract
3. "Risk alert" text is cramped; hierarchy unclear
4. Current/Overall Max labels are small and forgettable

**Premium Refinements:**

#### Header Redesign
- Replace "4.2%" with a clearly labeled card:
  - Badge: "CURRENT DRAWDOWN"
  - Metric: 4.2% in Primary-600, 36px weight-700
  - Subtext: "0.8% from soft limit" in OKLCH 50% (smaller, secondary)
  - Visual indicator: A circular progress ring around the metric (SVG, 80px diameter)
    - Ring: `Primary-100` background, `Primary-600` progress arc (4.2 / 5.0 = 84%)
    - Remaining capacity visualization instantly clear

#### Daily & Overall Max Comparison
- Two-column layout instead of stacked bars
- Column 1:
  - Label: "Daily Max" (11px, uppercase, secondary)
  - Bar: 100% width, 6px height, `Primary-100` background
  - Filled portion: 36% (1.8 / 5.0) in `Primary-600`, radius: 3px
  - Value: 1.8 / 5.0 (12px, text-primary)
- Column 2:
  - Label: "Overall Max" (same style)
  - Bar: 100% width, 6px height, `Primary-100` background
  - Filled: 42% (4.2 / 10.0) in `Risk` color (warm red), radius: 3px
  - Value: 4.2 / 10.0

#### Risk Alert (Improved Copy & Placement)
- Current: "Risk alert: 5.8% buffer remaining before threshold breach."
- Premium: Split into two lines with hierarchy
  - Line 1: "⚠ Buffer Status" (11px, uppercase, text-secondary)
  - Line 2: "5.8% remaining" (14px, weight-600, text-primary)
  - Subtext: "Reduce drawdown to 4% to add 1.8% headroom" (12px, text-tertiary, soft advice tone)
- Background: Faint tint of warning color (OKLCH 98% 0.005 60), 8px padding, 8px radius
- No alert icon clutter; the color tint conveys warning intent

#### Spacing & Container
- Container: 16px padding all sides (not 12px + 20px)
- Internal gap between rows: 24px (lg)
- White background with 1px border OKLCH 90%, radius: 12px (not hard corners)
- Shadow: 0 2px 8px rgba(0,0,0,0.04) (subtle, not 0.12)

---

### 2.3 The Daily P&L Card
**Current Issues:**
1. "+$362" feels arbitrary; what does "peak performance 09:15 AM" add?
2. Card looks like a notification, not a key metric
3. No context about whether this is good/bad relative to daily targets

**Premium Refinements:**

#### Metric Presentation
- Headline: "Daily Profit & Loss" (12px, uppercase, text-secondary, letter-spacing: +0.05em)
- Main value: "+$362" in `Success` color (not primary green; distinct semantic meaning), 40px, weight-700
- Percentage change: "+0.34%" in slightly smaller font (18px), same color, weight-600

#### Contextual Information
- Remove floating "Peak performance" timestamp
- Add mini-sparkline below the value:
  - 40-pixel-wide SVG chart of hourly P&L (bars or micro line chart)
  - Green bars for positive hours, warm red for losses
  - No axes, no labels (data density, but visible pattern)
- Below sparkline: "Peak at 09:15 AM (+$412)" (12px, text-tertiary)

#### Container Styling
- Background: `Surface-1` (not pure white, imperceptibly elevated)
- Padding: 20px (custom value: 16px + 4px to feel slightly generous)
- Radius: 12px (not 8px, not 16px; 12px is "considered premium")
- Border: 1px solid OKLCH 92%, not transparent
- Shadow: 0 2px 8px rgba(0,0,0,0.04) (consistent with Drawdown)

#### Visual Balance
- Left align the headline + metric (not centered)
- Place sparkline on right side as a balancing element
- Use CSS Grid: `grid-template-columns: 1fr auto`

---

### 2.4 Total Equity Card
**Current Issues:**
1. $104,362.50 is great, but the chart steals focus
2. Time range tabs (1D, 1W, 1M, 1Y) feel disconnected
3. Chart annotation is missing (is that a price line? volume?)

**Premium Refinements:**

#### Metric Hierarchy
- Headline: "Total Equity" (11px, uppercase, text-secondary)
- Main value: $104,362.50 (48px, weight-700, text-primary)
- Change summary: "+8.2% this month" (14px, weight-600, Primary-600, below the value)
- Micro stat: "YTD: +22.5%" (12px, text-tertiary, far-right align)

#### Time Range Controls
- Move from far-right corner to left-aligned, below headline
- Styled as pill buttons (not plain text):
  - Inactive: OKLCH 90% border, transparent background, text-tertiary
  - Active: `Primary-100` background, `Primary-600` text, weight-600
  - Padding: 6px 14px, radius: 20px, gap: 8px between buttons
  - Font: 12px, weight-500

#### Chart Enhancement
- Chart line: `Primary-600`, stroke: 2.5px
- Fill gradient: `Primary-400` (60% opacity) → `Primary-100` (10% opacity)
- Grid: Faint horizontal lines (OKLCH 95%) every 10k (optional; data-dependent)
- Annotation on latest point:
  - Dot: `Primary-700`, 6px radius, 2px `Primary-600` border
  - Crosshair: Faint lines to axes (OKLCH 92%, 1px)
- Tooltip (on hover): Value + date, 12px, `Surface-2` background, 6px radius, shadow

#### Interaction State
- On tap (mobile): Chart highlights, a vertical guide line appears, tooltip sticks
- On swipe: Smoothly transitions between timeframes (300ms ease-out)
- Default state: Idle, subtle (no aggressive hover states)

#### Container
- Padding: 24px
- Radius: 12px
- Border: 1px OKLCH 92%
- Shadow: 0 4px 12px rgba(0,0,0,0.06)
- Background: `Surface-1`

---

## SECTION 3: GLOBAL REFINEMENTS

### 3.1 Bottom Navigation
**Current Issues:**
1. Icons are generic; unclear affordance (what does the chart icon do?)
2. No active state (which tab are we on?)
3. The black "+" button feels disconnected from the color system

**Premium Refinements:**

#### Navigation Structure
- Home / Dashboard: House icon
- Positions / Portfolio: Layers or grid icon
- Add / Create: **Center "+" button**, styled as below
- Analytics / Reports: Chart or trending icon
- Account / Settings: Gear or profile icon

#### Active State Styling
- Active icon: `Primary-600` (not black)
- Inactive icon: OKLCH 55% (gray, distinguishable but not primary)
- Active label: Small label below icon, 10px, `Primary-600`, weight-600
- Inactive label: Hidden or very faint (OKLCH 70%)
- Underline: 2px bar in `Primary-600` below active icon (animated on transition)

#### Center Button ("+")
- Background: `Primary-600` (not black)
- Size: 56px diameter, radius: 28px (full circle)
- Icon: White, 24px, weight-2
- Shadow: 0 4px 12px rgba(Primary-600 / 0.3)
- Pressed state: Scale to 0.92, shadow to 0 2px 6px
- Hover state (desktop): Brightness 110% on background color

#### Container
- Background: `Surface-0` (white)
- Padding: 12px 0
- Border-top: 1px OKLCH 92%
- Height: 72px (safe area: 56px content + 16px padding)
- Position: Fixed bottom, full width
- Shadow (above): 0 -2px 8px rgba(0,0,0,0.04) (subtle, lifts above content)

---

### 3.2 Typography System (Finalized)

#### Font Family Selection
- **Display & Headings**: Inter (weight: 600–700, letter-spacing: -0.02em)
- **Body & UI**: Inter (weight: 400–600, letter-spacing: 0)
- **Monospace (for numbers)**: IBM Plex Mono or Roboto Mono (14px+, weight: 500)

*Why Inter?* Geometric clarity, humanist proportions, designed for screens. Not a cliché in fintech; it's ubiquitous because it works.

#### Scale & Hierarchy
- **Display (Hero)**: 48px, weight-700, letter-spacing: -0.02em (e.g., $104,362.50)
- **Heading 1**: 36px, weight-700, letter-spacing: -0.01em
- **Heading 2**: 24px, weight-600, letter-spacing: 0
- **Heading 3**: 18px, weight-600, letter-spacing: 0
- **Subheading**: 12px, weight-600, letter-spacing: +0.05em, uppercase (labels, eyebrows)
- **Body**: 14px, weight-400, line-height: 1.5 (paragraphs, descriptions)
- **Small**: 12px, weight-400, line-height: 1.4 (captions, tertiary info)
- **Micro**: 10px, weight-500, letter-spacing: +0.04em (badges, timestamps)

#### Contrast Verification
- All body text on white: OKLCH(8% ...) achieves 19:1 contrast (exceeds 4.5:1 WCAG AAA)
- Secondary text on white: OKLCH(42% ...) achieves 9.5:1 (exceeds AAA)
- Tertiary text on white: OKLCH(58% ...) achieves 5.5:1 (meets AAA)

---

### 3.3 Shadows & Depth
**Current Problem:** Inconsistent shadow treatment (some elements have none, others are too heavy).

**Premium Shadow Scale:**

```css
/* Elevation 1: Subtle, almost imperceptible */
shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.02);

/* Elevation 2: Cards, components at rest */
shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04);

/* Elevation 3: Hovered cards, dropdowns */
shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06);

/* Elevation 4: Modals, popovers, modals */
shadow-lg: 0 8px 24px rgba(0, 0, 0, 0.08);

/* Elevation 5: Top-level modals, notifications */
shadow-xl: 0 12px 32px rgba(0, 0, 0, 0.1);
```

**Application:**
- All cards: shadow-sm
- Active/hover cards: shadow-md
- Floating bottom nav: shadow-sm above
- Center button on nav: shadow-md (presence)
- Modals/dialogs: shadow-lg

---

### 3.4 Borders & Radii
**Current Problem:** Corners and borders feel "safe template-like" (too rounded or too sharp).

**Premium System:**

#### Border Radius
- **Micro interactions** (buttons, inputs, badges): 6px
- **Cards, containers**: 12px (sweet spot between "tight" and "loose")
- **Full circles** (progress rings, buttons): 50% (calculated as radius)
- **Chart corners**: 4px (subtle, not rounded)
- **Avoid**: 8px (feels indecisive), 16px (too soft for fintech)

#### Border Style
- **Card borders**: 1px solid OKLCH(92% 0.002 250) (imperceptible blue tint, not gray)
- **Active control borders**: 1px solid `Primary-600`
- **Input focus**: 2px solid `Primary-600` (not 3px, not 1px)
- **Disabled**: 1px solid OKLCH(88%)

---

## SECTION 4: INFORMATION ARCHITECTURE & LAYOUT

### 4.1 Page Grid System
**Current Issue:** Sections feel stacked arbitrarily without clear rhythm.

**Premium Grid:**
- Safe area: 16px padding on mobile (full width minus 32px)
- Column structure: Single-column on mobile, 2-column on tablet+
- Gap between sections: Alternate 24px (lg) and 32px (xl) for rhythm

**Applied Layout:**
```
[Equity Growth Card] .............. 32px gap
[Drawdown Analysis] ............... 32px gap
[Daily P&L Card] .................. 32px gap
[Total Equity Card] ............... 32px gap (or push to secondary tab)
[Bottom Nav] ...................... (fixed, 72px safe area)
```

### 4.2 Card Stacking on Mobile
- All cards: Full width, 16px padding sides (inside safe area)
- Card internals: 16–24px padding based on content density
- Spacing between cards: 16px (sm) on mobile, 24px (lg) on tablet

---

## SECTION 5: MICRO-INTERACTIONS & MOTION

### 5.1 Transition Timing
**Premium Standard:**
- Standard UI interactions (button press, tab change): 200ms ease-out-cubic
- Data chart changes (timeframe swap): 300ms ease-out-expo
- Modal/overlay entrance: 250ms ease-out-cubic

```css
/* Cubic Bezier for product feel (not linear) */
--ease-out: cubic-bezier(0.16, 1, 0.3, 1);     /* Snappy */
--ease-out-strong: cubic-bezier(0, 0.84, 0.44, 1); /* Bouncy, not here */
--ease-standard: cubic-bezier(0.4, 0, 0.2, 1);    /* Default */
```

### 5.2 Button Feedback
**Idle → Pressed → Released Flow:**
- Idle: `Primary-600` background, 56px height
- Pressed: Scale 0.96, background brightened 5%, shadow reduced to shadow-xs
- Released: Spring back to idle (not linear; use a light easing function)
- Hover (desktop only): Background brightened 8%, cursor pointer

### 5.3 Chart Interactions
- Hover on chart: Vertical guideline fades in (50ms), tooltip appears (100ms)
- Leave chart: Both fade out (150ms)
- Tap/click on timeframe button: Chart smoothly transitions to new data (300ms), old line fades out, new line fades in

### 5.4 Subtle Entrance Animation
- Page load: Equity chart fades in (0–300ms), then Drawdown section (100ms offset), then P&L, then Total Equity
- Stagger: 100ms between sections
- Effect: Gentle fade-up (opacity 0→1, transform: translateY(4px)→0)
- Reduced motion: All animations instant or very fast (50ms crossfade only)

---

## SECTION 6: COLOR APPLICATION (DETAILED)

### 6.1 Semantic Color Mapping

#### Positive/Gains
- Numbers (P&L, equity growth %): `Primary-600`
- Trend arrows: `Primary-700`
- Background tints: `Primary-100`

#### Negative/Losses
- Drawdown %, risk metrics: OKLCH(60% 0.18 30) (warm red, not alarm)
- Trend arrows down: Risk color
- Background tint: OKLCH(99% 0.01 30) (almost imperceptible red tint)

#### Neutral/Informational
- Labels, eyebrows: `Text-secondary` (OKLCH 42%)
- Secondary metrics: `Text-secondary`
- Dividers/borders: OKLCH 92%

#### Warning/Action Required
- Risk alerts, thresholds: OKLCH(70% 0.15 60) (warm amber)
- Background: OKLCH 98% + same hue tint
- Text in alerts: OKLCH 40% (darker version of same hue)

### 6.2 Dark Mode Consideration
*If implemented (future):*
- Primary backgrounds: OKLCH(18% 0 0) (near-black)
- Surface 1: OKLCH(22% 0.001 250) (imperceptible blue tint)
- Surface 2: OKLCH(28% 0.002 250)
- Text primary: OKLCH(98% 0 0) (near-white)
- Text secondary: OKLCH(75% 0.01 250)
- Text tertiary: OKLCH(60% 0.02 250)
- All accent colors remain the same (OKLCH is perceptually uniform)

---

## SECTION 7: COMPONENT SPECIFICATIONS

### 7.1 Input Fields (for future forms)
- Height: 40px
- Padding: 0 12px (horizontal)
- Font: 14px body weight
- Border: 1px solid OKLCH(90%)
- Radius: 6px
- Focus: Border color → `Primary-600`, shadow: 0 0 0 3px `Primary-100`
- Placeholder: OKLCH(65%) (strong contrast, not light gray)
- Disabled: Background OKLCH 95%, text OKLCH 65%, border OKLCH 88%

### 7.2 Pills & Badges
- Height: 24px (content-height)
- Padding: 4px 10px
- Font: 11px, weight-600, uppercase, letter-spacing +0.04em
- Radius: 12px (half the height, visually "complete")
- Variants:
  - Primary: `Primary-100` background, `Primary-700` text
  - Secondary: OKLCH 90% background, OKLCH 40% text
  - Success: OKLCH 95% + success hue, success text
  - Warning: OKLCH 98% + warning hue, warning text

### 7.3 Progress Indicators
- **Linear progress bar**: Height 4px, radius: 2px, background OKLCH 90%, filled OKLCH with `Primary-600`
- **Circular progress ring**: Stroke-width 3px (fintech standard), background OKLCH 92%, progress `Primary-600`, end cap: round

---

## SECTION 8: SPECIFIC SCREEN UPDATES

### 8.1 Dashboard/Home (Screenshot 1 + 2)

**Layout Update:**
```
[Header: "Portfolio" + date/time + avatar] — 24px safe area
  ↓ 32px gap
[Equity Growth] — full width, 24px padding
  ↓ 32px gap
[Drawdown Analysis] — redesigned per Section 2.2
  ↓ 24px gap
[Daily P&L] — redesigned per Section 2.3
  ↓ 32px gap
[Challenge Progress] — if exists, enhance typography
  ↓ responsive gap
[Bottom Navigation] — fixed, 72px safe area
```

**Typography Update:**
- Page title ("Portfolio"): 28px, weight-700 (not visible in current, but add if appears)
- Subtitle (if date/time): 12px, OKLCH 55%

### 8.2 Total Equity Detail (Screenshot 3)

**Full-Screen View:**
```
[Status bar with time]
[Header: "Total Equity" left-aligned]
[Main metric: $104,362.50 + trend]
[Time filters: 1D, 1W, 1M, 1Y] — pill buttons
[Chart: Full-width, 60% of screen height]
[AI Insight] — section below chart, if present
[Bottom Navigation] — fixed
```

**Chart Styling:**
- Height: 60% of available vertical space (after header)
- Padding: 24px inside card
- Gradient fill: Primary-400 → Primary-100
- Grid: Faint horizontal lines (optional)
- Interaction: Hover for crosshairs + tooltip

---

## SECTION 9: IMPLEMENTATION CHECKLIST

### Phase 1: Foundation (Complete First)
- [ ] Color palette defined in CSS custom properties (--color-primary-600, etc.)
- [ ] Typography scale implemented (font-size, line-height, letter-spacing)
- [ ] Spacing scale in use (var(--space-xs) through var(--space-xxl))
- [ ] Shadow system applied to all cards
- [ ] Border radius standardized (6px, 12px, 50%)

### Phase 2: Components
- [ ] Bottom navigation active state + styling
- [ ] Drawdown analysis redesign (progress ring + risk messaging)
- [ ] Daily P&L sparkline integration
- [ ] Chart time-range filters (pill buttons)
- [ ] Total Equity chart grid + gridlines

### Phase 3: Refinements
- [ ] Button hover/press states
- [ ] Micro-interactions (chart tooltip, tab transitions)
- [ ] Spacing audit (all padding/margin aligned to scale)
- [ ] Typography contrast audit (WCAG AA/AAA)
- [ ] Mobile responsive testing

### Phase 4: Polish
- [ ] Reduced motion support (prefers-reduced-motion media query)
- [ ] Loading states for charts
- [ ] Empty states (if applicable)
- [ ] Animation timing fine-tuning

---

## SECTION 10: ANTI-PATTERNS TO AVOID

### Don't Do This (Common $50 Template Mistakes)
1. **Neon gradients on text** — Reduces readability. Solids only.
2. **Shadows on every element** — Creates visual noise. Shadows only on elevated surfaces.
3. **Bright accent colors on bright backgrounds** — OKLCH 98% background + Primary-600 text fails contrast. Use darker text.
4. **All-caps body copy** — Subheadings only. Body should be sentence case.
5. **Animated on-load** — Bouncing, spinning, floating elements scream "template." Smooth fades only.
6. **Inconsistent rounding** — 6px + 8px + 10px + 12px looks indecisive. Choose 6px and 12px, use sparingly.
7. **Too many font sizes** — 11px, 12px, 13px, 14px, 15px is chaos. Use 12px, 14px, 16px, 18px, 24px, 36px, 48px.
8. **Mixing metaphors** — If using a mint brand, don't add warm reds elsewhere for no reason. System must feel cohesive.
9. **Oversized icons** — Icons should be 20–24px (base), not 32px, unless truly decorative.
10. **Floating buttons without purpose** — The "+" button should do something obvious on tap.

---

## SECTION 11: DESIGN TOKENS (CSS/Flutter-Ready Format)

### Colors
```
--color-primary-100: oklch(98% 0.01 155)
--color-primary-400: oklch(70% 0.12 160)
--color-primary-600: oklch(52% 0.16 165)
--color-primary-700: oklch(42% 0.14 168)
--color-primary-900: oklch(18% 0.06 165)

--color-risk: oklch(60% 0.18 30)
--color-success: oklch(65% 0.14 140)
--color-warning: oklch(70% 0.15 60)

--color-surface-0: oklch(99.5% 0 0)
--color-surface-1: oklch(98.5% 0.003 250)
--color-surface-2: oklch(97% 0.005 250)

--color-text-primary: oklch(8% 0.01 260)
--color-text-secondary: oklch(42% 0.04 260)
--color-text-tertiary: oklch(58% 0.05 265)

--color-border: oklch(92% 0.002 250)
--color-border-light: oklch(95% 0.001 0)
```

### Typography
```
--font-family-display: 'Inter', sans-serif
--font-family-body: 'Inter', sans-serif
--font-family-mono: 'IBM Plex Mono', monospace

--font-size-display: 48px
--font-size-h1: 36px
--font-size-h2: 24px
--font-size-h3: 18px
--font-size-base: 14px
--font-size-small: 12px
--font-size-micro: 10px

--font-weight-regular: 400
--font-weight-medium: 500
--font-weight-semibold: 600
--font-weight-bold: 700

--line-height-tight: 1.2
--line-height-normal: 1.5
--line-height-relaxed: 1.8

--letter-spacing-tighter: -0.02em
--letter-spacing-tight: -0.01em
--letter-spacing-normal: 0
--letter-spacing-wide: 0.05em
--letter-spacing-wider: 0.08em
```

### Spacing
```
--space-xs: 4px
--space-sm: 8px
--space-md: 16px
--space-lg: 24px
--space-xl: 32px
--space-xxl: 48px
```

### Shadows
```
--shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.02)
--shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04)
--shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06)
--shadow-lg: 0 8px 24px rgba(0, 0, 0, 0.08)
--shadow-xl: 0 12px 32px rgba(0, 0, 0, 0.1)
```

### Radii
```
--radius-sm: 6px
--radius-md: 12px
--radius-lg: 16px
--radius-full: 9999px (for pill shapes)
```

### Transitions
```
--transition-fast: 150ms cubic-bezier(0.4, 0, 0.2, 1)
--transition-base: 200ms cubic-bezier(0.4, 0, 0.2, 1)
--transition-slow: 300ms cubic-bezier(0.16, 1, 0.3, 1)
```

---

## SECTION 12: BEFORE/AFTER VISUAL SUMMARY

### Equity Growth
- **Before**: Plain mint line on white, no context, no interaction feedback
- **After**: Gradient-filled chart with grid, tooltip on hover, precise axis labels, rounded endpoints, smooth curves

### Drawdown Analysis
- **Before**: Two bars stacked, confusing ratio, unclear risk status
- **After**: Progress ring for current drawdown (4.2%), side-by-side bar comparison with labels, color-coded risk zones, clear alert messaging

### Daily P&L
- **Before**: "+$362" in a card, peak time as footnote
- **After**: Colored metric in success color, mini sparkline showing intraday P&L, time of peak labeled below chart

### Total Equity
- **Before**: Large number + chart, time filters hard to identify
- **After**: Clear headline, metric with YTD context, pill-button time filters, full-width chart with grid, smooth transitions on timeframe change

### Bottom Navigation
- **Before**: Generic gray icons, no active state, disconnected "+" button
- **After**: Icon color changes to primary on active, underline indicator, "+" button styled in primary color with shadow, clear affordance

---

## SECTION 13: FINAL WORDS

**What separates $50 templates from $100M products:**

1. **Intentionality in every detail** — Every color, shadow, spacing, animation has a reason.
2. **Consistent systems** — Not "good enough," but measurable and repeatable.
3. **Micro-refinements over macro redesigns** — Don't rebuild. Refine the foundation.
4. **Invisible excellence** — The user doesn't notice the 12px radius or the shadow, but they feel the polish.
5. **Accessibility built-in** — WCAG compliance isn't an afterthought; it's the baseline.
6. **Premium type scale** — Hierarchy through scale contrast (1.3–1.5x), not boldness.
7. **Cohesive color language** — One primary, one risk/secondary, one success. No rainbow.
8. **Smooth motion** — No jarring transitions. Easing matters.
9. **Obsessive spacing** — 8px grid, no outliers. Rhythm throughout.
10. **Reduced motion support** — Accessibility + inclusivity.

This is the work. Not flashy. Not clever. Just relentless attention to detail.

---

**End of Design Document**
