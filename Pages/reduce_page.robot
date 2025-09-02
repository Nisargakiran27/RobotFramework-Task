*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    ../resource/base.resource
Variables    ../LOCATORS/login_locators.py
Variables    ../LOCATORS/search_locators.py
Variables    ../LOCATORS/add_to_cart_locators.py
Variables   ../LOCATORS/checkout_locators.py
Variables    ../LOCATORS/credit_card_locators.py

*** Keywords ***
Open Login Page
    Load Environment
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window

Click on the Element
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${${locator}}    10s
    Click Element    ${${locator}}

Give the Input 
    [Arguments]    ${locator}    ${input_data}
    Wait Until Element Is Visible    ${${locator}}    10s
    Input Text    ${${locator}}    ${${input_data}}

Select From Dropdown
    [Arguments]    ${locator}    ${option}
    Wait Until Element Is Visible    ${${locator}}    10s
    Wait Until Page Contains Element    ${${locator}}    10s
    Wait Until Keyword Succeeds    5x    2s    Select From List By Label    ${${locator}}    ${option}

*** Keywords ***
Search a Random Product
    [Arguments]    @{product_list}
    ${product_name}=    Get Random Choice    @{product_list}
    Log To Console    Searching for: ${product_name}
    Wait Until Element Is Visible    ${SEARCH_BOX}    10s
    Input Text    ${SEARCH_BOX}    ${product_name}
    Wait Until Element Is Enabled    ${SEARCH_BTN}    10s
    Click Button    ${SEARCH_BTN}
    Wait Until Page Contains Element    xpath=//h2[@class='product-title']/a[contains(text(),'${product_name}')]    timeout=10s
    Scroll Element Into View    xpath=//h2[@class='product-title']/a[contains(text(),'${product_name}')]
    Click Element    xpath=//h2[@class='product-title']/a[contains(text(),'${product_name}')]


