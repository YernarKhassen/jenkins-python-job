*** Settings ***
Resource    ../resources/resources.robot
Suite Teardown    Close Browser

*** Test Cases ***
LOG IN TEST
    Start Browser
    Log in
    Log Out
