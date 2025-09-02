# *** Settings ***
# Library    SeleniumLibrary
# Library    OperatingSystem
# Library    ../utils/env_loader.py
# Library    Collections

# *** Variables ***
# ${TIMEOUT}    10


# *** Keywords ***
# Open Browser To Login Page
#     env_loader.Load Dotenv
#     ${file}    Get File   data.json
#     ${dict}    Evaluate    json.loads('''${file}''')
#     Log To Console    ${dict}[base_url]
#     Log To Console    ${dict}[base_url_2]
#     # Open Browser    ${URL}    ${BROWSER}
#     # Maximize Browser Window
#     # Set Selenium Timeout    ${TIMEOUT}
#     # Input Text    id:Email    ${USERNAME}
#     # Input Text    id:Password    ${PASSWORD}
#     # Click Button    css:button.login-button


# Close Browser Session
#     Close Browser




*** Settings ***
Library    SeleniumLibrary
Library    ../utils/env_loader.py

*** Keywords ***
Load Environment
    Load Env


    
