*** Settings ***
Resource    ../Pages/reduce_page.robot
Resource    ../Pages/search_products.resource

*** Test Cases ***
Test case to till checkout btn 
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
    Give the Input    SEARCH_BOX    PRODUCT_NAME
    Click on the Element    SEARCH_BTN
    Scroll to the Asus Product
    Click on the Element    ASUS_PRODUCT
    Click on the Element    ADD_TO_CART_BTN
    Click on the Element    SHOPPING_CART_BTN
    Click on the Element    AGREE_BTN
    Click on the Element    CHECKOUT_BTN
