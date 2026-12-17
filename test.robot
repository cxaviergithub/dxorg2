*** Settings ***

Documentation                   New test suite
# You can change imported library to "QWeb" if testing generic web application, not Salesforce.
Library                         QForce
Suite Setup                     Open Browser          about:blank     chrome
Suite Teardown                  Close All Browsers

*** Variables ***
${BASE_URL}                     https:/google.com
${SEARCH_TERM}                  Ask Google
${Type}                         Testing

*** Keywords ***
    # Custom keyword block to perform product search and validation


    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing
    #Commenting testing

*** Test Cases ***
Verify Web Shop Landing Page And Product Search
    [Documentation]             Navigates to the demo shop, searches for a product, and verifies results.
    [Tags]                      Smoke                 WebTesting

    # Open the target web page
    GoTo                        ${BASE_URL}

    # Assert that the landing page loaded successfully
    VerifyText                  Products

    # Call custom keyword block
    Search And Verify Product                         ${SEARCH_TERM}

TestDTfuction
    [Documentation]    Test Case created using the QEditor

Search And Verify Product
    [Arguments]                 ${item_name}
    [Documentation]             Types search query into search bar and verifies product page.
    TypeText                    Search                ${item_name}
    ClickText                   ${item_name}
    VerifyText                  ${item_name}          timeout=10


