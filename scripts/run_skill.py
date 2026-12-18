#!/usr/bin/env python3
"""Python runner and input validator for uxd-accessibility-keyboard-focus."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
