*** Settings ***
Documentation     Robot Framework UI suite for Task Management (add, edit, complete, delete).
...               Mirrors Selenium flows as closely as possible.
Library           SeleniumLibrary

Suite Setup       Open Browser To App
Suite Teardown    Close Browser

*** Variables ***
${BASE_URL}       http://localhost:5000
${BROWSER}        Chrome

*** Test Cases ***
Add Task Happy Path
    [Documentation]    Create a new task and verify it appears on the task list.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    Input Text    css:input[name="title"]    RF Add Task
    Input Text    css:input[name="description"]    Created by Robot Framework
    Click Button    css:button[type="submit"]
    Wait Until Page Contains    RF Add Task
    Page Should Contain         Created by Robot Framework

Server-Side Validation For Empty Title
    [Documentation]    Submitting an empty title should show a validation error.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    # Clear required attribute to bypass browser validation and hit the server
    Execute Javascript
    ...    var t=document.querySelector('input[name="title"]'); if(t){t.removeAttribute('required');}
    ...    var f=document.querySelector('form'); if(f){f.submit();}
    Wait Until Page Contains    Title is required.
    Page Should Contain         Title is required.

Edit Task Updates Title And Description
    [Documentation]    Create a task, edit it, and verify updated title/description appear on the list.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    Input Text    css:input[name="title"]        Robot Edit Original
    Input Text    css:input[name="description"]  Original description from Robot
    Click Button    css:button[type="submit"]
    Wait Until Page Contains    Robot Edit Original

    # Click Edit for that specific task
    Click Button    xpath=//article[.//h2[normalize-space()="Robot Edit Original"]]//button[contains(@class,"btn-edit")]

    # Edit form
    Wait Until Page Contains Element    id=task-title
    Clear Element Text                  id=task-title
    Input Text                          id=task-title        Robot Edit Updated
    Clear Element Text                  id=task-description
    Input Text                          id=task-description  Updated description from Robot
    Click Button                        xpath=//button[@type="submit" and normalize-space()="Save Changes"]

    # Verify updated values
    Wait Until Page Contains            Robot Edit Updated
    Page Should Contain                 Updated description from Robot
    Page Should Not Contain             Robot Edit Original

Edit Task With Empty Title Shows Validation Error
    [Documentation]    Editing a task to have an empty title should show server-side validation error.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    Input Text    css:input[name="title"]        Robot Empty Title Test
    Input Text    css:input[name="description"]  Description before empty-title test
    Click Button    css:button[type="submit"]
    Wait Until Page Contains            Robot Empty Title Test

    Click Button    xpath=//article[.//h2[normalize-space()="Robot Empty Title Test"]]//button[contains(@class,"btn-edit")]
    Wait Until Page Contains Element    id=task-title

    Clear Element Text    id=task-title
    Click Button          xpath=//button[@type="submit" and normalize-space()="Save Changes"]

    Wait Until Page Contains    Title is required.
    Page Should Contain Element    id=task-title

Delete Task Removes It From List
    [Documentation]    Create a task and delete it, verify it disappears from the list.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    Input Text    css:input[name="title"]        Robot Delete Me
    Input Text    css:input[name="description"]  Will be deleted
    Click Button    css:button[type="submit"]
    Wait Until Page Contains            Robot Delete Me

    # Delete button is in the same article
    Click Button    xpath=//article[.//h2[normalize-space()="Robot Delete Me"]]//button[contains(@class,"btn-delete")]

    # After delete, original title should no longer be present
    Wait Until Page Does Not Contain    Robot Delete Me

Complete Task Marks It Completed
    [Documentation]    Create a task and mark it as complete, verifying the completed CSS class.
    Go To    ${BASE_URL}/tasks/new
    Wait Until Page Contains Element    css:input[name="title"]
    Input Text    css:input[name="title"]        Robot Complete Me
    Input Text    css:input[name="description"]  Will be marked as complete
    Click Button    css:button[type="submit"]
    Wait Until Page Contains            Robot Complete Me

    # Click Complete for that task
    Click Button    xpath=//article[.//h2[normalize-space()="Robot Complete Me"]]//button[contains(@class,"btn-complete")]

    # Verify article has 'task-completed' CSS class
    ${classes}=    Get Element Attribute    xpath=//article[.//h2[normalize-space()="Robot Complete Me"]]    class
    Should Contain    ${classes}    task-completed

*** Keywords ***
Open Browser To App
    Open Browser    ${BASE_URL}/tasks    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    xpath=//nav

Close Browser
    Close All Browsers
