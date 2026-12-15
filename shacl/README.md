# SHACL shapes

The files in this folder describe the **Artsdata CORE graph**: the reconciled, Artsdata-minted data published at kg.artsdata.ca. Load them together as one shapes graph:

| File | Describes |
| - | - |
| `shacl_artsdata_common.ttl` | property shapes shared across classes, and the file-set header (version, conventions) |
| `shacl_artsdata_event.ttl` | `schema:Event` / `ado:Event`, `EventSeries`, and nested `VirtualLocation`s |
| `shacl_artsdata_liveperformancework.ttl` | `ado:LivePerformanceWork` |
| `shacl_artsdata_organization.ttl` | `schema:Organization` |
| `shacl_artsdata_place.ttl` | `schema:Place` |
| `shacl_artsdata_person.ttl` | `schema:Person` |
| `shacl_artsdata_metadata.ttl` | entity metadata |

The tests are in [`tests/`](tests/README.md). These files are also merged into [`artsdata-schema.ttl`](../artsdata-schema.ttl) at the repo root.

## Dataset SHACL (external submissions)

The SHACL that validates the raw data providers send to the Artsdata Databus is a different set of rules for a different graph. It is not kept here. It is maintained in the artsdata-api repository, at `app/services/shacl/shacl_artsdata.ttl`, and is the default shapes graph for Databus SHACL reports.

- To browse the rules in use, see the [Artsdata SHACL validation rules](https://kg.artsdata.ca/query/show?sparql=https://raw.githubusercontent.com/artsdata-stewards/artsdata-actions/main/queries/artsdata_SHACL_validation_rules.sparql).
- For how SHACL reports work, see [SHACL Reports](../shacl_reports.md).

An older copy of that file (v4.8) used to be in this folder. It was removed because it had fallen behind artsdata-api.
