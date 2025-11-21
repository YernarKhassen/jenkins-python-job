*** Settings ***
Library     SeleniumLibrary
Variables   ./locators.py
Variables   ./testData.py

*** Keywords ***
Start Browser
    Open Browser    ${baseUrl}
    Maximize Browser Window

Sign Up
    wait until page contains element    ${signUpButton}    timeout=80      error=logInButtonNotFound
    sleep   1s
    click element   ${signUpButton}
    wait until page contains element     ${signUpUserNameInput}    timeout=80      error=logInButtonNotFound
    sleep   1s
    Input Text    ${signUpUserNameInput}    ${login}
    Sleep    2s
    Input Password    ${signUpPasswordInput}    ${password}
    Sleep    2s
    Click Element    ${signUpFormButton}
    Sleep    3s
    Alert Should Be Present    Sign up successful.

Close Browser
    Close All Browsers

Log in
    wait until page contains element    ${logInButton}    timeout=80      error=logInButtonNotFound
    sleep   1s
    click element   ${logInButton}
    wait until page contains element     ${loginUsernameField}    timeout=80      error=logInButtonNotFound
    sleep   1s
    input text      ${loginUsernameField}      ${login_yernar}
    Input Password    ${loginPasswordField}      ${password_yernar}
    Sleep    1s
    Click Element    ${logInFormButton}
    Sleep    2s
    Wait Until Element Is Visible    ${welcomeMessage}    10s
    Element Should Contain         ${welcomeMessage}    Welcome ${login_yernar}

Log Out
    wait until page contains element     ${logOutButton}    timeout=80      error=logOutButtonNotFound
    Click Element    ${logOutButton}
    Sleep    2s
    Wait Until Element Is Visible    ${logInButton}    10s

Add To Cart
    Click Element    ${phone}
    wait until page contains element     ${addToCartButton}    timeout=80      error=addToCartButtonNotFound
    Click Element    ${addToCartButton}
    Sleep    3s
    Alert Should Be Present    Product added.

