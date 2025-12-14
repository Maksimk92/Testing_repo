\# User Journey – Sprint 5 Enhancements



\*\*Project:\*\* Task Management Application  

\*\*Sprint:\*\* 5 – Edit Task \& Time Service



This user journey describes how a typical user interacts with the updated application after Sprint 5.



---



\## Persona



\*\*Name:\*\* Alex (busy student)  

\*\*Goal:\*\* Keep track of tasks, fix mistakes, and quickly see what needs attention today.



---



\## Journey 1 – Add a New Task



1\. Alex opens the Task Tracker homepage in the browser.

2\. Alex clicks \*\*“Add Task”\*\* to open the new-task form.

3\. Alex enters a short \*\*title\*\* and a longer \*\*description\*\*, then clicks \*\*Submit\*\*.

4\. The app validates the title using the shared validation rules:

&nbsp;  - If the title is empty or only spaces, the form shows a clear error message and preserves the values Alex typed.

&nbsp;  - If the title is valid, the task is saved and Alex is redirected to the \*\*task list\*\*.

5\. Alex now sees the new task in the list with status \*\*“Not completed”\*\*.



---



\## Journey 2 – Edit an Existing Task (US009)



1\. On the task list page, Alex notices a typo in a task title.

2\. Alex clicks the \*\*“Edit”\*\* link/button next to that task.

3\. The app opens an \*\*Edit Task\*\* page (`/tasks/<id>/edit`) showing the current title and description pre-filled.

4\. Alex updates the title and optionally the description, then submits the form.

5\. The app:

&nbsp;  - Sends the updated data through the \*\*centralized validation\*\* in `TaskService`.

&nbsp;  - If validation fails (e.g., blank title), the page reloads with an error and keeps Alex’s inputs.

&nbsp;  - If validation passes, the task is updated in storage and Alex is redirected back to the \*\*task list\*\*.

6\. Alex sees the corrected task title in the list and in the \*\*summary report\*\*.



---



\## Journey 3 – View Task Summary \& Current Time (US027, US031, US039)



1\. Alex clicks \*\*“Report”\*\* to open the task summary view.

2\. The \*\*Report\*\* page shows:

&nbsp;  - Total number of tasks.

&nbsp;  - Number of \*\*completed\*\* tasks.

&nbsp;  - Number of \*\*pending\*\* tasks.

3\. At the top or side of the report, the app also displays the \*\*current time\*\*, retrieved via `TimeService`:

&nbsp;  - The UI calls `TimeService` (through `/api/time`) to fetch the current time.

&nbsp;  - If the external API responds successfully, Alex sees a human-readable timestamp.

&nbsp;  - If the external API is unavailable, Alex sees a friendly message such as “Time service currently unavailable” instead of a crash.

4\. Alex uses this page to quickly decide what to work on next.



---



\## Journey 4 – Validation \& Error Handling



1\. Alex sometimes forgets to type a title and submits the form.

2\. The centralized validation detects the error and:

&nbsp;  - For the \*\*UI\*\*: shows a clear error message near the form and preserves Alex’s input.

&nbsp;  - For the \*\*API\*\*: returns a `4xx` JSON error that clients (or tests) can assert on.

3\. Alex corrects the title and resubmits; the task is created/updated successfully.



---



\## Journey 5 – Test \& Quality Feedback Loop



1\. While developing, the team runs \*\*pytest\*\* and \*\*Robot Framework\*\*:

&nbsp;  - Unit tests confirm `TaskService` and `TimeService` rules.

&nbsp;  - Integration tests confirm `/api/tasks` and `/api/time` behave correctly.

&nbsp;  - Robot and Playwright tests walk through the same journeys Alex uses (add, edit, view report, see time).

2\. If a test fails, the team fixes the bug and re-runs the suite until all tests pass.

3\. As a result, Alex experiences a stable app: edits work, time is displayed, and mistakes are handled gracefully.



---



This user journey is referenced by the Sprint 5 documentation, Final Test Report, and Group Presentation to show how the technical features support a real user experience.



