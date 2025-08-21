FROM ckan/ckan-solr:2.11-solr9-spatial

USER root

# Add custom additional fields - can be overridden during build
ARG SOLR_ADDITIONAL_FIELDS='<field name="topic" type="string" indexed="true" stored="true" multiValued="true"/>'
ENV SOLR_ADDITIONAL_FIELDS="$SOLR_ADDITIONAL_FIELDS"

RUN sed -i "/<fields>/a $SOLR_ADDITIONAL_FIELDS" "$SOLR_SCHEMA_FILE"

USER solr
