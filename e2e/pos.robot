*** Settings ***
Library           SeleniumLibrary
Test Teardown     Close Browser

*** Variables ***
${URL}            http://localhost:3000
${PASSWORD}       password123

*** Test Cases ***
Admin Bisa Login
    Buka Halaman Login
    Login Sebagai    admin@cafe.test    ${PASSWORD}
    Wait Until Location Contains    /dashboard    10s

Password Salah Ditolak
    Buka Halaman Login
    Login Sebagai    admin@cafe.test    salah12345
    Wait Until Element Is Visible    css:p[role="alert"]    10s
    Location Should Contain    /login

Kasir Bisa Menjual Satu Menu
    Buka Halaman Login
    Login Sebagai    kasir@cafe.test    ${PASSWORD}
    Wait Until Location Contains    /dashboard    10s
    Go To    ${URL}/pos
    Wait Until Element Is Visible    css:section[aria-label="Daftar menu"] li button    10s
    Click Button    css:section[aria-label="Daftar menu"] li:first-child button
    Wait Until Element Is Enabled    xpath://aside//button[normalize-space()="Bayar"]    5s
    Click Button    xpath://aside//button[normalize-space()="Bayar"]
    Wait Until Element Contains    css:aside[aria-label="Keranjang"]    tersimpan    10s

*** Keywords ***
Buka Halaman Login
    Open Browser    ${URL}/login    chrome    options=add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False})
    Wait Until Element Is Visible    id:email    10s

Login Sebagai
    [Arguments]    ${email}    ${password}
    Input Text        id:email       ${email}
    Input Password    id:password    ${password}
    Click Button      css:button[type="submit"]