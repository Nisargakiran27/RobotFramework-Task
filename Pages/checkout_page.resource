*** Settings ***
Resource    ../resource/base.resource
Variables   ../LOCATORS/checkout_locators.py

*** Keywords ***
Press edit btn
    Click Button    ${EDIT_BTN}

New billing dropdown
    Select From List By Label    ${BILLING_DROPDOWN}    New Address

Fill Billing FirstName
    Input Text    ${BILLING_FIRSTNAME}    ${FNAME}

Fill Billing LastName
    Input Text    ${BILLING_LASTNAME}    ${LNAME}

Fill Billing Email
    Input Text    ${BILLING_EMAIL}    ${EMAIL}

Fill Billing Company
    Input Text    ${BILLING_COMPANY}    ${COMP_NAME}

Select Country Input
    # Select From List By Label    ${COUNTRY_DROPDOWN}    India
    Select From List By Value    ${COUNTRY_DROPDOWN}    104
    Sleep    2

Select State Input
    # Select From List By Label    ${STATE_DROPDOWN}    Karnataka
    Select From List By Value    ${STATE_DROPDOWN}    856
    Sleep    2

Fill City Input
    Input Text    ${CITY_INPUT}    ${CITY_NAME}

Add Address1
    Input Text    ${ADDRESS1_INPUT}    ${ADDRESS1}

Add Postal Code
    Input Text    ${POSTAL_CODE}    ${PIN}

Enter Phone Number
    Input Text    ${PHONE_NUMBER}    ${MOBILE}

Click Continue Btn
    Click Element    ${CONTINUE_BTN}

# click continue btn2
#     Wait Until Element Is Visible    ${CONTINUE_BTN}
#     Click Button    ${CONTINUE_BTN}
#     Sleep    2

Select the radio option
    Log To Console    ***************************message***************************
    Log To Console    ${RADIO_BTN}
    Click Element    ${RADIO_BTN}   

click continue radio
#     Log To Console    ************************** message**************************
    Wait Until Element Is Visible    ${RAD_CONTINUE}
    Click Button    ${RAD_CONTINUE}

Select the credit card
    Log To Console    ************************** credit message**************************
    Wait Until Element Is Visible    ${CREDIT_BTN}
    Click Element    ${CREDIT_BTN}
    Sleep    2

click credit continue btn 
    Click Element    ${CREDIT_CONTINUE}
    Log To Console    ${CREDIT_CONTINUE}



    



    
