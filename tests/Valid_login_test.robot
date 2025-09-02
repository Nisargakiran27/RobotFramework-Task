*** Settings ***
Resource    ../Pages/reduce_page.robot

*** Test Cases ***

    # Open Login Page
    # # Click register
    # # Fill The Details
    # # Enter Firstname
    # # Enter Lastname
    # # Enter email
    # # Enter Company Details
    # # Enter your password 
    # # Confirm your password 
    # # Click Register button
    # Click Log in Link 
    # Enter Username
    # Enter Password
    # Click Login
    # Valid Verification

Login Test
    Open Login Page
    # Click on the Element    REGISTER_LINK
    # Click on the Element    GENDER_BTN
    # Give the Input    FIRST_NAME    FNAME
    # Give the Input    LAST_NAME    LNAME
    # Give the Input    REG_EMAIL    EMAIL
    # Give the Input    COMPANY_NAME    COMP_NAME
    # Give the Input    REG_PASSWORD    R_PASSWORD
    # Give the Input    REG_CON_PASS    RC_PASSWORD
    # Click on the Element    REGISER_BTN
    Click on the Element    LOGIN_LINK
    Give the Input    EMAIL_FIELD    EMAIL
    Give the Input    PASSWORD_FIELD    PASSWORD
    Click on the Element    LOGIN_BUTTON
