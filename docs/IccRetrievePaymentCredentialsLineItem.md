# CyberSource::IccRetrievePaymentCredentialsLineItem

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**product_sku** | **String** | (Optional) Unique identifier for the product. | [optional] 
**product_name** | **String** | (Optional) Name of the product. | [optional] 
**quantity** | **String** | (Conditional) Quantity of the product. | [optional] 
**unit_price** | **String** | (Optional) The price of a single unit. | [optional] 
**unit_price_currency** | **String** | (Optional) ISO 4217 currency code. Currency in which the unit price is expressed. | [optional] 
**amount_detail** | [**IccAmountDetail**](IccAmountDetail.md) |  | 
**product_url** | **String** | (Optional) URL of the product. | [optional] 
**policies** | [**IccLineItemPolicies**](IccLineItemPolicies.md) |  | [optional] 
**additional_info** | [**Array&lt;IccLineItemAdditionalInfo&gt;**](IccLineItemAdditionalInfo.md) | (Optional) | [optional] 


