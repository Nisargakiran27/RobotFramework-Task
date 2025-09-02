*** Settings ***
Resource    ../Pages/login_page.resource

*** Test Cases ***
Empty Login
    Open Login Page
    Click Log in Link 
    Enter Username
    Enter Empty Password
    Click Login
    Verification 
