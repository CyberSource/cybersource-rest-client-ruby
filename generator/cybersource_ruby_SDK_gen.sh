#!/bin/bash
echo $0
set -xe
python3 replaceFieldNameFromRequestBody.py -i cybersource-rest-spec.json > replaceFieldLogs.log
set +xe
rm replaceFieldLogs.log


# Delete the previously generated SDK code

rm -rf ../docs
rm -rf ../lib/cybersource_rest_client/api
rm -rf ../lib/cybersource_rest_client/models
rm -rf ../spec
rm ../lib/cybersource_rest_client.rb

# Command to generate SDK

$JAVA_17_BIN -jar swagger-codegen-cli-2.4.38.jar generate -t cybersource-ruby-template -i cybersource-rest-spec-ruby.json -l ruby -o ../ -c cybersource-ruby-config.json

sed -i "s|select_header_content_type(\["\'"application\/json;charset=utf-8|select_header_content_type(\["\'"\*\/\*|g" ../lib/cybersource_rest_client/api/secure_file_share_api.rb
#sed -i 's/$/\r/' ../lib/cybersource_rest_client/api/secure_file_share_api.rb

# to rename error__links to error_links

sed -i "s|cybersource_rest_client/models/error__links|cybersource_rest_client/models/error_links|g" ../lib/cybersource_rest_client.rb


# to rename long file name
mv ../lib/cybersource_rest_client/models/ptsv2payments_processing_information_authorization_options_initiator_merchant_initiated_transaction.rb ../lib/cybersource_rest_client/models/ptsv2payments_merchant_initiated_transaction.rb
mv ../spec/models/ptsv2payments_processing_information_authorization_options_initiator_merchant_initiated_transaction_spec.rb ../spec/models/ptsv2payments_merchant_initiated_transaction_spec.rb
sed -i "s|cybersource_rest_client/models/ptsv2payments_processing_information_authorization_options_initiator_merchant_initiated_transaction|cybersource_rest_client/models/ptsv2payments_merchant_initiated_transaction|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/reporting_v3_interchange_clearing_level_details_get200_response_interchange_clearing_level_details.rb ../lib/cybersource_rest_client/models/reporting_get200_response_interchange_clearing_level_details.rb
sed -i "s|cybersource_rest_client/models/reporting_v3_interchange_clearing_level_details_get200_response_interchange_clearing_level_details|cybersource_rest_client/models/reporting_get200_response_interchange_clearing_level_details|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/risk_v1_address_verifications_post201_response_address_verification_information_standard_address_address1.rb ../lib/cybersource_rest_client/models/risk_v1_address_verifications_post201_response_address1.rb
sed -i "s|cybersource_rest_client/models/risk_v1_address_verifications_post201_response_address_verification_information_standard_address_address1|cybersource_rest_client/models/risk_v1_address_verifications_post201_response_address1|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_information_configurations_additional_configurations.rb ../lib/cybersource_rest_client/models/payments_products_alternative_payment_methods_additional_configurations.rb
mv ../lib/cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_information_configurations_payment_methods.rb ../lib/cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_payment_methods.rb
sed -i "s|cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_information_configurations_additional_configurations|cybersource_rest_client/models/payments_products_alternative_payment_methods_additional_configurations|g" ../lib/cybersource_rest_client.rb
sed -i "s|cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_information_configurations_payment_methods|cybersource_rest_client/models/payments_products_alternative_payment_methods_configuration_payment_methods|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/tmsv2tokenizedcardstokenized_card_idissuerlifecycleeventsimulations_metadata_card_art_combined_asset.rb ../lib/cybersource_rest_client/models/tms_issuerlifecycleeventsimulations_metadata_card_art_combined_asset.rb
sed -i "s|cybersource_rest_client/models/tmsv2tokenizedcardstokenized_card_idissuerlifecycleeventsimulations_metadata_card_art_combined_asset|cybersource_rest_client/models/tms_issuerlifecycleeventsimulations_metadata_card_art_combined_asset|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/underwriting_configuration_organization_information_business_information_business_details_product_services_subscription.rb ../lib/cybersource_rest_client/models/underwriting_configuration_business_details_product_services_subscription.rb
sed -i "s|cybersource_rest_client/models/underwriting_configuration_organization_information_business_information_business_details_product_services_subscription|cybersource_rest_client/models/underwriting_configuration_business_details_product_services_subscription|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/upv1capturecontexts_data_processing_information_authorization_options_initiator_merchant_initiated_transaction.rb ../lib/cybersource_rest_client/models/upv1capturecontexts_data_processing_info_mit.rb
sed -i "s|cybersource_rest_client/models/upv1capturecontexts_data_processing_information_authorization_options_initiator_merchant_initiated_transaction|cybersource_rest_client/models/upv1capturecontexts_data_processing_info_mit|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_buyer_information_issued_by.rb ../lib/cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_buyer_info_issued_by.rb
sed -i "s|cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_buyer_information_issued_by|cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_buyer_info_issued_by|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_buyer_information_personal_identification.rb ../lib/cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_buyer_info_personal_identification.rb
sed -i "s|cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_buyer_information_personal_identification|cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_buyer_info_personal_identification|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_card_tokenized_information.rb ../lib/cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_card_tokenized_info.rb
sed -i "s|cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_card_tokenized_information|cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_card_tokenized_info|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_instrument_identifier.rb ../lib/cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_instrument_identifier.rb
sed -i "s|cybersource_rest_client/models/tmsv2tokenize_token_information_customer__embedded_default_payment_instrument_instrument_identifier|cybersource_rest_client/models/tmsv2tokenize_default_payment_instrument_instrument_identifier|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/acpv1instructionsinstruction_idconfirmations_processor_information_payment_instrument_verification_results.rb ../lib/cybersource_rest_client/models/acpv1instructionsinstruction_idconf_processor_info_payment_instrument_verifi_results.rb
sed -i "s|cybersource_rest_client/models/acpv1instructionsinstruction_idconfirmations_processor_information_payment_instrument_verification_results|cybersource_rest_client/models/acpv1instructionsinstruction_idconf_processor_info_payment_instrument_verifi_results|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/payments_products_unified_checkout_subscription_information_features_portfolio_accessof_sensitive_data.rb ../lib/cybersource_rest_client/models/payments_products_unified_checkout_subscription_info_features_portfolio_accessof_sensi_data.rb
sed -i "s|cybersource_rest_client/models/payments_products_unified_checkout_subscription_information_features_portfolio_accessof_sensitive_data|cybersource_rest_client/models/payments_products_unified_checkout_subscription_info_features_portfolio_accessof_sensi_data|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/ptsv1pullfundstransfer_processing_information_funding_options_initiator_originator_initiated_transaction.rb ../lib/cybersource_rest_client/models/ptsv1pullfundstransfer_processing_info_funding_options_initiator_origin_ini_transaction.rb
sed -i "s|cybersource_rest_client/models/ptsv1pullfundstransfer_processing_information_funding_options_initiator_originator_initiated_transaction|cybersource_rest_client/models/ptsv1pullfundstransfer_processing_info_funding_options_initiator_origin_ini_transaction|g" ../lib/cybersource_rest_client.rb

mv ../lib/cybersource_rest_client/models/unified_risk_post201_response_results_riskinsights_packages_transaction_insights_insights_warnings.rb ../lib/cybersource_rest_client/models/unified_risk_post201_response_transaction_insights_insights_warnings.rb
sed -i "s|cybersource_rest_client/models/unified_risk_post201_response_results_riskinsights_packages_transaction_insights_insights_warnings|cybersource_rest_client/models/unified_risk_post201_response_transaction_insights_insights_warnings|g" ../lib/cybersource_rest_client.rb

if [ -f ../lib/cybersource_rest_client/models/ucv1sessions_payment_configurations_clicktopay_network_configurations_additional_properties_dpa_transaction_options.rb ]; then
  mv ../lib/cybersource_rest_client/models/ucv1sessions_payment_configurations_clicktopay_network_configurations_additional_properties_dpa_transaction_options.rb ../lib/cybersource_rest_client/models/clicktopay_network_dpa_transaction_options.rb
  sed -i "s|cybersource_rest_client/models/ucv1sessions_payment_configurations_clicktopay_network_configurations_additional_properties_dpa_transaction_options|cybersource_rest_client/models/clicktopay_network_dpa_transaction_options|g" ../lib/cybersource_rest_client.rb
fi

sed -i 's/$/\r/' ../lib/cybersource_rest_client.rb

#set +v vecho off
#set +v setlocal enableextensions enabledelayedexpansion

#for -f "tokens=1* delims=\" %%A in (
#for files ../lib/AuthenticationSDK/*.rb  "cmd . echo set +v relpath"
# ) do for %%F in (^"%%B) do (
#   export original=%%~F
#   .export removed=%%original:spec=%%
#   if !removed=%%~F (
# #echo NOT PROCESSED
#   ) else (
# if "$testVar = \"!original!\"
# then
# sed -i "s+$fileContents[11]+$fileContents[11]+\"`r`nrequire 'AuthenticationSDK/\"+g;s+\"\\\"+\"/\"+g"; $fileContents ../lib/cybersource_rest_client.rb
#   )
# )

# sed -i "s+require \'\'cybersource_rest_client/api/download_dtd_api\'\'++g;s+require \'\'cybersource_rest_client/api/download_xsd_api\'\'++g" ../lib/cybersource_rest_client.rb"

# to remove beginning / from loc_var_path in all the api files
cd ../lib/cybersource_rest_client/api
for file in ./*.rb; do \
	sed -i "s|local_var_path = "\'"/|local_var_path = "\'"|g" "$file"
	sed -i 's/$/\r/' "$file"
done

cd ../../../

rm -f .rubocop.yml

git checkout README.md
git checkout cybersource_rest_client.gemspec
git checkout .gitignore

git checkout lib/cybersource_rest_client/api/o_auth_api.rb
git checkout lib/cybersource_rest_client/models/access_token_response.rb
git checkout lib/cybersource_rest_client/models/bad_request_error.rb
git checkout lib/cybersource_rest_client/models/create_access_token_request.rb
git checkout lib/cybersource_rest_client/models/resource_not_found_error.rb
git checkout lib/cybersource_rest_client/models/unauthorized_client_error.rb

git checkout docs/OAuthApi.md
git checkout docs/AccessTokenResponse.md
git checkout docs/BadRequestError.md
git checkout docs/CreateAccessTokenRequest.md
git checkout docs/ResourceNotFoundError.md
git checkout docs/UnauthorizedClientError.md

git checkout spec/api/o_auth_api_spec.rb
git checkout spec/models/access_token_response_spec.rb
git checkout spec/models/bad_request_error_spec.rb
git checkout spec/models/create_access_token_request_spec.rb
git checkout spec/models/resource_not_found_error_spec.rb
git checkout spec/models/unauthorized_client_error_spec.rb
git checkout spec/sensitive_logging_spec.rb
git checkout spec/auth_jwe_utility_spec.rb
git checkout spec/jwt_response_mle_claim_spec.rb
git checkout spec/streaming_timeout_spec.rb
git checkout spec/mle_request_encryption_spec.rb

# replace hashValue fieldName to hash for supporting hash field name in request body
cd ./lib/cybersource_rest_client/models
echo "starting of replacing the hash keyword in models"
for file in ./*.rb; do \
    sed -i 's/attr_accessor :sdk_hash_value/attr_accessor :hash \n \t alias :sdk_hash_value :hash/g' "$file"
    sed -i "s/:'sdk_hash_value' => :'sdkHashValue'/:'sdk_hash_value' => :'hash'/g" "$file"
    sed -i "s/:'sdk_hash_value' => :'sdk_hash_value'/:'sdk_hash_value' => :'hash'/g" "$file"
done
echo "completed the task of replacing the hash keyword in models"
