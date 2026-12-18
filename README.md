# Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns (Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-accessibility-keyboard-focus` | **License:** MIT

- **EN:** Specifies complete keyboard operability, visible focus management, skip links, roving tabindex, and WAI-ARIA Authoring Practices for accessible, WCAG 2.2 AA-compliant interactive UI.
- **VI:** **Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA** - Đặc tả đầy đủ khả năng thao tác bằng bàn phím, quản lý vòng focus hiển thị rõ, liên kết bỏ qua (skip links), roving tabindex và chuẩn WAI-ARIA đạt mức WCAG 2.2 AA.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns** (**Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Specifying interactive components (modals, dropdowns, tabs, comboboxes, data tables) before frontend implementation.
- Auditing and fixing keyboard traps, missing focus rings, or broken screen-reader announcements.
- Ensuring full keyboard-only and assistive-technology parity across web applications.

**Sample Prompts (EN / VI):**
- *"Use `uxd-accessibility-keyboard-focus` to execute Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns for my current project."*
- *"Áp dụng skill `uxd-accessibility-keyboard-focus` (Điều hướng bàn phím, vòng Focus, Skip Links và mẫu chuẩn WAI-ARIA) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Use native semantic HTML (<button>, <a>, <input>, <dialog>) first; apply ARIA only when native elements cannot express the widget.
- Never suppress :focus-visible outlines without providing a high-contrast (>= 3:1) custom focus ring.
- Manage focus intentionally on every state change: trap focus inside open modals, and return focus to the trigger element on close.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Component / Page Scope** | List of interactive widgets, navigation landmarks, and dynamic overlays. |
| **Compliance Standard** | WCAG 2.2 AA / Section 508 / EN 301 549 requirements. |
| **Assistive Tech Matrix** | Target screen readers and browsers (NVDA/Chrome, VoiceOver/Safari, JAWS). |
| **Custom Shortcut Needs** | Any global keyboard shortcuts (e.g., Cmd+K palette) requiring conflict checks. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Component / Page Scope": "<List of interactive widgets, navigation landmark>",
  "Compliance Standard": "<WCAG 2.2 AA / Section 508 / EN 301 549 requireme>",
  "Assistive Tech Matrix": "<Target screen readers and browsers (NVDA/Chrome,>",
  "Custom Shortcut Needs": "<Any global keyboard shortcuts (e.g., Cmd+K palet>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- WCAG 2.2 Focus Appearance: Focus indicator area >= 2px perimeter thickness with >= 3:1 contrast change.
- Focus Not Obscured (2.4.11): Sticky headers, footers, or chat widgets must never completely cover the currently focused element.
- First Rule of ARIA: Native HTML button/link/select > custom div with role + tabindex + keydown handlers.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing outline: none in global CSS reset without a :focus-visible replacement.
- [!] Leaving background page elements tabbable behind an open modal dialog.
- [!] Using clickable <div> or <span> elements without role, tabindex='0', and Enter/Space handlers.

### Verification Checklist
- [ ] Landmark and heading hierarchy map for core page templates.
- [ ] Keyboard interaction table per component (Tab, Enter, Space, Arrow, Escape behavior).
- [ ] Focus management spec for modals, drawers, and delete/undo flows.
- [ ] Keyboard-only & screen-reader verification log confirming zero traps and >= 3:1 focus contrast.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-accessibility-keyboard-focus.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-accessibility-keyboard-focus` (Windows) or `~/.gemini/config/plugins/uxd-accessibility-keyboard-focus` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-accessibility-keyboard-focus/` into `.agents/skills/uxd-accessibility-keyboard-focus` or `.claude/skills/uxd-accessibility-keyboard-focus`.

### Repository Layout / Cấu trúc tệp
```text
uxd-accessibility-keyboard-focus/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-accessibility-keyboard-focus/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
