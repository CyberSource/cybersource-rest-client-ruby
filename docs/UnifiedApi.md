# CyberSource::UnifiedApi

All URIs are relative to *https://apitest.cybersource.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**autofill_transaction**](UnifiedApi.md#autofill_transaction) | **POST** /icc/v1/autofill | Autofill transaction
[**credentials_for_instruction**](UnifiedApi.md#credentials_for_instruction) | **POST** /icc/v1/credentials-for-instruction | Credentials for instruction


# **autofill_transaction**
> AutofillCredentialsResponse200 autofill_transaction(autofill_credentials_request)

Autofill transaction

Execute an autofill transaction that combines purchase-intent creation and payment-credential retrieval for an already-enrolled consumer. Use this endpoint instead of chaining Initiate a purchase intent and Retrieve payment credentials when the consumer's card is already enrolled — identify the consumer via buyerInformation.merchantCustomerId, or optionally pass consumer for inline enrollment if the referenced token is not yet enrolled. Provide a payment reference (paymentInformation), device information, assurance data, and transaction data for the merchant/order. Always returns COMPLETED (HTTP 200) with a signed payload; unlike the other Intelligent Commerce operations, this endpoint does not have a PENDING/202 branch.

### Example
```ruby
# load the gem
require 'cybersource_rest_client'

api_instance = CyberSource::UnifiedApi.new

autofill_credentials_request = CyberSource::AutofillCredentialsRequest.new # AutofillCredentialsRequest | 


begin
  #Autofill transaction
  result = api_instance.autofill_transaction(autofill_credentials_request)
  p result
rescue CyberSource::ApiError => e
  puts "Exception when calling UnifiedApi->autofill_transaction: #{e}"
end
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **autofill_credentials_request** | [**AutofillCredentialsRequest**](AutofillCredentialsRequest.md)|  | 

### Return type

[**AutofillCredentialsResponse200**](AutofillCredentialsResponse200.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=utf-8
 - **Accept**: application/hal+json;charset=utf-8



# **credentials_for_instruction**
> CredentialsForInstructionResponse200 credentials_for_instruction(agentic_credentials_for_instruction_request)

Credentials for instruction

Execute a single call that enrolls the consumer and card if needed, creates a purchase intent, and returns payment credentials. Always returns HTTP 200 with status COMPLETED on success; there is no PENDING/202 branch for this endpoint. The instructionId returned is used for Cancel a purchase intent, Retrieve payment credentials, and Confirm transaction events, which each note the rules that apply specifically to purchase intents created with Credentials for instruction. Exactly one transactionData entry and exactly one mandateReferenceData entry are accepted. paymentInformation.transientToken is not accepted on this endpoint.

### Example
```ruby
# load the gem
require 'cybersource_rest_client'

api_instance = CyberSource::UnifiedApi.new

agentic_credentials_for_instruction_request = CyberSource::AgenticCredentialsForInstructionRequest.new # AgenticCredentialsForInstructionRequest | 


begin
  #Credentials for instruction
  result = api_instance.credentials_for_instruction(agentic_credentials_for_instruction_request)
  p result
rescue CyberSource::ApiError => e
  puts "Exception when calling UnifiedApi->credentials_for_instruction: #{e}"
end
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agentic_credentials_for_instruction_request** | [**AgenticCredentialsForInstructionRequest**](AgenticCredentialsForInstructionRequest.md)|  | 

### Return type

[**CredentialsForInstructionResponse200**](CredentialsForInstructionResponse200.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json;charset=utf-8
 - **Accept**: application/hal+json;charset=utf-8



