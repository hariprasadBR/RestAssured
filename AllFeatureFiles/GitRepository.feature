Feature: Test End To End GitHub Repository Endpoints

  Scenario: Create new repository using POST Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user add request headers
    And user attch requestBody by passing "createRepository" nodeName
    And user select HTTP "POST" request
    Then user capture repository name
    And user validate statusCode as 201 and statusLine as "201 Created"
    And user validate responseTime lessThan 5000 ms
    And user validate "name" and "description" key
    And user validate name and description values
    And user validate jsonSchema
    And user generate response logs

  Scenario: retrive repository using GET Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user select HTTP "GET" request
    And user validate statusCode as 200 and statusLine as "200 OK"
    And user validate responseTime lessThan 5000 ms
    And user validate "name" and "description" key
    And user validate name and description values
    And user validate jsonSchema
    And user generate response logs

  Scenario: Update repository using PATCH Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user add request headers
    And user attch requestBody by passing "updateRepository" nodeName
    And user select HTTP "PATCH" request
    Then user capture repository name
    And user validate statusCode as 200 and statusLine as "200 OK"
    And user validate responseTime lessThan 5000 ms
    And user validate "name" and "description" key
    And user validate name and description values
    And user validate jsonSchema
    And user generate response logs

  Scenario: retrive repository using GET Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user select HTTP "GET" request
    And user validate statusCode as 200 and statusLine as "200 OK"
    And user validate responseTime lessThan 5000 ms
    And user validate "name" and "description" key
    And user validate name and description values
    And user validate jsonSchema
    And user generate response logs

  Scenario: Delete repository using DELETE Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user select HTTP "DELETE" request
    And user validate statusCode as 204 and statusLine as "204 No Content"
    And user validate responseTime lessThan 5000 ms
    And user generate response logs

  Scenario: retrive repository using GET Request
    Given user get RequestSpecification Object
    When user add Oauth2 Autorization
    #And user add request cookies
    And user select HTTP "GET" request
    And user validate statusCode as 404 and statusLine as "404 Not Found"
    And user validate responseTime lessThan 5000 ms
