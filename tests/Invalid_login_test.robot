*** Settings ***
Resource    ../resource/base.resource
Resource    ../Pages/login_page.resource

*** Test Cases ***
Invalid Login
    Open Login Page
    Click Log in Link 
    Enter Invalid Username
    Enter Password
    Click Login
    Verification
    



    