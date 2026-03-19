@ignore
Feature: Crea fecha de inicio fin para emitir y declarar polizas
  Background:
    * def dates = call read('classpath:helpers/date-utils.js')

  Scenario: Use token from login in a second call
    # 0) get days from date-utils.js
    * def startObj = dates.today()
    * def endObj = dates.addMonths(startObj, 12)
    * def derivedObj = dates.addMonths(startObj, 3)
    * def startDate = dates.format(startObj, 'yyyy-MM-dd')
    * def endDate = dates.format(endObj, 'yyyy-MM-dd')
    * def derivedDate = dates.format(derivedObj, 'yyyy-MM-dd')

    * def fecha_inicio = startDate
    * def fecha_fin = endDate