@US056 @TC01 @ATIN
Feature: Departments API Testi

  Background:
    * url baseUrl

    # 1. ADIM: Token al
    Given path 'api', 'token'
    And header x-api-key = x_api_key
    And header User-Agent = userAgent
    And header Accept = 'application/json'
    And request { email: '#(adminEmail)', password: '#(adminPassword)' }
    When method post
    Then status 200
    * def authToken = response.data.access_token
    * print 'Token alındı:', authToken

  Scenario: US056_TC01_ATIN - Departments listesi alınabilmeli
    # 2. ADIM: Tüm header'ları TEKRAR tanımla!
    Given path 'api', 'departments'
    And header x-api-key = x_api_key
    And header User-Agent = userAgent
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    And match $.remark == 'success'