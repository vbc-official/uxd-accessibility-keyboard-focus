#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="289"
SKILL_SLUG="uxd-accessibility-keyboard-focus"
REPO_URL="https://github.com/vbc-official/uxd-accessibility-keyboard-focus.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Component / Page Scope" "List of interactive widgets, navigation landmarks, and dynamic overlays."
  printf '  - %s: %s\n' "Compliance Standard" "WCAG 2.2 AA / Section 508 / EN 301 549 requirements."
  printf '  - %s: %s\n' "Assistive Tech Matrix" "Target screen readers and browsers (NVDA/Chrome, VoiceOver/Safari, JAWS)."
  printf '  - %s: %s\n' "Custom Shortcut Needs" "Any global keyboard shortcuts (e.g., Cmd+K palette) requiring conflict checks."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Landmark and heading hierarchy map for core page templates."
  printf '%s\n' "2. [ ] Keyboard interaction table per component (Tab, Enter, Space, Arrow, Escape behavior)."
  printf '%s\n' "3. [ ] Focus management spec for modals, drawers, and delete/undo flows."
  printf '%s\n' "4. [ ] Keyboard-only & screen-reader verification log confirming zero traps and >= 3:1 focus contrast."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Establish Landmarks, Headings, and Skip Links"
  printf '   - %s\n' "Define semantic landmarks (<header>, <nav>, <main>, <aside>, <footer>) and a single logical H1-H6 outline without skipped levels."
  printf '   - %s\n' "Add a 'Skip to main content' link as the first focusable element in the DOM, visible on focus."
  printf '%s\n' "2. Specify Focus Ring & Tab Order Rules"
  printf '   - %s\n' "Define a consistent :focus-visible ring (e.g., 2px solid outline + 2px offset) passing >= 3:1 contrast against both light and dark surfaces."
  printf '   - %s\n' "Ensure visual layout order matches DOM tab order; ban positive tabindex values (> 0)."
  printf '%s\n' "3. Define WAI-ARIA Keyboard Patterns per Widget"
  printf '   - %s\n' "Apply roving tabindex with Arrow keys for composite widgets (tabs, toolbars, radio groups, menus) so Tab exits the group cleanly."
  printf '   - %s\n' "Specify Escape-to-close, Enter/Space activation, and typeahead/arrow navigation for comboboxes and menus."
  printf '%s\n' "4. Design Focus Trapping & Restoration for Overlays"
  printf '   - %s\n' "Trap Tab/Shift+Tab inside open modal dialogs and slide-over drawers, marking background content inert."
  printf '   - %s\n' "Restore focus to the exact triggering button when a modal closes, or to the next logical row when an item is deleted."
  printf '%s\n' "5. Verify Dynamic Announcements & Keyboard-Only Walkthrough"
  printf '   - %s\n' "Assign aria-live='polite' for status toasts and aria-live='assertive' only for critical blocking errors."
  printf '   - %s\n' "Complete a full end-to-end keyboard-only walkthrough (Tab, Shift+Tab, Enter, Space, Arrows, Esc) without touching a mouse."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "WCAG 2.2 Focus Appearance: Focus indicator area >= 2px perimeter thickness with >= 3:1 contrast change."
  printf '  * %s\n' "Focus Not Obscured (2.4.11): Sticky headers, footers, or chat widgets must never completely cover the currently focused element."
  printf '  * %s\n' "First Rule of ARIA: Native HTML button/link/select > custom div with role + tabindex + keydown handlers."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
