@regression @svc_apinegocio @vidaley
Feature: Protected call (training) v2 reg vidaley
  Background:
    * url baseUrl
    * headers commonHeaders
    * def datesResult = callonce read('classpath:features/calls/common/crea_fechas_para_emision_declaracion.feature')
    * def loginResult = callonce read('classpath:features/calls/auth/login_apinegocio-vidaley.feature')
    * def payloadSimulation = read('classpath:payloads/apinegocio/vidaley/simulation-insuredLoad.json')
    * def token = loginResult.toke
    * def startDate = datesResult.fecha_inicio
    * def endDate = datesResult.fecha_fin
    * configure headers = karate.merge(commonHeaders, { Authorization: 'Bearer ' + token, 'Accept-Language': 'es-ES'})
    * set payloadSimulation.contractData.effectiveDate = (startDate+"T21:14:42.023Z")
    * set payloadSimulation.contractData.dueDate = (endDate+"T21:14:42.023Z")

  @testcase1 @basictorun
  Scenario: reg vidaley Use dates from date common feature in a second call v1
    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    And retry until responseStatus == 201
    When method post
    Then status 201
    * def insuredLoadOperationId = response.insuredLoadOperationId
    #* match response.insuredLoadOperationId != null
    #* match token != null

  @testcase1 @testcase2 @basictorun
  Scenario: Use dates from date common feature in a second call v2
    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    And retry until responseStatus == 200
    When method post
    Then status 200
    * def insuredLoadOperationId = response.insuredLoadOperationId

  @testcase3 @complextorunVidaley
  Scenario: Use dates from date common feature in a second call v3
    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    When method post
    Then status 201
    * def insuredLoadOperationId = response.insuredLoadOperationId

  @testcase4 @basictorun
  Scenario: Use dates from date common feature in a second call v4
    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    When method post
    Then status 201
    * def insuredLoadOperationId = response.insuredLoadOperationId

  @testcase5 @complextorunVidaley
  Scenario: Use dates from date common feature in a second call v5
    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    When method post
    Then status 201
    * def insuredLoadOperationId = response.insuredLoadOperationId
