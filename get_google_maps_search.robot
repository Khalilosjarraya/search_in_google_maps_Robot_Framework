*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem         
Library    Collections

*** Variables ***
${BROWSER}            chrome
${URL}                https://www.google.com/maps 
${SEARCH_XPATH}       //*[@id="searchboxinput"]
${SEARCH_INPUT}       Restaurants in Paris 
${SHARE_btn_Xpath}    //*[@id="154__uuXHif14"]/div[1]/div[2]/div[4]/div/div/button/div

${Link}              css:body > div:nth-child(5) > div.lbMcOd.eZfyae.xcUKcd.pane-open-mode.y2iKwd.cSgCkb > div.w7gUkb.Hk4XGb > div > div.hoUMge > div > div.yFnP6d > div > div > div > div.m6QErb.DxyBCb.kA9KIf.dS8AEf.XiKgde > div.NB4yxe.fontBodyMedium > div.WVlZT > input
${LINK_2}            css:body > div:nth-child(5) > div.lbMcOd.eZfyae.xcUKcd.pane-open-mode.y2iKwd.cSgCkb > div.aPpy4b.Hk4XGb > div > div > div
${gmail}             css:body > div:nth-child(5) > div.lbMcOd.eZfyae.xcUKcd.pane-open-mode.y2iKwd.cSgCkb > div.w7gUkb.Hk4XGb > div > div.hoUMge > div > div.yFnP6d > div > div > div > div.m6QErb.DxyBCb.kA9KIf.dS8AEf.XiKgde > div.LenJEf > div.k9Fsie > button:nth-child(3) > div.L6Bbsd
${gamil_2}                     css:#app-container-Gmail

${FILE_PATH}        ${CURDIR}${/}${SEARCH_INPUT}.txt
${NEWLINE}          \n

*** Test Cases ***

Type Search Input 
    Open Browser                            url=${URL}                        browser=${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element        ${SEARCH_XPATH}
    Input Text                              locator=${SEARCH_XPATH}           text=${SEARCH_INPUT}
    SeleniumLibrary.Press Keys              name=q                            ENTER

Get Results Coord
    Sleep                                   time_=2
    Wait Until Page Contains Element        locator=${SHARE_btn_Xpath}
    Click Element                           locator=${SHARE_btn_Xpath}
    ${element_visible}=                     Run Keyword And Return Status    Wait Until Element Is Visible    ${Link}   timeout=5s

    IF       '${element_visible}' == 'True'
             ${clipboard_text}=        Get My Link Value    Link=${Link} 
    ELSE
             ${clipboard_text}=       Get My Link Value    Link=${LINK_2}  
        
    END
    
    Append To File                          ${FILE_PATH}                     ${SEARCH_INPUT}:${NEWLINE}
    Append To File                          path=${FILE_PATH}                content=${clipboard_text}${NEWLINE}

    Log                                     message=Content pasted to file: ${file_path}
    Log                                     message=File content: ${clipboard_text}


    Close Browser

*** Keywords ***


Get My Link Value
    [Arguments]    ${Link}
    ${value}=                              SeleniumLibrary.Get Element Attribute    locator=${Link}    attribute=value
    RETURN    ${value}

Get All Business Links
    # in progress (not working)
    @{elements}=    Get WebElements    xpath=//div[@role="article"]//a[@class="hfpxzc"]
    
    ${links}=    Create List
    FOR    ${el}    IN    @{elements}
        ${url}=    Get Element Attribute    ${el}    href
        Append To List    ${links}    ${url}
    END
    RETURN    ${links}


Get All Links
    # in progress (not working)
    @{articles}=    Get WebElements    xpath=//div[@role="article"]
    ${all_links}=    Create List
    FOR    ${div}    IN    @{articles}
        # ${link_element}=    SeleniumLibrary.Get WebElement    xpath=.//a    parent=${div}
        ${link_element}=        SeleniumLibrary.Get WebElement     xpath=.//a  
        ${url}=    Get Element Attribute    ${link_element}    href
        Append To List    ${all_links}    ${url}
        Log    Found link: ${url}
    END
    








