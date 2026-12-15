# frozen_string_literal: true

require_relative "test_helper"

# Tests for the shacl/shacl_artsdata_*.ttl class files (common + one per
# main class), which are always loaded together as a single shapes graph.
#
# Exercises the Artsdata CORE graph shapes for Event, LivePerformanceWork,
# Organization, Place and Person, including the controlled-vocabulary and
# deprecated-concept checks (ads:EventTypeConceptShape,
# ads:GenreConceptShape, ads:OrganizationTypeConceptShape,
# ads:PlaceTypeConceptShape).
#
# Run with: bundle exec rake test   (from shacl/tests, see README.md)
class TestShaclCore < Minitest::Test
  include ShaclTestHelper

  SHAPE_FILES = %w[
    shacl_artsdata_common.ttl
    shacl_artsdata_event.ttl
    shacl_artsdata_liveperformancework.ttl
    shacl_artsdata_organization.ttl
    shacl_artsdata_place.ttl
    shacl_artsdata_person.ttl
    shacl_artsdata_metadata.ttl
  ].freeze

  class << self
    def report
      @report ||= ShaclTestHelper.run_validation(
        SHAPE_FILES.map { |f| File.join(ShaclTestHelper::SHACL_DIR, f) },
        [
          File.join(ShaclTestHelper::FIXTURES_DIR, "core-graph-fixture.ttl"),
          File.join(ShaclTestHelper::ONTOLOGY_DIR, "skos-genres.ttl"),
          File.join(ShaclTestHelper::ONTOLOGY_DIR, "skos-event-types.ttl"),
          File.join(ShaclTestHelper::ONTOLOGY_DIR, "skos-place-types.ttl"),
          File.join(ShaclTestHelper::ONTOLOGY_DIR, "skos-organization-types.ttl")
        ]
      )
    end

    def violations
      @violations ||= ShaclTestHelper.focus_nodes_with_severity(report, ShaclTestHelper::SH.Violation)
    end

    def warnings
      @warnings ||= ShaclTestHelper.focus_nodes_with_severity(report, ShaclTestHelper::SH.Warning)
    end
  end

  def violations
    self.class.violations
  end

  def warnings
    self.class.warnings
  end

  def test_fixture_does_not_conform
    refute self.class.report.conform?
  end

  # ---- valid fixtures: must have zero violations ----

  def test_valid_place_has_no_violations
    refute_includes violations, adr("place1")
  end

  def test_valid_organization_has_no_violations
    refute_includes violations, adr("org1")
  end

  def test_valid_event_has_no_violations
    refute_includes violations, adr("event1")
  end

  def test_valid_event_series_has_no_violations
    refute_includes violations, adr("series1")
  end

  def test_event_series_without_sub_event_has_no_violations
    refute_includes violations, adr("series2")
  end

  def test_valid_live_performance_work_has_no_violations
    refute_includes violations, adr("show1")
  end

  def test_valid_person_has_no_violations
    refute_includes violations, adr("person1")
  end

  def test_valid_entity_metadata_has_no_violations
    refute_includes violations, adr("person1_dataset")
  end

  # ---- invalid fixtures: each must be flagged ----

  def test_metadata_about_non_adr_uri_is_violation
    assert_includes violations, adr("bad_about_dataset")
  end

  def test_metadata_uri_not_entity_uri_plus_dataset_is_violation
    assert_includes violations, adr("person1_other_dataset")
  end

  def test_schema_about_outside_dataset_resources_is_not_validated
    refute_includes violations, RDF::URI("https://en.wikipedia.org/wiki/Example")
  end

  def test_missing_name_is_violation
    assert_includes violations, adr("place2")
  end

  def test_ado_only_typed_event_is_still_shaped
    assert_includes violations, adr("event8")
  end

  def test_event_series_sub_event_literal_is_violation
    assert_includes violations, adr("series3")
  end

  def test_ado_only_typed_organization_is_still_shaped
    assert_includes violations, adr("org7")
  end

  def test_ado_only_typed_place_is_still_shaped
    assert_includes violations, adr("place9")
  end

  def test_ado_only_typed_person_is_still_shaped
    assert_includes violations, adr("person3")
  end

  def test_blank_description_is_violation
    # ads:DescriptionShape self-targets on the value of
    # schema:description (sh:targetObjectsOf), so the reported focus node
    # is the literal itself, not the entity that holds it.
    assert_includes violations, RDF::Literal("   ")
  end

  def test_html_only_description_is_violation
    assert_includes violations, RDF::Literal("<p></p>  <br/>")
  end

  def test_url_as_plain_string_is_violation
    assert_includes violations, adr("place5")
  end

  def test_organizer_pointing_to_non_adr_uri_is_violation
    assert_includes violations, adr("event2")
  end

  def test_event_missing_location_is_violation
    assert_includes violations, adr("event3")
  end

  def test_event_type_pointing_to_non_adr_uri_is_violation
    assert_includes violations, adr("event4")
  end

  def test_event_type_from_wrong_vocabulary_is_violation
    # adr:Amphitheatre is a real, current adr: skos:Concept -- just from the
    # wrong vocabulary (place types, not event types). ads:HasEventTypeConceptSh
    # only checks that the value is an adr: IRI and a skos:Concept;
    # ads:EventTypeConceptShape (self-targeting on the concept itself) adds
    # the skos:inScheme check that actually catches this, so the reported
    # focus node is the concept, not the event.
    assert_includes violations, adr("Amphitheatre")
  end

  def test_valid_genre_produces_no_violation_on_the_concept_itself
    # adr:K6-100 is a real, current genre concept (see adr:show1).
    refute_includes violations, adr("K6-100")
  end

  def test_genre_from_wrong_vocabulary_is_violation
    # adr:Arena is a place type concept, not a genre. ads:GenreConceptShape
    # self-targets on the value of ado:hasGenre, so the reported focus node
    # is the concept itself, not the LivePerformanceWork.
    assert_includes violations, adr("Arena")
  end

  def test_organization_type_from_wrong_vocabulary_is_violation
    # adr:Arena is a place type concept, not an organization type.
    # ads:OrganizationTypeConceptShape self-targets on the value of
    # ado:hasOrganizationTypeConcept, so the reported focus node is the
    # concept itself, not the Organization.
    assert_includes violations, adr("Arena")
  end

  def test_deprecated_event_type_is_warning_not_violation
    # adr:AcappellaMusicPerformance is deprecated but still a valid Event
    # Types concept, so this must warn, not fail hard. The deprecated-concept
    # check is a property of ads:EventTypeConceptShape (self-targeting), so
    # the focus node is the concept itself.
    assert_includes warnings, adr("AcappellaMusicPerformance")
    refute_includes violations, adr("AcappellaMusicPerformance")
  end

  def test_concept_labelled_with_schema_name_instead_of_pref_label_is_violation
    # adr:BadLabelEventType is a valid, current Event Types concept but uses
    # schema:name instead of skos:prefLabel and has no skos:prefLabel at
    # all -- both ads:PrefLabelSh (minCount 1) and ads:NoSchemaNameOnConceptSh
    # (maxCount 0 on schema:name) fire, self-targeting on the concept itself.
    assert_includes violations, adr("BadLabelEventType")
  end

  def test_valid_event_type_pref_label_produces_no_violation_on_the_concept_itself
    # adr:TheatrePerformance is a real, current event type concept labelled
    # with skos:prefLabel, not schema:name.
    refute_includes violations, adr("TheatrePerformance")
  end

  def test_place_type_pointing_to_non_adr_uri_is_violation
    assert_includes violations, adr("place6")
  end

  def test_managed_by_two_organizations_is_violation
    assert_includes violations, adr("place7")
  end

  def test_managed_by_person_is_violation
    assert_includes violations, adr("place8")
  end

  def test_uses_expression_of_pointing_to_non_adr_uri_is_violation
    assert_includes violations, adr("show2")
  end

  def test_canadian_business_number_wrong_pattern_is_violation
    assert_includes violations, adr("org3")
  end

  def test_organization_type_pointing_to_non_adr_uri_is_violation
    assert_includes violations, adr("org4")
  end

  def test_organization_origin_ec_pointing_to_non_wikidata_uri_is_violation
    assert_includes violations, adr("org6")
  end

  def test_person_origin_ec_pointing_to_non_wikidata_uri_is_violation
    assert_includes violations, adr("person2")
  end

  # ---- hybrid and online events (schema:location with VirtualLocations) ----

  def location_violation_shapes(focus)
    ShaclTestHelper.shapes_reporting(self.class.report, focus, ShaclTestHelper::SH.Violation)
  end

  def test_hybrid_event_with_one_virtual_location_has_no_violations
    refute_includes violations, adr("eventHybrid1")
  end

  def test_hybrid_event_with_two_virtual_locations_has_no_violations
    refute_includes violations, adr("eventHybrid2")
  end

  def test_online_event_with_one_virtual_location_and_no_place_has_no_violations
    refute_includes violations, adr("eventOnline1")
  end

  def test_online_event_with_two_virtual_locations_and_no_place_has_no_violations
    refute_includes violations, adr("eventOnline2")
  end

  def test_valid_virtual_locations_have_no_violations_or_warnings
    [genid("1111111111111111"), genid("2222222222222222")].each do |virtual_location|
      refute_includes violations, virtual_location
      refute_includes warnings, virtual_location
    end
  end

  def test_virtual_location_without_url_is_warning_not_violation
    # The Warning is on the VirtualLocation (ads:VirtualLocationShape targets
    # schema:VirtualLocation), not on the event.
    assert_includes warnings, genid("3333333333333333")
    refute_includes violations, genid("3333333333333333")
    refute_includes violations, adr("eventHybridNoUrl")
    refute_includes warnings, adr("eventHybridNoUrl")
  end

  def test_event_with_two_places_is_violation
    assert_includes location_violation_shapes(adr("eventTwoPlaces")), ads("SinglePlaceLocationSh")
  end

  def test_event_with_two_places_and_a_virtual_location_is_violation
    assert_includes location_violation_shapes(adr("eventTwoPlacesOnline")), ads("SinglePlaceLocationSh")
  end

  def test_one_place_with_virtual_locations_does_not_trigger_single_place_rule
    %w[eventHybrid1 eventHybrid2 eventOnline2].each do |event|
      refute_includes location_violation_shapes(adr(event)), ads("SinglePlaceLocationSh")
    end
  end

  def test_untyped_genid_location_is_violation
    assert_includes location_violation_shapes(adr("eventUntypedGenid")), ads("LocationSh")
  end

  def test_virtual_location_that_is_not_a_genid_is_violation
    assert_includes location_violation_shapes(adr("eventExternalVirtualLocation")), ads("LocationSh")
    assert_includes location_violation_shapes(ext("virtualLocation1")), ads("VirtualLocationShape")
  end

  def test_virtual_location_with_extra_property_is_violation
    # Closed shape: the mint transform copies only rdf:type, schema:name and
    # schema:url. The event itself is valid.
    assert_includes location_violation_shapes(genid("5555555555555555")), ads("VirtualLocationShape")
    refute_includes violations, adr("eventExtraProperty")
  end

  def test_virtual_location_with_malformed_genid_is_violation
    assert_includes location_violation_shapes(genid("not-a-hash")), ads("VirtualLocationShape")
    refute_includes violations, adr("eventBadGenid")
  end

  def test_event_missing_location_is_reported_by_location_shape
    assert_includes location_violation_shapes(adr("event3")), ads("LocationSh")
  end
end
