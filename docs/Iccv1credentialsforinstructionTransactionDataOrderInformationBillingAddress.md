# CyberSource::Iccv1credentialsforinstructionTransactionDataOrderInformationBillingAddress

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**address_id** | **String** | (Conditional) Reference identifier of the address. Optional when address fields are provided directly. | [optional] 
**name** | **String** | (Optional) Name of the business, community, or care-of name on the billing address. | [optional] 
**address1** | **String** | (Optional) Address line 1. | [optional] 
**address2** | **String** | (Optional) Address line 2. | [optional] 
**address3** | **String** | (Optional) Address line 3. | [optional] 
**locality** | **String** | (Optional) City of the billing address. | [optional] 
**administrative_area** | **String** | (Optional) State or province of the billing address. Recommended format is ISO 3166-2 (ISO 3166-1 alpha-2 country code followed by a 1-3 character subdivision code). | [optional] 
**country** | **String** | (Required) ISO 3166-1 alpha-2 country code of the billing address. | 
**postal_code** | **String** | (Optional) Postal/zip code of the billing address. | [optional] 
**create_time** | **String** | (Optional) Date and time the address was created. UTC time in Unix epoch format. | [optional] 
**last_used_time** | **String** | (Optional) Date and time the address was last used. UTC time in Unix epoch format. | [optional] 


