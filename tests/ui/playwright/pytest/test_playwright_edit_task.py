# tests/ui/playwright/pytest/test_playwright_edit_task.py

"""
Playwright UI tests for Task Edit/Update feature.

Covers:
- UI-EDIT-001: Happy path edit (title + description)
- UI-EDIT-002: Validation on empty title
"""

from playwright.sync_api import Page, expect


def test_edit_task(multi_browser_page: Page, app_base_url: str):
    """
    UI-EDIT-001
    Verify that a user can edit an existing task.
    """
    page = multi_browser_page

    # STEP 1 — Create a task
    page.goto(f"{app_base_url}/tasks/new")
    page.fill("input[name='title']", "Original Title")
    page.fill("input[name='description']", "Original Description")
    page.click("button[type='submit']")

    # After submit, we should be back on /tasks
    page.wait_for_url(lambda url: url.endswith("/tasks") or "/tasks?" in url, timeout=10000)

    # Confirm task appears
    expect(
        page.locator("h2.task-title", has_text="Original Title").first
    ).to_be_visible()

    # STEP 2 — Click the Edit button for that specific task
    # Note: template uses <button class="btn-small btn-edit">, not <a>.
    task_article = page.locator("article", has_text="Original Title").first
    edit_button = task_article.locator("button.btn-edit").first
    edit_button.click()

    # STEP 3 — Edit fields on the edit form
    page.wait_for_selector("#task-title")

    page.fill("#task-title", "Updated Title")
    page.fill("#task-description", "Updated Description")
    page.click("button[type='submit']")

    # STEP 4 — Verify redirect and updated values
    page.wait_for_url(lambda url: url.endswith("/tasks") or "/tasks?" in url, timeout=10000)

    expect(
        page.locator("h2.task-title", has_text="Updated Title").first
    ).to_be_visible()
    assert "Updated Description" in page.content()
    assert "Original Title" not in page.content()


def test_edit_task_validation(multi_browser_page: Page, app_base_url: str):
    """
    UI-EDIT-002
    Editing with invalid input (empty title) should show validation errors.
    """
    page = multi_browser_page

    # STEP 1 — Create a task to edit
    page.goto(f"{app_base_url}/tasks/new")
    page.fill("input[name='title']", "Task to Validate")
    page.fill("input[name='description']", "Validation test")
    page.click("button[type='submit']")

    page.wait_for_url(lambda url: url.endswith("/tasks") or "/tasks?" in url, timeout=10000)

    # STEP 2 — Click the Edit button for that task
    task_article = page.locator("article", has_text="Task to Validate").first
    edit_button = task_article.locator("button.btn-edit").first
    edit_button.click()

    # STEP 3 — Clear the title and submit to trigger backend validation
    page.wait_for_selector("#task-title")

    page.fill("#task-title", "")
    page.click("button[type='submit']")

    # STEP 4 — Expect to remain on edit page and see validation message
    page.wait_for_selector("text=Title is required.")
    assert "Title is required." in page.content()
    # Still on an /tasks/<id>/edit page, not redirected to /tasks
    assert "/tasks" in page.url
