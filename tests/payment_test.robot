*** Settings ***
Resource    ../Pages/reduce_page.robot
Resource    ../Pages/search_products.resource

*** Test Cases ***
Payment Test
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
    Click on the Element    EDIT_BTN
    Select From Dropdown    BILLING_DROPDOWN    New Address
    Give the Input    BILLING_FIRSTNAME    FNAME
    Give the Input    BILLING_LASTNAME    LNAME
    Give the Input    BILLING_EMAIL    EMAIL
    Give the Input    BILLING_COMPANY    COMP_NAME
    Select From Dropdown    COUNTRY_DROPDOWN    India
    Select From Dropdown    STATE_DROPDOWN    Karnataka
    Give the Input    CITY_INPUT    CITY_NAME
    Give the Input    ADDRESS1_INPUT    ADDRESS1
    Give the Input    POSTAL_CODE    PIN
    Give the Input    PHONE_NUMBER    MOBILE   
    Click on the Element    CONTINUE_BTN
    Click on the Element    CONTINUE_BTN
    Click on the Element    RADIO_BTN
    Click on the Element    RAD_CONTINUE
    Click on the Element    CREDIT_BTN
    Click on the Element    CREDIT_CONTINUE
    Give the Input    CARD_NAME    FNAME
    Give the Input    CARD_NUMBER    CARD_NUM
    Select From Dropdown    EXP_MONTH_DROPDOWN    12
    Select From Dropdown    EXP_YEAR_DROPDOWN    2031
    Give the Input    CARD_CODE    PIN
    Click on the Element    CARD_CONTINUE_BTN
    Click on the Element    FINAL_CONFIRM_BTN
