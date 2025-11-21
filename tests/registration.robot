*** Settings ***
Resource    ../resources/resources.robot
Suite Teardown    Close Browser

*** Test Cases ***
REGISTRATION TEST
    Start Browser
    Sign Up