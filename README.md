# Makefy

**A community iOS app for DIY upcycling and creative reuse - designed from user research through five iterative prototypes and implemented in native SwiftUI.**

Developed for the **Human-Computer Interaction (*Interazione Uomo-Macchina*)** course at **Sapienza University of Rome** (June 2026) by a 5-student team.

> **Read the full project report (Italian, 15 pp.):** [docs/Makefy-report.pdf](docs/Makefy-report.pdf) *(Typst source in [docs/report/](docs/report/))*

---

## Overview

Makefy addresses a gap uncovered during our user research: people want to give unused or broken household objects a second life, but get stuck on **lack of ideas**, feel **intimidated posting imperfect DIY projects on mainstream social media**, and don't want the overhead of writing long tutorials.

Makefy provides a focused, low-friction community around two complementary content types:
- **Projects** - Lightweight visual cards showing what you built, which household items you reused, and which basic tools were needed.
- **HelpMe Requests** - Quick posts asking friends and the community for creative ideas on how to repurpose an item you don't want to throw away.
- **Dual-Mode Inspiration Search** - Search either by **what you already have** (`Reuse`) or **what you want to create** (`Build`), with popularity sorting and user search.

---

## Design Process at a Glance

```
Needfinding (n=103 survey + 15 interviews)
   └─▶ Scope Pivot (Repair + Reuse → Focused Prosumer Reuse Community)
          └─▶ 5 Core User Tasks & Storyboards
                 └─▶ 5 Design Iterations (2 Paper + 3 Native SwiftUI)
                        └─▶ 25 Usability Evaluations (5 Expert Heuristic + 20 Think-Aloud)
                               └─▶ 0 Heuristic Issues in Final Prototype (v5)
```

---

## 1. User Research (Needfinding)

Before sketching a single screen, we surveyed **103 respondents** and ran **15 process-mapping interviews** on household repair and reuse habits.

| Metric | Finding |
| --- | --- |
| Reuse objects at least occasionally | **96.1%** (n = 103) |
| Top motivations for reuse | Cost savings (**69.9%**), waste reduction (**53.4%**), emotional attachment (**53.4%**), creativity (**49.5%**) |
| Top barriers to reuse | Lack of time (**55.6%**), **lack of ideas / inspiration (36.4%)**, fear of poor results (**27.3%**), limited experience (**26.3%**) |
| Tools owned at home | Basic hand tools only - screwdrivers (**86.4%**), pliers/scissors (**83.5%**), hammer (**82.5%**), glue (**81.6%**) |

**Key Pivot:** After presenting our needfinding results at the first review, we dropped diagnostics-heavy repair to focus entirely on **creative reuse & upcycling**, designing a prosumer community where users both seek and contribute lightweight inspiration.

- [Full Needfinding Summary (English)](docs/research/needfinding-summary.md)
- [Questionnaire Script (Italian, PDF)](docs/research/questionnaire-questions.pdf) · [Interview Guide (Italian, PDF)](docs/research/interview-guide.pdf)

---

## 2. Storyboards

We translated our needfinding conclusions into five core user tasks and hand-drawn storyboards:

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/storyboards/01-helpme-request.jpg" alt="HelpMe request storyboard" /><br><sub><b>Task 1:</b> Ask for reuse ideas (HelpMe)</sub></td>
    <td align="center" width="33%"><img src="docs/storyboards/02-upload-project.jpg" alt="Upload project storyboard" /><br><sub><b>Task 2:</b> Share a completed project</sub></td>
    <td align="center" width="33%"><img src="docs/storyboards/03-search-reuse.jpg" alt="Search Reuse storyboard" /><br><sub><b>Task 3:</b> Search how to reuse an item</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/storyboards/04-search-build.png" alt="Search Build storyboard" /><br><sub><b>Task 4:</b> Search how to build an item</sub></td>
    <td align="center"><img src="docs/storyboards/05-comment-advice.jpg" alt="Comment advice storyboard" /><br><sub><b>Task 5:</b> Comment with practical advice</sub></td>
    <td align="center"><sub>All five tasks were carried directly into our Think-Aloud evaluation protocol across iterations v1–v5.</sub></td>
  </tr>
</table>

---

## 3. Iterative Prototyping & Usability Evolution (v1 → v5)

Each prototype was tested across **5 sessions** (1 Expert **Nielsen Heuristic Evaluation** + 4 **User-Based Think-Aloud** tests). Every round drove concrete UX and code changes:

| Version | Fidelity | Key Problems Caught | Key Fixes Shipped |
| --- | --- | --- | --- |
| **v1** | Paper | Hidden `+` button (Profile only); "Post" vs. "Project" confusion; creative titles broke search; unclear `Build`/`Reuse` search | Added `+` to Home & Profile; renamed to **`HelpMe`**; split form fields + tools list; added dedicated `What did you build?` search tag; added search empty states |
| **v2** | Paper | Users uploaded photos in wrong order (missing cover photo); cluttered search screen (High); hard-to-find comments | Added numbered badges + `Project Cover` label; enlarged mode picker + contextual placeholders; floating comments action button |
| **v3** | SwiftUI | Keyboard trapped on screen (High, H3); no confirmation feedback after posting (Medium, H1); 16-char title too short; keyboard hid search picker | Tap-outside & gesture keyboard dismiss; custom **Dynamic Island toast + confetti + haptics**; red missing-field validation; 22-char title limit |
| **v4** | SwiftUI | Accidental data loss on cancel (High, H5); keyboard obscured tag entry; users tried drag-reordering photos; search picker vanished after query | **3-step guided creation wizard** with progress bar; **drag-and-drop photo reordering**; safe-cancel alert (`Discard changes?`); `Pending Item` tag warning; persistent search picker |
| **v5** | SwiftUI | **0 issues in Expert Heuristic Evaluation**; users naturally used drag-reordering to self-correct cover photos | Minor polish notes logged for future iterations |

### Visual Progression: Paper Sketches → Native iOS SwiftUI

<table>
  <tr>
    <td align="center" width="50%"><img src="docs/prototypes/v1-paper.jpg" alt="Prototype 1 Paper" /><br><sub><b>v1 - Low-Fidelity Paper Prototype</b></sub></td>
    <td align="center" width="50%"><img src="docs/prototypes/v2-paper.jpg" alt="Prototype 2 Paper" /><br><sub><b>v2 - Refined Paper Prototype</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/prototypes/v3-swiftui.png" alt="Prototype 3 SwiftUI" /><br><sub><b>v3 - First High-Fidelity SwiftUI Build</b></sub></td>
    <td align="center"><img src="docs/prototypes/v5-swiftui.png" alt="Prototype 5 SwiftUI" /><br><sub><b>v5 - Final SwiftUI Prototype (0 Heuristic Issues)</b></sub></td>
  </tr>
</table>

- [Complete Evaluation Log Across All 5 Iterations (English)](docs/prototypes/evaluations.md)
- [Prototype v4 Board](docs/prototypes/v4-swiftui.png)

---

## 4. Native iOS Implementation (SwiftUI)

Built in native **SwiftUI** following Apple's **Human Interface Guidelines** (including iOS 26 **Liquid Glass** materials, Light/Dark Mode system colors, native `.searchable()`, Tab Bar primary navigation, safe-cancel alerts, Empty State views, and haptic feedback).

### Project Structure

```text
Makefy/
├── Makefy/
│   ├── MakefyApp.swift           # App entry point & shared EnvironmentObjects
│   ├── Models/                   # ProjectModel, UserModel, CommentModel, DataBaseManager, UserManager
│   ├── Screens/                  # TabScreen, HomeScreen, SearchScreen, ProfileScreen
│   ├── Views/
│   │   ├── NewPostViews/         # Multi-step NewProjectView, NewHelpmeView, drag-reorder photo grid
│   │   ├── ProjectViews/         # ProjectDetailView, ProjectPolaroidView, ProjectCommentsView, ProjectGridView
│   │   ├── SearchViews/          # BuildsSearchView, ReusesSearchView, UserSearchView
│   │   ├── ProfileViews/         # ProfileHeaderView, ProfileGridView
│   │   ├── DynamicToast/         # Custom Dynamic Island notification overlay (PassThroughWindow)
│   │   └── Helpers/              # ConfettiOverlay, HeaderPageScrollView, HelpmeBadge, LikeButton
│   └── Assets/                   # Mock datasets (Users, Projects, Comments) & image assets
├── Makefy.xcodeproj
└── docs/                         # Report PDF & Typst source, needfinding summary, storyboards, prototype boards & evaluations
```

---

## Team & Attribution

Built by **Alessio Marini**, **Chiara Petrucci**, **Cristina Porceddu**, **Lorenzo Rufo**, and **Matteo Ricchiuto** (Sapienza University of Rome, June 2026).

### AI Use Disclosure

As documented in Section 5 of the project report, generative AI tools were used transparently in two specific phases:
- **NotebookLM** to help synthesize transcribed interview, questionnaire, and evaluation notes into structured summaries.
- **Gemini** as a coding aid during SwiftUI UI implementation of the high-fidelity prototypes.
