*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}                 https://www.saucedemo.com/
${BROWSER}             Chrome

${VALID_USERNAME}      kirthisivam2504@gmail.com
${VALID_PASSWORD}      KirthiAj@123

${INVALID_USERNAME}    kirthisivam@gmail.com
${INVALID_PASSWORD}    Kirthi@123

${PRODUCT_NAME}        Sauce Labs Backpack

*** Keywords ***
Open SauceDemo Website
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id:user-name    10s

Close Browser Session
    Close Browser

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text        id:user-name    ${username}
    Input Password    id:password     ${password}
    Click Button      id:login-button

Verify Products Page Is Displayed
    Wait Until Element Is Visible    xpath=//span[text()='Products']
    Location Should Contain          inventory.html

Verify Login Error Message
    Wait Until Element Is Visible    xpath=//h3[@data-test='error']
    Element Should Contain
    ...    xpath=//h3[@data-test='error']
    ...    Epic sadface

Add Product To Cart
    Click Button    id=add-to-cart-sauce-labs-backpack

Open Cart
    Click Element    class=shopping_cart_link

Verify Product Exists In Cart
    Page Should Contain    ${PRODUCT_NAME}

*** Test Cases ***
Test Case 1 - Login With Valid Credentials
    Open SauceDemo Website

    Login With Credentials
    ...    ${VALID_USERNAME}
    ...    ${VALID_PASSWORD}

    Verify Products Page Is Displayed

    Close Browser Session

Test Case 2 - Login With Invalid Credentials
    Open SauceDemo Website

    Login With Credentials
    ...    ${INVALID_USERNAME}
    ...    ${INVALID_PASSWORD}

    Verify Login Error Message

    Close Browser Session

Test Case 3 - Add Product To Cart And Verify
    Open SauceDemo Website

    Login With Credentials
    ...    ${VALID_USERNAME}
    ...    ${VALID_PASSWORD}

    Verify Products Page Is Displayed

    Add Product To Cart
    Open Cart
    Verify Product Exists In Cart

    Close Browser Session
