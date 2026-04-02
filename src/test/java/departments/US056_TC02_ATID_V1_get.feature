@US057 @TC01 @ATID
Feature: Department Detail API Testi - Max ID ile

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

  Scenario: US057_TC01_ATID - En büyük ID'li department detayı alınabilmeli
    # 1. ADIM: Tüm departments listesini al
    Given path 'api', 'departments'
    And header x-api-key = x_api_key
    And header User-Agent = userAgent
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    
    # 2. ADIM: Max ID'yi bul
    * def deptList = response.data.departments
    * def ids = deptList.map(x => x.id)
    * def maxId = Math.max(...ids)
    * print 'Bulunan en büyük ID:', maxId
    
    # 3. ADIM: Max ID ile department detayını al
    Given path 'api', 'department', maxId
    And header x-api-key = x_api_key
    And header User-Agent = userAgent
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    And match $.remark == 'success'
    * print maxId + ' ID li department detayı başarıyla alındı'
    * print 'Response:', response