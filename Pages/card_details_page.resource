*** Settings ***
Resource    ../resource/base.resource
Variables    ../LOCATORS/credit_card_locators.py

*** Keywords ***
Enter a cardholder name 
    Wait Until Element Is Visible    ${CARD_NAME}
    Input Text    ${CARD_NAME}    ${FNAME}

Enter a cardnumber
    Input Text    ${CARD_NUMBER}   ${CARD_NUM}

Enter exp month
    Select From List By Value    ${EXP_MONTH_DROPDOWN}    12

Enter exp year 
    Select From List By Value    ${EXP_YEAR_DROPDOWN}    2031

Enter card Code
    Input Text    ${CARD_CODE}    ${CVV}  

click credit card continue btn 
    Click Button    ${CARD_CONTINUE_BTN}   

click confirm btn
    
    Click Button    ${FINAL_CONFIRM_BTN}
    