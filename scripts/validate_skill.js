#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "289",
  "slug": "uxd-accessibility-keyboard-focus",
  "title": "Keyboard Navigation, Focus Rings, Skip Links, and ARIA Patterns",
  "description": "Specifies complete keyboard operability, visible focus management, skip links, roving tabindex, and WAI-ARIA Authoring Practices for accessible, WCAG 2.2 AA-compliant interactive UI.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Component / Page Scope",
      "detail": "List of interactive widgets, navigation landmarks, and dynamic overlays."
    },
    {
      "field": "Compliance Standard",
      "detail": "WCAG 2.2 AA / Section 508 / EN 301 549 requirements."
    },
    {
      "field": "Assistive Tech Matrix",
      "detail": "Target screen readers and browsers (NVDA/Chrome, VoiceOver/Safari, JAWS)."
    },
    {
      "field": "Custom Shortcut Needs",
      "detail": "Any global keyboard shortcuts (e.g., Cmd+K palette) requiring conflict checks."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Establish Landmarks, Headings, and Skip Links",
      "actions": [
        "Define semantic landmarks (<header>, <nav>, <main>, <aside>, <footer>) and a single logical H1-H6 outline without skipped levels.",
        "Add a 'Skip to main content' link as the first focusable element in the DOM, visible on focus."
      ]
    },
    {
      "stepTitle": "Specify Focus Ring & Tab Order Rules",
      "actions": [
        "Define a consistent :focus-visible ring (e.g., 2px solid outline + 2px offset) passing >= 3:1 contrast against both light and dark surfaces.",
        "Ensure visual layout order matches DOM tab order; ban positive tabindex values (> 0)."
      ]
    },
    {
      "stepTitle": "Define WAI-ARIA Keyboard Patterns per Widget",
      "actions": [
        "Apply roving tabindex with Arrow keys for composite widgets (tabs, toolbars, radio groups, menus) so Tab exits the group cleanly.",
        "Specify Escape-to-close, Enter/Space activation, and typeahead/arrow navigation for comboboxes and menus."
      ]
    },
    {
      "stepTitle": "Design Focus Trapping & Restoration for Overlays",
      "actions": [
        "Trap Tab/Shift+Tab inside open modal dialogs and slide-over drawers, marking background content inert.",
        "Restore focus to the exact triggering button when a modal closes, or to the next logical row when an item is deleted."
      ]
    },
    {
      "stepTitle": "Verify Dynamic Announcements & Keyboard-Only Walkthrough",
      "actions": [
        "Assign aria-live='polite' for status toasts and aria-live='assertive' only for critical blocking errors.",
        "Complete a full end-to-end keyboard-only walkthrough (Tab, Shift+Tab, Enter, Space, Arrows, Esc) without touching a mouse."
      ]
    }
  ],
  "rules": [
    "WCAG 2.2 Focus Appearance: Focus indicator area >= 2px perimeter thickness with >= 3:1 contrast change.",
    "Focus Not Obscured (2.4.11): Sticky headers, footers, or chat widgets must never completely cover the currently focused element.",
    "First Rule of ARIA: Native HTML button/link/select > custom div with role + tabindex + keydown handlers."
  ],
  "pitfalls": [
    "Writing outline: none in global CSS reset without a :focus-visible replacement.",
    "Leaving background page elements tabbable behind an open modal dialog.",
    "Using clickable <div> or <span> elements without role, tabindex='0', and Enter/Space handlers."
  ],
  "checklist": [
    "Landmark and heading hierarchy map for core page templates.",
    "Keyboard interaction table per component (Tab, Enter, Space, Arrow, Escape behavior).",
    "Focus management spec for modals, drawers, and delete/undo flows.",
    "Keyboard-only & screen-reader verification log confirming zero traps and >= 3:1 focus contrast."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
