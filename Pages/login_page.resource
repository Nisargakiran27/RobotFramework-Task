*** Settings ***
Resource    ../resource/base.resource
Variables    ../LOCATORS/login_locators.py

*** Keywords ***
Open Login Page
    Load Environment
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window

Click register
    Click Element    ${REGISTER_LINK}

Fill The Details
    Click Element    id=gender-female
    Sleep    2

Enter Firstname
    Input Text    ${FIRST_NAME}    ${FNAME}

Enter Lastname
    Input Text    ${LAST_NAME}    ${LNAME}

Enter email
    Input Text    ${REG_EMAIL}    ${EMAIL}

Enter Company Details
    Input Text    ${COMPANY_NAME}    ${COMP_NAME}

Enter your password 
    Input Text    ${REG_PASSWORD}    ${R_PASSWORD}

Confirm your password 
    Input Text    ${REG_CON_PASS}    ${RC_PASSWORD}

Click Register button
    Click Button    ${REGISER_BTN}   

Click Log in Link 
    Click Element    ${LOGIN_LINK} 

Enter Username
    Input Text    ${EMAIL_FIELD}    ${EMAIL}

Enter Invalid Username
    Input Text    ${EMAIL_FIELD}    ${INVALID_EMAIL} 

Enter Password
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}

Enter Empty Password
    Input Text    ${PASSWORD_FIELD}    ${EMPTY_PASSWORD}

Click Login
    Click Button    ${LOGIN_BUTTON}
    Sleep    2

Verification 
    Page Should Contain    Login was unsuccessful

Valid Verification
    Page Should Contain    Log out