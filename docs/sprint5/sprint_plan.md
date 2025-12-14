#### 🚀 Sprint 5 Plan – Group 1-0002

Course: CSC256 – Fall 2025
Project: Task Management Application – Group Project
Sprint: 5
Iteration Dates: 2025-11-12 → 2025-12-10

---



### 🎯 1. Sprint Goal

Deliver a production‑ready enhancement of the Task Tracker application by:

⭐ Key Deliverables

✏️ Task Edit & Update (US009) via API + UI

🕒 External Time API Integration (US031)

🖥️ Time Display in UI (US039)

✔️ Centralized validation in service layer

🔄 Stronger automated testing: pytest, integration, Robot, Playwright

🧪 CI workflows passing for all test stages



### 📽️ Demo Expectations

By the end of Sprint 5, the team can demonstrate:

Editing an existing task from UI and API

Viewing current time from external API

Clean, unified validation across layers

Full test automation passing in GitHub Actions



---

### 👥 2. Team & Roles


## | Team Member          | Role                                         |

| **Eyob Ollivierre**  | Scrum Master & Documentation Lead           |

| **Joshua Blasiman**  | QA Lead / Backend Developer / Testing Engineer            |

| **Maksim Kozlovskii**| Scrum Master / Presentation Lead                  |

| **Garrett Ellington** | UI Developer / DevOps / Testing Engineer          |



---



### 📌 3. User Stories in Scope (Sprint 5)
US #	Title	Description
US009	✏️ Edit Task Title & Description	Allows user to modify task details
US031	🕒 View Current Time via API	Retrieves current time from external API
US039	🖥️ View Current Time in Web UI	Displays time in report UI

🔒 US007, search, filter stories remain in the backlog (not part of Sprint 5).


---



### 📋 4. Sprint Backlog (Stories → Tasks → Owners)
## ✏️ 4.1 US009 – Edit Task Title & Description

Goal: Implement full edit capability via API (PUT /api/tasks/<id>) and UI.


| Task ID | Task Description                                                   | Owner            | Est. |

|---------|--------------------------------------------------------------------|------------------|------|

| T1-1    | Update `TaskService` to support update/edit logic with validation | Joshua           | 3    |

| T1-2    | Expose `PUT /api/tasks/<id>` in `routes/tasks.py`                 | Joshua           | 2    |

| T1-3    | Create/Edit UI route `/tasks/<id>/edit` in `ui.py`                | Garrett          | 3    |

| T1-4    | Reuse/extend task form template for edit mode                     | Garrett          | 2    |

| T1-5    | Centralize title validation in shared service/schema              | Joshua, Eyob     | 3    |

| T1-6    | Add/Update unit + integration tests for US009 (API + service)     | Maksim           | 3    |
|      | - Pytest Test 1: Edit a task (create → edit → retrieve → verify) |
|      | - Pytest Test 2: Reject empty title on edit (400 Bad Request + unchanged state) |
|      | - Pytest Test 3: Edit non-existent task (404 Not Found) |

| T1-7    | Add/Update UI tests (Playwright / Robot) for edit flow            | Garrett           | 2    |
|      | - Confirm UI edit form loads existing task |
|      | - Confirm UI rejects empty title |
|      | - Confirm UI updates stored data |

| T1-8    | Update documentation: API Reference, Test Plan, Test Cases        | Eyob, Maskim             | 2    |



---



## 🕒 4.2 US031 – Time API Integration

Goal: Integrate real external time API with mock fallback.


| Task ID | Task Description                                                   | Owner            | Est. |

|---------|--------------------------------------------------------------------|------------------|------|

| T2-1    | Implement `TimeService` class (real + mock variant)               | Joshua           | 3    |

| T2-2    | Add `/api/time` route and wire in DI for `TimeService`            | Joshua           | 2    |

| T2-3    | Handle errors and return sensible fallback JSON                   | Garrett           | 2    |

| T2-4    | Write unit tests for `TimeService` (mocked responses, error paths)| Garrett           | 2    |

| T2-5    | Write integration tests for `/api/time` (mock + real)             | Eyob, Maskim            | 3    |

| T2-6    | Update API Reference + Test Plan + Test Cases sections            | Eyob, Maskim             | 2    |



---



## 🖥️ 4.3 US039 – Display Time in UI

Goal: Show current time in /tasks/report using TimeService.



| Task ID | Task Description                                                      | Owner            | Est. |

|---------|-----------------------------------------------------------------------|------------------|------|

| T3-1    | Update UI route and template for `/tasks/report` to include time      | Garrett           | 3    |

| T3-2    | Inject `TimeService` output into Jinja context                        | Joshua           | 2    |

| T3-3    | Add Robot Framework \& Playwright tests for time display in UI        | Eyob, Maskim            | 3    |

| T3-4    | Document user journey for new time display feature                    | Eyob, Maskim             | 2    |



---



### ⚠️ 5. Dependencies & Risks
🚧 Risks

🌐 External API downtime → mitigated with MockTimeService

🔄 CI pipeline complexity → must manage heavy suite runs

🤖 Robot/Playwright flakiness → add stable selectors + waits

🔧 Dependencies

TimeService must be injected via App Factory

API tests require stable network or mock injection



---



### 6. Definition of Done (Sprint 5)



## ✅ 6. Definition of Done (Sprint 5)

A story is considered DONE when:

✔️ Code is fully implemented, validated, and formatted via black

✔️ All unit + integration tests pass in pytest

✔️ UI acceptance tests (Robot/Playwright) pass

✔️ Documentation updated (API Reference, Test Plan, Test Cases, Sprint Docs)

✔️ CI GitHub Actions passes on feature branch & main

✔️ Feature demonstrated in Sprint Review and included in Final Test Report

✔️ US009 specifically includes:

    * Successful edit test

    * Empty title rejection test

    * Nonexistent task edit test


---



### 📝 7. Sprint Review & Retrospective (to be completed after sprint)
👍 What went well

To be filled in after Sprint Review

👎 What could be improved

To be filled in after Sprint Review

📌 Action items for future sprints

---