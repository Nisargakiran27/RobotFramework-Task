*** Settings ***
Resource    ../resource/base.resource
Variables    ../LOCATORS/add_to_cart_locators.py

*** Keywords ***
# Add to cart btn
#     Click Element    ${add_to_cart_btn} 

# Click shopping cart btn 
#     Click Element    ${shopping_cart_btn}

# Click on the Element
#     [Arguments]    ${xpath}
#     Click Element    ${${xpath}}

# Gift dropdown
#     Select From List By Value    ${dropdown}    1

I agree checkbox
    Select Checkbox    ${agree_btn}

# click checkout
#     Log To Console    ${checkout_btn}
#     Click Element    ${checkout_btn}



