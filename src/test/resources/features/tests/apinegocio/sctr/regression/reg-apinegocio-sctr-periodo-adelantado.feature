@regression @svc_apinegocio @sctr
Feature: Protected call (training)
  Background:
    * url baseUrl
    * headers commonHeaders
    * def dates = callonce read('classpath:helpers/date-utils.js')
    * def loginResult = callonce read('classpath:features/calls/auth/login_apinegocio-vidaley.feature')
    * def token = loginResult.toke
  @complextorunSctr @testcase1
  Scenario: Use token from login in a second call
    # 0) get days from date-utils.js
    * def startObj = dates.today()
    * def endObj = dates.addMonths(startObj, 12)
    * def derivedObj = dates.addMonths(startObj, 3)
    * def startDate = dates.format(startObj, 'yyyy-MM-dd')
    * def endDate = dates.format(endObj, 'yyyy-MM-dd')
    * def derivedDate = dates.format(derivedObj, 'yyyy-MM-dd')

    # 2) call another endpoint
    * configure headers = karate.merge(commonHeaders, { Authorization: 'Bearer ' + token, 'Accept-Language': 'es-ES'})

    # 3) read payload simulation-insuredLoad.json'
    * def payloadSimulation = read('classpath:payloads/apinegocio/vidaley/simulation-insuredLoad.json')

    # 4) set values to effective and due date
    * set payloadSimulation.contractData.effectiveDate = (startDate+"T21:14:42.023Z")
    * set payloadSimulation.contractData.dueDate = (endDate+"T21:14:42.023Z")

    Given path 'app', 'per', 'api', 'saving', '1.0', 'lifeLaw', 'simulation', 'insuredLoad'
    And request payloadSimulation
    When method post
    Then status 201
    * def insuredLoadOperationId = response.insuredLoadOperationId
    * print insuredLoadOperationId
    * match response.insuredLoadOperationId != null
    * match token != null
