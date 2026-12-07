---
title: Reconcile with Wikidata
layout: architecture-doc
nav_order: 15
---

The [Reconcile with Wikidata](https://kg.artsdata.ca/en/mint/wikidata) tool allows registered Artsdata users to connect an existing Wikidata item with an Artsdata record.

Use this tool when a person, organization, or place already has a Wikidata item. You can:

- link the Wikidata item to an existing Artsdata ID;
- mint a new Artsdata ID when no matching record exists; and
- import selected information from Wikidata into Artsdata.

Reconciliation creates a validated connection between the Wikidata ID and the Artsdata ID. This helps Artsdata identify records that describe the same entity and prevents duplicate Artsdata IDs from being created.

## Before you begin

Sign in to Artsdata and have one of the following:

- the Wikidata URL for the entity;
- its Wikidata QID, such as `Q12345`; or
- its name, if you need to search for the Wikidata item.

It can also be helpful to open the Wikidata item in another browser tab. Review its description, `instance of` statements, location, official website, and other identifying information to make sure you select the correct entity.

> **Important:** Before minting a new Artsdata ID, carefully review every suggested Artsdata record. If one of the suggestions represents the same entity, link the records instead of creating a duplicate.

## Simple reconciliation

Use this workflow when the default Wikidata class and Artsdata type are correct.

1. Open the [Reconcile with Wikidata](https://kg.artsdata.ca/en/mint/wikidata) tool.

2. Select the general kind of entity you are reconciling:

   - **Person**
   - **Organization**
   - **Place**

3. Leave the default **Wikidata type** unchanged. The tool uses your selection to provide an appropriate Wikidata class for the search.

4. Enter the entity’s Wikidata URL, QID, or name.

5. Select **Search Wikidata**.

6. Review the Wikidata result and confirm that it represents the correct entity. Do not rely on the name alone. Check the description, entity type, location, website, and other available details.

7. Continue to the Artsdata results. The tool will search for existing Artsdata records that may represent the same entity.

8. Review the suggested Artsdata records and complete one of the following actions:

   - **If a matching Artsdata record exists:** select it and use the link action to connect the Wikidata ID with the existing Artsdata ID.
   - **If no matching Artsdata record exists:** select **Mint** to create a new Artsdata ID and import the entity from Wikidata.

9. Browse to the Artsdata record and verify the result. The Wikidata ID should appear as a validated external identifier.

## Advanced reconciliation

More complex cases may require you to change the Wikidata class, the Artsdata type, or both.

These settings serve different purposes:

- The **Wikidata class** limits or guides the search for an item in Wikidata.
- The **Artsdata type** determines how the entity is represented in Artsdata.

Changing one does not automatically correct the other.

### Manually change the Wikidata class

The interface displays the Wikidata class in the **Wikidata type** field. The default value is based on whether you selected Person, Organization, or Place.

Change this value when the correct Wikidata item does not appear because it uses a more specific or different `instance of` classification.

1. Select the appropriate general Artsdata category: Person, Organization, or Place.

2. Locate the **Wikidata type** field.

3. Remove or replace the default Wikidata class.

4. Enter the label or QID of the class used by the Wikidata item. When possible, use the class shown in the item’s `instance of` (`P31`) statement.

5. Select the exact class from the suggested results. Check its QID to avoid choosing another class with a similar label.

6. Search for the entity again.

7. Confirm that the returned Wikidata item represents the intended entity before continuing to the Artsdata matches.

For example, a performing group may use a specific Wikidata class such as a musical group or theatre company while still being represented as an **Organization** in Artsdata. A theatre building may use a specific Wikidata class while being represented as a **Place** in Artsdata.

Changing the class in the Reconcile with Wikidata tool does not edit the Wikidata item itself. If the item has an incorrect `instance of` statement, correct the Wikidata record or seek assistance before reconciling it.

### Manually change the Artsdata type

Change the Artsdata type when the correct Wikidata item has been selected but the proposed Artsdata type does not accurately describe what the item represents.

1. Review the selected Wikidata item and determine whether it represents a person, an organization, or a physical place.

2. Locate the proposed **Artsdata type**.

3. Select the correct Artsdata type:

   - **Person** for an individual;
   - **Organization** for a company, performing group, presenter, producer, or other organization; or
   - **Place** for a physical venue, building, or other location.

4. Review the suggested Artsdata matches again. Changing the type may change which existing records are considered possible matches.

5. Link the Wikidata item to the correct Artsdata record, or mint a new Artsdata ID if no match exists.

Changing the Artsdata type does not change the Wikidata class or edit the Wikidata item.

### Distinguish an organization from a place

Names alone can be misleading. A theatre, gallery, or cultural centre may refer to:

- an organization that presents or produces events;
- the physical venue where events take place; or
- two separate entities that share a name.

Check what the Wikidata item actually represents before selecting the Artsdata type. An organization and the building it operates should normally have separate identifiers. Do not link an organization item to an Artsdata Place record, or a place item to an Artsdata Organization record, simply because their names are identical.

If an apparent match has a conflicting type, stop and investigate before linking or minting.

## Refresh an Artsdata record from Wikidata

After an Artsdata ID and a Wikidata ID have been reconciled, information can be imported or refreshed from Wikidata.

1. Browse to the Artsdata record.

2. Select **Refresh**.

3. Select **Wikidata** as the source.

4. Wait while Artsdata retrieves the Wikidata information and calculates which statements could be added or removed.

5. Review the proposed changes.

6. Select **Update** to apply the approved information to the Artsdata record.

Retrieving information from Wikidata may take longer when its services are busy.

## Troubleshooting

- **The correct Wikidata item does not appear:** verify the QID, try searching with the exact QID, and check whether the Wikidata class needs to be changed.
- **A possible Artsdata duplicate appears:** open the suggested record and compare its identifying information. Link it if it represents the same entity.
- **The entity could be either an organization or a place:** determine whether the Wikidata item describes the institution or the physical venue before selecting the Artsdata type.
- **No suitable Artsdata type is available:** do not force the entity into an inaccurate type or mint a duplicate. Contact [Artsdata support](mailto:artsdata-support@capacoa.ca) for assistance.

## Video tutorial

[Open the video tutorial on YouTube](https://www.youtube.com/watch?v=WjuMRAZlzjo).
