---
name: uxd-accessibility-keyboard-focus
description: >-
  Use when: Specifying interactive components (modals, dropdowns, tabs, comboboxes, data tables) before frontend implementation. Specifies complete keyboard operability, visible focus management, skip links, roving tabindex, and WAI-ARIA Authoring Practices for accessible, WCAG 2.2 AA-compliant interactive UI. Produces: Landmark and heading hierarchy map for core page templates. | Kích hoạt khi cần: Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA - Đặc tả đầy đủ khả năng thao tác bằng bàn phím, quản lý vòng focus hiển thị rõ, liên kết bỏ qua (skip links), roving tabindex và chuẩn WAI-ARIA đạt mức WCAG 2.2 AA..
---

# Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns (Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-accessibility-keyboard-focus`
> **VI Summary:** Đặc tả đầy đủ khả năng thao tác bằng bàn phím, quản lý vòng focus hiển thị rõ, liên kết bỏ qua (skip links), roving tabindex và chuẩn WAI-ARIA đạt mức WCAG 2.2 AA.

## 1. When to Use / Khi nào kích hoạt
- Specifying interactive components (modals, dropdowns, tabs, comboboxes, data tables) before frontend implementation.
- Auditing and fixing keyboard traps, missing focus rings, or broken screen-reader announcements.
- Ensuring full keyboard-only and assistive-technology parity across web applications.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Use native semantic HTML (<button>, <a>, <input>, <dialog>) first; apply ARIA only when native elements cannot express the widget.
- Never suppress :focus-visible outlines without providing a high-contrast (>= 3:1) custom focus ring.
- Manage focus intentionally on every state change: trap focus inside open modals, and return focus to the trigger element on close.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Component / Page Scope** | List of interactive widgets, navigation landmarks, and dynamic overlays. |
| **Compliance Standard** | WCAG 2.2 AA / Section 508 / EN 301 549 requirements. |
| **Assistive Tech Matrix** | Target screen readers and browsers (NVDA/Chrome, VoiceOver/Safari, JAWS). |
| **Custom Shortcut Needs** | Any global keyboard shortcuts (e.g., Cmd+K palette) requiring conflict checks. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Establish Landmarks, Headings, and Skip Links
  - Define semantic landmarks (<header>, <nav>, <main>, <aside>, <footer>) and a single logical H1-H6 outline without skipped levels.
  - Add a 'Skip to main content' link as the first focusable element in the DOM, visible on focus.

### Step 2: Specify Focus Ring & Tab Order Rules
  - Define a consistent :focus-visible ring (e.g., 2px solid outline + 2px offset) passing >= 3:1 contrast against both light and dark surfaces.
  - Ensure visual layout order matches DOM tab order; ban positive tabindex values (> 0).

### Step 3: Define WAI-ARIA Keyboard Patterns per Widget
  - Apply roving tabindex with Arrow keys for composite widgets (tabs, toolbars, radio groups, menus) so Tab exits the group cleanly.
  - Specify Escape-to-close, Enter/Space activation, and typeahead/arrow navigation for comboboxes and menus.

### Step 4: Design Focus Trapping & Restoration for Overlays
  - Trap Tab/Shift+Tab inside open modal dialogs and slide-over drawers, marking background content inert.
  - Restore focus to the exact triggering button when a modal closes, or to the next logical row when an item is deleted.

### Step 5: Verify Dynamic Announcements & Keyboard-Only Walkthrough
  - Assign aria-live='polite' for status toasts and aria-live='assertive' only for critical blocking errors.
  - Complete a full end-to-end keyboard-only walkthrough (Tab, Shift+Tab, Enter, Space, Arrows, Esc) without touching a mouse.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- WCAG 2.2 Focus Appearance: Focus indicator area >= 2px perimeter thickness with >= 3:1 contrast change.
- Focus Not Obscured (2.4.11): Sticky headers, footers, or chat widgets must never completely cover the currently focused element.
- First Rule of ARIA: Native HTML button/link/select > custom div with role + tabindex + keydown handlers.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Writing outline: none in global CSS reset without a :focus-visible replacement.
- [!] Leaving background page elements tabbable behind an open modal dialog.
- [!] Using clickable <div> or <span> elements without role, tabindex='0', and Enter/Space handlers.

### Verification Checklist
- [ ] Landmark and heading hierarchy map for core page templates.
- [ ] Keyboard interaction table per component (Tab, Enter, Space, Arrow, Escape behavior).
- [ ] Focus management spec for modals, drawers, and delete/undo flows.
- [ ] Keyboard-only & screen-reader verification log confirming zero traps and >= 3:1 focus contrast.
