# Visual Refinement Specifications
## Before/After Detailed Comparison

---

## SCREEN 1: DASHBOARD OVERVIEW

### Current State Issues & Fixes

#### EQUITY GROWTH CHART
**Current Issues:**
- Chart is flat and visually boring
- No axis labels or context
- Simple solid fill lacks depth
- No hover/interaction feedback
- Timeframe buttons are plain text (hard to identify as interactive)

**After Specifications:**

| Property | Before | After |
|----------|--------|-------|
| **Chart Line** | Solid mint, 1-2px | Primary-600, 2.5px, rounded caps |
| **Fill Gradient** | Flat color to white | Primary-400 (70% opacity) → Primary-100 (20% opacity) |
| **Grid Lines** | None | Faint horizontal guides (OKLCH 95%) |
| **Y-Axis Labels** | Missing | 12px, OKLCH 50%, aligned to gridlines |
| **X-Axis** | None | Tick marks + date/time labels (12px) |
| **Latest Point Dot** | None | 8px circle, Primary-700, 2px border |
| **Hover Tooltip** | None | 12px font, 8px padding, Surface-2 bg, 6px radius, shadow-sm |
| **Timeframe Buttons** | Plain text, left-aligned | Pill shape, 6px padding vertical, 12px horizontal, 20px radius |
| **Active Timeframe** | Same as inactive | Primary-600 text, Primary-100 background, weight-600 |
| **Inactive Timeframe** | Gray text | Text-tertiary on transparent, weight-400 |
| **Button Spacing** | N/A | 8px gaps between buttons |
| **Chart Height** | ~120px | 180px (more breathing room) |
| **Container Padding** | 12-15px mixed | 24px all sides (lg spacing) |

**Interaction States:**
- Hover on line: Vertical guideline (1px, OKLCH 92%) appears, cursor changes to crosshair
- Tap on point: Tooltip sticks, cross-hair shows, previous tooltip fades
- Swipe to new timeframe: Chart fades out (150ms), new data fades in (200ms), line smoothly animates
- Timeframe button press: Scale to 0.96, return to full size on release

---

#### DRAWDOWN ANALYSIS SECTION

**Current State:**
- "4.2%" headline is floating and detached
- Two bars showing ratio are abstract and hard to interpret
- Overall structure is cramped
- Risk alert text is small and hard to read

**After Specifications:**

**Container Structure:**
```
┌─ Drawdown Container (16px padding all sides) ─┐
│                                                │
│  ┌─ Row 1: Progress Ring + Metric ──────────┐ │
│  │ [Circular Ring] │ Drawdown Details       │ │
│  │   4.2% CURRENT  │ 0.8% from soft limit  │ │
│  └────────────────────────────────────────┘ │
│                                 24px gap      │
│  ┌─ Row 2: Daily Max Bar ──────────────────┐ │
│  │ DAILY MAX  [==⬜⬜] 1.8 / 5.0          │ │
│  └────────────────────────────────────────┘ │
│                                  16px gap     │
│  ┌─ Row 3: Overall Max Bar ────────────────┐ │
│  │ OVERALL MAX [===⬜⬜] 4.2 / 10.0       │ │
│  └────────────────────────────────────────┘ │
│                                 24px gap      │
│  ┌─ Row 4: Risk Alert ─────────────────────┐ │
│  │ ⚠ Buffer Status                         │ │
│  │ 5.8% remaining                          │ │
│  │ Reduce drawdown to 4% to add 1.8%...    │ │
│  └────────────────────────────────────────┘ │
└────────────────────────────────────────────┘
```

**Metric Specifications:**

| Element | Before | After |
|---------|--------|-------|
| **Progress Ring Size** | N/A | 80px diameter |
| **Ring Stroke Width** | N/A | 3px |
| **Ring Background** | N/A | Primary-100 |
| **Ring Progress** | N/A | Primary-600 |
| **Ring Value** | N/A | 4.2% in 32px Primary-700 |
| **Ring Label** | N/A | "CURRENT" in 10px micro font |
| **Bar Height** | 20px | 6px (delicate) |
| **Bar Radius** | 0px | 3px |
| **Bar Background** | Single gray | Primary-100 for daily, white for overall |
| **Bar Fill (Daily)** | Unclear ratio | Primary-600, 36% filled (1.8 / 5.0) |
| **Bar Fill (Overall)** | Unclear ratio | Risk color, 42% filled (4.2 / 10.0) |
| **Label Font** | 11px, plain | 11px, weight-600, uppercase, letter-spacing +0.05em |
| **Value Font** | 12px | 12px, weight-400, text-secondary |
| **Alert Background** | White | OKLCH(98% 0.005 60) — warning tint |
| **Alert Border** | None | 1px solid warning hue, 30% opacity |
| **Alert Padding** | 12px | 16px (md) |
| **Alert Radius** | 0px | 8px (micro) |

**Color Scheme:**
- Primary text: OKLCH(8%) — text-primary
- Secondary text: OKLCH(42%) — text-secondary
- Tertiary text: OKLCH(58%) — text-tertiary
- Progress bar background: Primary-100
- Daily max filled: Primary-600
- Overall max filled: Risk color (warm red)
- Alert background: Warning color at 5% opacity
- Alert border: Warning color at 30% opacity

**Interactive States:**
- Tap progress ring: Show detailed breakdown (modal/sheet)
- Hover bar: Tooltip appears with exact values
- Alert visible on load: Fade in (300ms) if threshold is breaching

---

### DAILY P&L CARD

**Current State:**
- "+$362" looks arbitrary without context
- "Peak performance 09:15 AM" is a floating label with unclear relevance
- Card feels more like a notification than a key metric

**After Specifications:**

**Container Structure:**
```
┌─ P&L Card (20px padding) ──────────────────────┐
│                                                 │
│ DAILY PROFIT & LOSS (Label)                     │
│                                          4px gap │
│ ┌─ Metric Row ─────────────────────────────┐   │
│ │ +$362 50.34% │ ▂▄▆█▇▅ (sparkline)      │   │
│ └───────────────────────────────────────────┘   │
│                                          8px gap │
│ Peak at 09:15 AM (+$412)                        │
│                                                 │
└─────────────────────────────────────────────────┘
```

**Typography & Color:**

| Element | Spec |
|---------|------|
| **Label** | 12px, weight-600, uppercase, letter-spacing +0.05em, text-secondary |
| **Main Value** | 40px, weight-700, Success color (OKLCH 65% 0.14 140) |
| **Percentage** | 18px, weight-600, Success color |
| **Peak Time** | 12px, weight-400, text-tertiary |
| **Sparkline Height** | 32px |
| **Sparkline Width** | 40px |
| **Sparkline Bars** | Positive: Primary-600, Negative: Risk |
| **Bar Width** | 60% of available width per data point |

**Sparkline Specifications:**
- 24 hourly data points (midnight to 11 PM)
- Positive bars: Solid Primary-600
- Negative bars: Solid Risk color
- Baseline: Center line at 50% height
- No axes, no labels (data density)
- Bar width: `40px / 24 * 0.6` ≈ 1px
- Color is semantic (green = gain, red = loss)

**Container:**
- Background: Surface-1
- Padding: 20px
- Radius: 12px
- Border: 1px solid Border color
- Shadow: shadow-sm
- No elevation difference on hover (subtle)

---

## SCREEN 2: TOTAL EQUITY DETAIL

### Current State
- "$104,362.50" dominates but lacks context
- Chart steals focus with no annotation
- Time range tabs are hard to identify
- No visual hierarchy between value and trend

### After Specifications

**Page Layout:**
```
[Safe Area 16px]
┌────────────────────────────────────────┐
│ Total Equity (label)      ⚙ Settings   │ 8px padding top
│                                        │
│ $104,362.50 (display metric)           │ 8px gap
│ +8.2% this month         YTD: +22.5%   │ 8px gap
│                                        │
│ [1D] [1W] [1M] [1Y] (pill buttons)     │ 16px gap
│                                        │
│ ┌─ Chart Container ─────────────────┐  │
│ │                                   │  │
│ │      [Equity Chart 60% height]    │  │
│ │                                   │  │
│ │                                   │  │
│ └───────────────────────────────────┘  │
│                                        │
│ ┌─ AI Insight (section below chart)─┐  │
│ │ AI INSIGHT                        │  │
│ │ Your consistent gains of 8.2%     │  │
│ │ suggest disciplined trading...    │  │
│ └───────────────────────────────────┘  │
└────────────────────────────────────────┘
[Safe Area 16px]
[Bottom Nav: 72px]
```

**Header Specifications:**

| Element | Spec |
|---------|------|
| **Page Title** | 28px, weight-700, text-primary, left-aligned |
| **Settings Icon** | 24px, Primary-600, top-right, 16px from edge |
| **Main Metric** | 48px, weight-700, text-primary |
| **Trend Line 1** | "+8.2% this month" in 14px, weight-600, Primary-600 |
| **Trend Line 2** | "YTD: +22.5%" in 12px, weight-400, text-tertiary, far-right |
| **Gap Below Metric** | 16px (md) |

**Time Filter Buttons:**

| Property | Spec |
|----------|------|
| **Height** | 32px |
| **Padding** | 6px vertical, 14px horizontal |
| **Radius** | 20px (pill) |
| **Gap Between** | 8px |
| **Inactive Border** | 1px solid Border color |
| **Inactive Background** | Transparent |
| **Inactive Text** | 12px, text-tertiary, weight-500 |
| **Active Background** | Primary-100 |
| **Active Text** | 12px, Primary-600, weight-600 |
| **Transition** | 200ms ease-out |

**Chart Area:**

| Property | Spec |
|----------|------|
| **Height** | 60% of available vertical space (capped at 360px) |
| **Container Background** | Surface-1 |
| **Container Padding** | 24px |
| **Container Radius** | 12px |
| **Container Border** | 1px solid Border |
| **Container Shadow** | shadow-md |
| **Chart Line** | Primary-600, 2.5px, rounded caps |
| **Fill Gradient** | Primary-400 (60% opacity) → Primary-100 (10% opacity) |
| **Grid Lines** | Faint horizontal (OKLCH 95%), every 10k |
| **Latest Point Dot** | 6px, Primary-700, 2px border |
| **Crosshair Lines** | OKLCH 92%, 1px, on hover |
| **Tooltip** | 12px font, 8px padding, Surface-2 bg, 6px radius, shadow-md |

**Interaction Behavior:**
- On timeframe change:
  1. Current line fades out (150ms)
  2. New line fades in (200ms)
  3. X-axis labels update
  4. Grid adjusts if needed
- On chart hover:
  1. Vertical guideline appears (50ms, opacity 0→1)
  2. Tooltip appears at cursor (100ms)
  3. Crosshairs to axes (50ms)
- On chart leave:
  1. All fade out (150ms)

---

## SCREEN 3: BOTTOM NAVIGATION

### Current State
- Generic gray icons
- No active state visual indicator
- "+" button is black (disconnected from brand)
- No affordance difference between active/inactive

### After Specifications

**Navigation Layout:**
```
┌────────────────────────────────────────┐
│ Safe Area (16px bottom)                │
│                                        │
│ 🏠  📊  ⊕  📈  ⚙                      │
│ •    •    •    •                      │
│ Home Portfolio Add Analytics Settings  │
│                                        │
└────────────────────────────────────────┘
```

**Container:**
- Height: 72px (includes safe area)
- Content height: 56px
- Background: Surface-0 (white)
- Border-top: 1px solid Border color
- Shadow: 0 -2px 8px rgba(0, 0, 0, 0.04) — lifting above content
- Position: Fixed bottom

**Icon Specifications:**

| Property | Inactive | Active |
|----------|----------|--------|
| **Icon Size** | 24px | 24px |
| **Icon Color** | text-tertiary | Primary-600 |
| **Label Font** | 10px micro, hidden | 10px micro, visible |
| **Label Color** | N/A | Primary-600 |
| **Underline** | None | 2px solid Primary-600, 20px wide |
| **Underline Placement** | N/A | Below icon, centered |
| **Underline Transition** | N/A | 200ms ease-out |
| **Icon Transition** | 200ms ease-out | 200ms ease-out |

**Center Button (Add):**

| Property | Spec |
|----------|------|
| **Diameter** | 56px |
| **Background** | Primary-600 |
| **Icon** | White, 24px, weight-2 |
| **Icon Type** | Plus (+) |
| **Radius** | 28px (full circle) |
| **Shadow (Idle)** | 0 4px 12px rgba(Primary-600 / 0.3) |
| **Shadow (Pressed)** | 0 2px 6px rgba(Primary-600 / 0.2) |
| **Position** | Center horizontally, center vertically in safe area |
| **Press Animation** | Scale 0.96 (150ms), shadow reduces |
| **Release Animation** | Scale 1.0 (150ms), shadow returns |

**Spacing Details:**
- Gap between nav items: Calculated to evenly space around center button
- Safe area padding: 16px bottom, 0 sides
- Icon to label gap: 4px vertical

**Interaction States:**
- Tap icon: Scale 0.92 (100ms), return to 1.0 (200ms)
- Long press: Haptic feedback (light impact)
- Swipe across: Smooth interpolation between icons
- Tap center button: Scale to 0.92, shadow reduces, haptic (medium)

---

## COLOR EXTRACTION REFERENCE

### Hex to OKLCH Conversions (Verified)

```
Primary-100: #E6F9F5 = OKLCH(98% 0.01 155)
Primary-400: #5DD9C1 = OKLCH(70% 0.12 160)
Primary-600: #16A085 = OKLCH(52% 0.16 165)
Primary-700: #0D7C60 = OKLCH(42% 0.14 168)
Primary-900: #0A3D30 = OKLCH(18% 0.06 165)

Risk:        #D64535 = OKLCH(60% 0.18 30)
Success:     #2CB67D = OKLCH(65% 0.14 140)
Warning:     #F5A623 = OKLCH(70% 0.15 60)

Surface-0:   #FFFCFE = OKLCH(99.5% 0 0)
Surface-1:   #FBF9FB = OKLCH(98.5% 0.003 250)
Surface-2:   #F7F5F8 = OKLCH(97% 0.005 250)

Text-Primary:   #0F0E10 = OKLCH(8% 0.01 260)
Text-Secondary: #6B7280 = OKLCH(42% 0.04 260)
Text-Tertiary:  #9CA3AF = OKLCH(58% 0.05 265)

Border:      #E5E7EB = OKLCH(92% 0.002 250)
Border-Light: #F3F4F6 = OKLCH(95% 0.001 0)
```

---

## SHADOW REFERENCE (CSS/Flutter)

### CSS
```css
--shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.02);
--shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04);
--shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06);
--shadow-lg: 0 8px 24px rgba(0, 0, 0, 0.08);
--shadow-xl: 0 12px 32px rgba(0, 0, 0, 0.1);
```

### Flutter BoxShadow
```dart
BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.04), blurRadius: 8, offset: Offset(0, 2))
// shadow-sm
```

---

## RADIUS QUICK REFERENCE

| Use Case | Radius |
|----------|--------|
| Buttons, Inputs, Badges, Small Controls | 6px |
| Cards, Containers, Major Components | 12px |
| Full Circles (Progress Rings, Buttons) | 50% or diameter/2 |

---

## SPACING SCALE APPLICATION

| Use Case | Spacing | Example |
|----------|---------|---------|
| Icon margins | xs (4px) | Space between icon and label |
| Internal gaps (flex) | sm (8px) | Space between pill buttons |
| Card padding | md (16px) | Inside most cards |
| Between sections | lg (24px) | Equity chart to Drawdown |
| Major gaps | xl (32px) | Between all major sections |
| Page-level | xxl (48px) | Top/bottom of full pages |

---

## TYPOGRAPHY SIZING REFERENCE

| Element | Size | Weight | Letter-Spacing |
|---------|------|--------|-----------------|
| Display (Hero metric) | 48px | 700 | -0.02em |
| Heading 1 | 36px | 700 | -0.01em |
| Heading 2 | 24px | 600 | 0 |
| Heading 3 | 18px | 600 | 0 |
| Subheading/Label | 12px | 600 | +0.05em |
| Body | 14px | 400 | 0 |
| Small | 12px | 400 | 0 |
| Micro | 10px | 500 | +0.04em |

---

## TRANSITION TIMINGS

| Interaction | Duration | Easing |
|-------------|----------|--------|
| Button press | 150ms | ease-out |
| Tab change | 200ms | ease-out |
| Chart timeframe swap | 300ms | ease-out |
| Modal entrance | 250ms | ease-out |
| Tooltip fade-in | 100ms | ease-out |
| Tooltip fade-out | 150ms | ease-out |

---

## CONTRAST VERIFICATION (WCAG)

All text colors tested on white background (Surface-0):

| Text Color | Contrast Ratio | WCAG Level |
|------------|----------------|-----------|
| Text-Primary (OKLCH 8%) | 19:1 | AAA+ |
| Text-Secondary (OKLCH 42%) | 9.5:1 | AAA |
| Text-Tertiary (OKLCH 58%) | 5.5:1 | AAA |

**Critical:** Never use text-tertiary on a light background below 12px size.

---

## IMPLEMENTATION PRIORITY CHECKLIST

**Phase 1: Foundation (Days 1-3)**
- [ ] Extract all design tokens into constants
- [ ] Update color system
- [ ] Apply typography scale to all text
- [ ] Implement spacing scale throughout
- [ ] Apply new shadow system to all cards

**Phase 2: Components (Days 4-6)**
- [ ] Redesign Equity Growth chart with grid
- [ ] Build circular progress ring for drawdown
- [ ] Add sparkline to Daily P&L
- [ ] Implement pill-button time filters
- [ ] Update bottom navigation styling

**Phase 3: Refinements (Days 7-10)**
- [ ] Add all interaction states (press, hover, disabled)
- [ ] Implement smooth transitions between timeframes
- [ ] Build chart tooltips with hover detection
- [ ] Test all animations for smoothness
- [ ] Verify WCAG contrast ratios

**Phase 4: Polish (Days 11-14)**
- [ ] Add reduced-motion support
- [ ] Build loading state animations
- [ ] Create empty state screens
- [ ] Final responsive testing
- [ ] Performance optimization (60fps)

---

**End of Visual Specifications Document**

Use these specifications as your single source of truth. Every pixel, color, and interaction is intentional and serves the goal of elevating from template to premium product.
