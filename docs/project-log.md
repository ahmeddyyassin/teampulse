# TeamPulse project log

Significant events, milestones and decisions only, with dates and evidence. This log feeds the LaTeX progress report and SDLC document (`docs/pm/`). Planned dates and actual dates are recorded separately; earlier drafts are never relabelled as approved.

## Planning documents

| Document | Date (as stated in the document) | Status |
|---|---|---|
| Execution plan, Draft v2 | 27 November 2026 | **Draft, not formally approved.** Planned window 27 Nov – 8 Dec. Kept as evidence of earlier planning intent. |
| P1 working record v1.0 | Status as of 29 November 2026 | **Draft.** Its charter, stakeholders, risks R01–R09 and SDLC evidence are reused. |
| Execution plan, Baseline v1 | 2 December 2026 | **Approved in principle** by the team leader. Formal freeze with the PERT data in `docs/pm/` is pending. |

## Events

| Date | Type | Event | Evidence |
|---|---|---|---|
| 2026-11-25 | Event | GitHub repository created | Commit `c311c31` |
| 2026-11-28 | Event | Flutter project set up; collaboration test by a second member | Commits `08285aa`, `ff3766d` |
| 2026-11-29 | Milestone | Foundation set-up merged: packages, Android setup, folder structure, architecture and database drafts | PR #1 |
| 2026-11-30 | Milestone | Database built (6 migrations, 328 tests) and deployed to the Supabase cloud project | PR #2, `DATABASE_VALIDATION.md` |
| 2026-11-30 | Decision | Automatic photo cleanup paused for the MVP (migration 6) | PR #3 |
| 2026-12-01 | Decision | AI feature decided: AI Task Distributor; the leader approves every suggestion | `ARCHITECTURE.md` section 6 |
| 2026-12-01 | Milestone | Shared app foundation merged and tested on the emulator | PR #4, PR #5 |
| 2026-12-01 | Milestone | Setup steps S5 ("Confirm email" off) and S7 (`main` protected) done | PR #6 |
| 2026-12-02 | Decision | Lifecycle: Incremental Hybrid. Formal documents in LaTeX (Overleaf), source and PDFs in `docs/pm/`. Internal completion target 8 Dec; 9 Dec verification and submission only; university deadline 10 Dec. | Team leader approval |
| 2026-12-02 | **Milestone** | **Setup step S8: work areas assigned** (below) | This log; `README.md` "Team and responsibilities" |

## 2 December 2026: work areas assigned (S8)

Approved by the team leader. One code area and P1 responsibilities per member:

| Member | Name | Code area | P1 documents |
|---|---|---|---|
| 1 | Ahmed (team leader, database owner) | D: proof of work, camera, GPS, Google Maps | Progress report and contributions |
| 2 | Moaz | B: projects and members | Charter, Stakeholders, Network diagram |
| 3 | Youssef | C: tasks and deadlines | PERT, Risk register |
| 4 | Hamoudi | A: login, register, settings | Gantt chart |
| 5 | Esam | E: chat and notifications | SDLC, P1 slides |
| 6 | Amr | F: AI Task Distributor | Peer-rating form, P2 slides and demo script |

**Decisions made with the assignment:**
1. Members 1 and 4 swapped code areas (A ↔ D). P1 responsibilities are unchanged.
2. Deadline notifications moved from area F to area E.
3. Google Maps is the Google API; Google Sign-In (in the 27 Nov draft) is dropped.
4. AI provider: Gemini if a free key works, otherwise any provider with a free key.
5. Changing member roles isn't built (not required).
6. **Known workload risk, accepted:** after the swap, Member 1's planned own work (about 17.5 h) is above the about 14 h available from 2 to 8 December under the 3-hours-a-day limit. Mitigation: the agreed simplifications list and help from members with spare time. To be tracked in the risk register.

**Next:** every member verifies their GitHub identity and development environment (`README.md`, "Before you start coding"). Feature work starts only after all six have done so.
