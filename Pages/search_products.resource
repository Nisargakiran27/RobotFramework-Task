*** Settings ***
Resource    ../resource/base.resource
Variables    ../LOCATORS/search_locators.py

*** Keywords ***
# Search a product
#     Input Text    ${SEARCH_BOX}    ${PRODUCT_NAME}

# # Click search button
#     Click Button    ${SEARCH_BTN}

Scroll to the Asus Product
    Scroll Element Into View    ${ASUS_PRODUCT}
    Wait Until Element Is Visible    ${ASUS_PRODUCT}

Click Asus Product
    Click Element    ${ASUS_PRODUCT}

Verification laptop
    Page Should Contain    Asus Laptop
