# S5 Architecture 

```mermaid
graph TD

%% ========== Entry Point ==========
subgraph EntryPoint
    A["main.py"] --> B["create_app()"]
    A2["cli_app.py Deprecated"] -.-> K["Manual CLI Interface Legacy"]
end

%% ========== App Factory ==========
subgraph FlaskAppFactory
    B --> C["Flask App Instance"]
    C --> D["Blueprint: /api/tasks"]
    C --> D2["Blueprint: /tasks UI"]
    C --> Eh["Blueprint: /api/health"]
    C --> E["Register Error Handlers"]
    C --> TM["Blueprint: /api/time (Sprint 5)"]
    B --> DI["Inject TaskService with Database Repository"]
    B --> DI2["Inject TimeService → External API"]
end

%% ========== API Blueprints ==========
subgraph APIBlueprints
    D --> F["routes/api/tasks.py"]
    F --> F1["GET /api/tasks"]
    F --> F2["POST /api/tasks"]
    F --> F3["PUT /api/tasks/<id>"]
    F --> F4["DELETE /api/tasks/<id>"]
    F --> F5["GET /api/time"]
    Eh --> H1["routes/api/health.py"]
    H1 --> H2["GET /api/health"]
end

%% ========== UI Blueprints ==========
subgraph UIBlueprints
    D2 --> U["routes/ui/tasks.py"]
    U --> U1["GET /tasks/new"]
    U --> U2["POST /tasks/new"]
    U --> U3["GET /tasks/report"]
    U --> U4["GET /tasks/time"]
end

%% ========== Service Layer ==========
F1 & F2 & F3 & F4 & F5 & U1 & U2 & U3 --> S["TaskService (app/services/task_service.py)"]
S --> R["DatabaseTaskRepository (repositories/db_repo.py)"]

%% ========== Database Layer ==========
R["DatabaseTaskRepository (repositories/db_repo.py)<br/>Implements CRUD<br/>Handles: Title Edit (US009)"]
R --> ORM["SQLAlchemy ORM Model"]
ORM --> DB["(SQLite Database - tasks table)"]

%% ========== External API ==========
F5 --> EXT["TimeService (services/time_service.py)"]
EXT --> WorldTimeAPI["(World Time API)"]

%% ========== Error Handling ==========
E --> J["Global Error Handlers"]
J --> J1["Handles 400, 404, 500, etc."]

%% ========== Deprecated ==========
K -.-> S
K -.-> storage["storage.py Legacy"]

%% ========== Styles ==========
style A2 fill:#ccc,stroke:#999,color:#666
style K fill:#ccc,stroke:#999,color:#666
style storage fill:#eee,stroke:#999,color:#999

```
\# Architecture – Sprint 5



\*\*Project:\*\* Task Management Application  

\*\*Group:\*\* 1-0002  

\*\*Focus:\*\* Edit Task Feature (US009), Time Service (US031/US039), Centralized Validation



---



\## 1. High-Level Architecture



The application follows a \*\*layered architecture\*\*:



1\. \*\*Presentation Layer (Flask UI routes + templates)\*\*  

&nbsp;  - HTML forms for creating and editing tasks.  

&nbsp;  - Report view that displays task summary and current time.  



2\. \*\*API Layer (REST endpoints)\*\*  

&nbsp;  - `/api/tasks` CRUD operations.  

&nbsp;  - `/api/time` for external time service.  

&nbsp;  - `/api/health` for environment checks.



3\. \*\*Service Layer\*\*  

&nbsp;  - `TaskService` handles business rules and centralized validation for tasks.  

&nbsp;  - `TimeService` (and `MockTimeService`) handles external HTTP calls and error handling.  



4\. \*\*Persistence Layer\*\*  

&nbsp;  - File-based JSON storage (`data/tasks.json`) used by TaskService for saving/loading tasks.  



5\. \*\*External Integration\*\*  

&nbsp;  - Time service calls a public Time API for UTC time; mocked during tests.



---



\## 2. Request Flow



\### 2.1 Edit Task (US009)



1\. User clicks \*\*Edit\*\* on a task in the UI (`/tasks` list).  

2\. UI route `GET /tasks/<id>/edit` loads current task and renders the edit form.  

3\. User submits changes.  

4\. UI route `POST /tasks/<id>/edit` validates the form and calls `TaskService.update\_task`.  

5\. `TaskService` performs centralized validation (non-empty, trimmed title, etc.) and updates storage.  

6\. On success, user is redirected back to `/tasks` or `/tasks/report`; on error, form is re-rendered with message.



The API flow for `PUT /api/tasks/<id>` is identical except it returns JSON instead of HTML.



---



\## 3. Time Service (US031 / US039)



1\. UI or API calls `TimeService.get\_current\_time(timezone)`  

2\. `TimeService` builds the URL for the external API and performs an HTTP GET.  

3\. On success, it normalizes the JSON into a consistent shape:  



&nbsp;  ```json

&nbsp;  {

&nbsp;    "datetime": "2025-08-06T17:40:00Z",

&nbsp;    "timezone": "UTC",

&nbsp;    "abbreviation": "UTC"

&nbsp;  }



