# Iterative Prototyping & Usability Evaluation Log (v1 → v5)

Makefy went through **5 full design-and-evaluation iterations** (**25 evaluation sessions total**):
- **Iterations 1–2:** Low-fidelity paper prototypes
- **Iterations 3–5:** High-fidelity native iOS prototypes built in SwiftUI

Every iteration was evaluated through **5 sessions**:
1. **1 Expert-Based Nielsen Heuristic Evaluation** (recording violated heuristic, rationale, and severity: Low / Medium / High)
2. **4 User-Based Think-Aloud Sessions** across 5 standardized tasks (with team members rotating **Facilitator**, **Observer**, and **Human Computer** roles on paper prototypes)

---

## Standardized Evaluation Tasks

| Task | Goal | User Scenario |
| --- | --- | --- |
| **Task 1** | Ask for reuse ideas (`HelpMe`) | Upload photos of old boots you don't want to throw away and ask the community for reuse ideas. |
| **Task 2** | Share a completed project | Post a mug turned into a succulent planter (drilled for drainage), listing reused items (`Mug`) and tools (`Drill`). |
| **Task 3** | Search by item to reuse (`Reuse`) | Search how others have repurposed an empty bean can to get inspiration. |
| **Task 4** | Search by item to build (`Build`) | Search how others built a bedroom lamp from existing materials, sorting results by popularity. |
| **Task 5** | Give advice via comments | Browse the `Friends` feed, open a friend's `HelpMe` request, and leave a practical comment. |

---

## Iteration 1 - Paper Prototype (v1)

![Prototype 1 Paper](v1-paper.jpg)

### Expert Heuristic Evaluation
- **Ambiguous "Post" vs. "Project" creation** - *Heuristic 4 (Consistency & Standards), Severity: Low* → Split into two clearly labeled creation flows.
- **No confirmation before uploading** - *Heuristic 5 (Error Prevention), Severity: Low* → Add confirmation alert before publishing.

### User-Based Think-Aloud Findings (4 users)
- Multiple users struggled to find the `+` upload button because it was hidden inside the Profile tab.
- Users couldn't tell the difference between a regular "Post" and a "Project" and thought both forms were identical.
- Users entered creative/non-literal titles, breaking our initial assumption that the title could serve as the search index.
- Confusion between `Build` and `Reuse` modes in search; one user tapped the screen heading `"Search"` thinking it was a button.

### Changes Shipped for v2
- Added a `+` creation button to **both Home and Profile**.
- Renamed help posts to **`HelpMe`** and differentiated the two forms (`What do you want to reuse?` for HelpMe vs. `What did you build?` + `Tools used` for Projects).
- Decoupled free-form project titles from a dedicated searchable **`What did you build?`** tag.
- Added contextual **empty states** explaining `Build` vs. `Reuse` modes and a clearer search bar with magnifying-glass icon.

---

## Iteration 2 - Paper Prototype (v2)

![Prototype 2 Paper](v2-paper.jpg)

### Expert Heuristic Evaluation
- **Unclear photo ordering** - *Heuristic 5 (Error Prevention), Severity: Medium* → Add labels/placeholders indicating cover-photo order.
- **Dense search screen** - *Heuristic 8 (Aesthetic & Minimalist Design), Severity: High* → Reduce visual clutter and make the mode picker unmistakable.

### User-Based Think-Aloud Findings (4 users)
- Three users uploaded photos in the wrong order instead of placing the final result first as the cover image.
- Two users searched in the wrong tab (`Create`/`Build` instead of `Reuse`) without noticing the mode switcher.
- Two users struggled to locate the comments button or found the send button too small.

### Changes Shipped for v3 (First SwiftUI High-Fidelity Build)
- Added numbered badges on photos and a **`Project Cover`** indicator on photo #1.
- Enlarged the search mode picker and added dynamic empty-state captions (`Search what you want to Build...` / `Search what you want to Reuse...`).
- Turned comments into a prominent **floating action button** and enlarged the comment send control.
- Transitioned from paper to a working native **SwiftUI iOS prototype**.

---

## Iteration 3 - SwiftUI Prototype (v3)

![Prototype 3 SwiftUI](v3-swiftui.png)

### Expert Heuristic Evaluation
- **Keyboard stays stuck on screen** - *Heuristic 3 (User Control & Freedom), Severity: High* → Add drag-down gesture, tap-outside dismissal, and dismiss button.
- **No publish confirmation feedback** - *Heuristic 1 (Visibility of System Status), Severity: Medium* → Display a confirmation toast in the Dynamic Island.

### User-Based Think-Aloud Findings (4 users)
- Four users hit the **16-character title limit** too quickly.
- Users forgot to tap `+` to add typed materials to the tag list and didn't realize why `Done` stayed disabled.
- Users weren't sure if publishing succeeded after tapping post.
- Opening the keyboard covered the search mode picker.

### Changes Shipped for v4
- Added keyboard dismissal (floating dismiss button + tap-outside handling).
- Built custom **Dynamic Island toast (`DynamicToast`) + `ConfettiOverlay` + haptic feedback** for publish confirmation and error feedback.
- Highlighted missing required fields in red with a Dynamic Island error alert when attempting to post prematurely.
- Increased title limit from **16 → 22 characters**, enlarged tag `+` buttons, and prevented the keyboard from hiding the search mode picker.

---

## Iteration 4 - SwiftUI Prototype (v4)

![Prototype 4 SwiftUI](v4-swiftui.png)

### Expert Heuristic Evaluation
- **Accidental data loss on cancel** - *Heuristic 5 (Error Prevention), Severity: High* → Add a safe-cancel confirmation dialog (`Keep Editing` / `Discard`).
- **Redundant keyboard dismiss button** - *Heuristic 8 (Aesthetic & Minimalist Design), Severity: Low* → Show dismiss control only where needed.

### User-Based Think-Aloud Findings (4 users)
- The keyboard obscured tag input during `HelpMe` creation.
- Two users naturally tried to **drag-and-drop photos to reorder them** after realizing the cover photo was in the wrong slot - an interaction not yet supported.
- The search mode picker disappeared once a search was active, preventing mode switching mid-search.
- Some users typed a material tag without tapping `+` before submitting.

### Changes Shipped for v5
- Split post creation into a guided **3-step wizard with progress bar** (*Step 1: Photos → Step 2: Details → Step 3: Tags*) so the keyboard never obscures fields.
- Implemented **drag-and-drop photo reordering** and edit-mode deletion (with tips explaining cover image & reordering).
- Added a **safe-cancel alert** (`Discard changes?`) and a **Pending Item** Dynamic Island warning if a user types a tag without adding it.
- Kept the search mode picker persistently visible during active searches.

---

## Iteration 5 - Final SwiftUI Prototype (v5)

![Prototype 5 SwiftUI](v5-swiftui.png)

### Expert Heuristic Evaluation
- **Zero usability issues found.**

### User-Based Think-Aloud Findings (4 users)
- **Validated new feature:** One participant noticed they uploaded photos in the wrong order during Task 2 and intuitively used the new **drag-and-drop reordering** to fix it without assistance.
- **Minor polish notes for future work:**
  - Title limit (22 chars) still felt slightly short to one user.
  - Two users briefly placed `"Drill"` under Materials before noticing the dedicated Tools section (one self-corrected immediately).
  - One user suggested an even clearer icon for `HelpMe` posts and placing the comments trigger slightly higher.
