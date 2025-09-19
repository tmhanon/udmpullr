udm_entities <- function() {

  # URL to retrieve metadata related to the UDM API
  metadata_url <- "https://data.commoditymarkets.com/Universal/$metadata"

  # Construct request
  meta_req <- metadata_url %>%
    httr2::request() %>%
    httr2::req_user_agent("udmpullr (https://github.com/tmhanon/udmpullr)") %>%
    httr2::req_auth_basic(username = get_udm_username(),
                          password = get_udm_password())

  # Exexcute request
  meta_resp <- meta_req %>%
    httr2::req_perform()

  # Convert response to XML
  meta_xml <- meta_resp %>%
    httr2::resp_body_raw() %>%
    xml2::read_xml()

  # Extract entity names from XML
  entities <- meta_xml %>%
    xml2::xml_ns_strip() %>%
    xml2::xml_find_all(".//EntityType") %>%
    xml2::xml_attr("Name")

  entities

}


udm_entity_variables <- function(entity) {



}
