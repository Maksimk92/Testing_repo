from flask.testing import FlaskClient

"""
To specifically run these tests, run:

    pytest tests/tasks/test_edit_task.py

in the terminal
"""


def test_edit_task_success(client: FlaskClient):
    # Create a task
    create_resp = client.post('/api/tasks', json={
        "title": "Original Title",
        "description": "Original description"
    })
    assert create_resp.status_code in (200, 201)

    task = create_resp.get_json()
    task_id = task["id"]

    # Edit the task
    edit_resp = client.put(f'/api/tasks/{task_id}/edit', json={
        "title": "Updated Title",
        "description": "Updated description"
    })
    assert edit_resp.status_code == 201

    # Verify persistence
    get_resp = client.put(f'/api/tasks/{task_id}')
    assert get_resp.status_code == 200

    data = get_resp.get_json()
    assert data["title"] == "Updated Title"
    assert data["description"] == "Updated description"


def test_edit_task_rejects_empty_title(client: FlaskClient):
    # Create initial task
    create_resp = client.post('/api/tasks', json={
        "title": "Valid Title",
        "description": "Desc"
    })
    assert create_resp.status_code in (200, 201)

    task_id = create_resp.get_json()["id"]

    # Attempt empty title update
    edit_resp = client.put(f'/api/tasks/{task_id}/edit', json={
        "title": "",
        "description": "Should fail"
    })
    assert edit_resp.status_code == 400

    # Confirm title unchanged
    get_resp = client.put(f'/api/tasks/{task_id}')
    assert get_resp.status_code == 200
    data = get_resp.get_json()
    assert data["title"] == "Valid Title"


def test_edit_task_not_found(client: FlaskClient):
    # Editing nonexistent id
    resp = client.put('/api/tasks/9999', json={
        "title": "Does Not Matter"
    })
    assert resp.status_code == 404
    assert "error" in resp.get_json()







