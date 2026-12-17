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
Search And Verify Product
    [Arguments]                 ${item_name}
    [Arguments]                 ${item_name2}
    [Documentation]             Types search query into search bar and verifies product page.
    TypeText                    Search                ${item_name}
    ClickText                   ${item_name}
    VerifyText                  ${item_name}          timeout=10
    ClickText                   ${item_name2}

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
    Search And Verify Product                        ${TestDT1.V1}    ${TestDT1.v2}                                     



