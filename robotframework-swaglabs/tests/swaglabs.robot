*** Settings ***
Documentation       Swag Labs (https://www.saucedemo.com) UI test suite using the
...                 Browser (Playwright) library.
...
...                 The user under test is PARAMETRIC. Develop against standard_user,
...                 then re-run on the problematic users without changing the file:
...                   robot --variable USER:standard_user  tests/swaglabs.robot
...                   robot --variable USER:problem_user    tests/swaglabs.robot
...                   robot --variable USER:error_user      tests/swaglabs.robot
Library             Browser
Library             Collections

Suite Setup         Open Swag Labs
Suite Teardown      Close Browser
Test Setup          Start Fresh Session And Login
Test Teardown       Close Context


*** Variables ***
${BASE_URL}         https://www.saucedemo.com/
${USER}             standard_user
${PASSWORD}         secret_sauce
${HEADLESS}         ${True}

# Customer details used in the checkout flow
${FIRST_NAME}       John
${LAST_NAME}        Doe
${ZIP_CODE}         00-001


*** Test Cases ***
Login Lands On Inventory Page
    [Documentation]    After a successful login the inventory page is displayed.
    [Tags]    login    smoke
    Get Url    *=    inventory.html
    Wait For Elements State    .inventory_list    visible

Inventory Lists All Products
    [Documentation]    The store lists the expected six products.
    [Tags]    inventory
    Get Element Count    .inventory_item    ==    6

Product Detail Price Matches List Price
    [Documentation]    Opening a product shows the same name and price as on the list.
    [Tags]    product
    ${name}=          Get Text    .inventory_item_name >> nth=0
    ${list_price}=    Get Text    .inventory_item_price >> nth=0
    Click             .inventory_item_name >> nth=0
    Wait For Elements State    .inventory_details_price    visible
    Get Text          .inventory_details_name     ==    ${name}
    Get Text          .inventory_details_price    ==    ${list_price}

Add Single Product To Cart
    [Documentation]    Adding one product updates the cart badge and the cart page.
    [Tags]    cart
    Click             button[data-test^="add-to-cart"] >> nth=0
    Get Text          .shopping_cart_badge    ==    1
    Open Cart
    Get Element Count    .cart_item    ==    1

Add Multiple Products To Cart
    [Documentation]    Adding three products is reflected by the badge and the cart.
    [Tags]    cart
    Add First N Products    3
    Get Text          .shopping_cart_badge    ==    3
    Open Cart
    Get Element Count    .cart_item    ==    3

Remove Product From Cart
    [Documentation]    A product removed inside the cart no longer appears there.
    [Tags]    cart
    Click             button[data-test^="add-to-cart"] >> nth=0
    Open Cart
    Get Element Count    .cart_item    ==    1
    Click             button[data-test^="remove"] >> nth=0
    Get Element Count    .cart_item    ==    0
    Get Element Count    .shopping_cart_badge    ==    0

Remove Product From Inventory Page
    [Documentation]    The add/remove toggle on the inventory page clears the cart.
    [Tags]    cart
    Click             button[data-test^="add-to-cart"] >> nth=0
    Get Text          .shopping_cart_badge    ==    1
    Click             button[data-test^="remove"] >> nth=0
    Get Element Count    .shopping_cart_badge    ==    0

Complete Checkout Flow
    [Documentation]    A product can be purchased through the full checkout flow.
    [Tags]    checkout
    Click             button[data-test^="add-to-cart"] >> nth=0
    Open Cart
    Click             [data-test="checkout"]
    Fill Text         [data-test="firstName"]     ${FIRST_NAME}
    Fill Text         [data-test="lastName"]      ${LAST_NAME}
    Fill Text         [data-test="postalCode"]    ${ZIP_CODE}
    Click             [data-test="continue"]
    Click             [data-test="finish"]
    Get Text          [data-test="complete-header"]    ==    Thank you for your order!

Sort Products By Price Low To High
    [Documentation]    Sorting by price ascending orders the products correctly.
    [Tags]    sort
    Select Options By    [data-test="product-sort-container"]    value    lohi
    ${prices}=     Get Product Prices
    ${expected}=   Evaluate    sorted($prices)
    Should Be Equal    ${prices}    ${expected}

Logout Returns To Login Page
    [Documentation]    Logging out brings the user back to the login screen.
    [Tags]    logout
    Click             css=#react-burger-menu-btn
    Wait For Elements State    css=#logout_sidebar_link    visible
    Click             css=#logout_sidebar_link
    Wait For Elements State    [data-test="login-button"]    visible


*** Keywords ***
Open Swag Labs
    [Documentation]    Launches a single browser instance for the whole suite.
    New Browser    chromium    headless=${HEADLESS}

Start Fresh Session And Login
    [Documentation]    A new browser context per test guarantees a clean session.
    ...                Swag Labs keeps the login in storage, which would otherwise
    ...                leak between tests and mask real failures.
    New Context
    New Page    ${BASE_URL}
    Log In As    ${USER}    ${PASSWORD}

Log In As
    [Documentation]    Logs in with the given credentials. Reused before every test.
    [Arguments]    ${username}    ${password}
    Fill Text    [data-test="username"]    ${username}
    Fill Text    [data-test="password"]    ${password}
    Click        [data-test="login-button"]
    Wait For Elements State    .inventory_list    visible    timeout=10s

Open Cart
    Click    .shopping_cart_link
    Wait For Elements State    .cart_list    visible

Add First N Products
    [Documentation]    Adds the first ${n} products. Each click removes that product's
    ...                add button from the set, so nth=0 always targets the next one.
    [Arguments]    ${n}
    FOR    ${i}    IN RANGE    ${n}
        Click    button[data-test^="add-to-cart"] >> nth=0
    END

Get Product Prices
    [Documentation]    Returns the product prices currently shown, as a list of floats.
    ${elements}=    Get Elements    .inventory_item_price
    ${prices}=      Create List
    FOR    ${element}    IN    @{elements}
        ${text}=     Get Text    ${element}
        ${price}=    Evaluate    float($text.replace('$', ''))
        Append To List    ${prices}    ${price}
    END
    RETURN    ${prices}
