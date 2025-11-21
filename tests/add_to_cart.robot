*** Settings ***
Resource    ../resources/resources.robot
Suite Teardown    Close Browser

*** Test Cases ***
ADD TO CART TEST
    Start Browser
    Log in
    Add To Cart