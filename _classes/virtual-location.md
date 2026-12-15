---
class_name: VirtualLocation
layout: class-doc
nav_order: 12
title: VirtualLocation
---

## VirtualLocation in Artsdata

Use a `VirtualLocation` as the `location` of an online or hybrid event. An online event has one or more `VirtualLocation` entities and no `Place`; a hybrid event has one `Place` and one or more `VirtualLocation` entities. See the [location guidelines]({{ base }}/location.html#online-and-hybrid-events).

- `url` (recommended): the page where the audience can watch or join the event, such as the streaming or webinar page. A `VirtualLocation` without a `url` is accepted, but Artsdata reports a warning.
- `name` (optional): for example, the name of the streaming platform. Give at most one name per language.

When Artsdata mints or links the event, it keeps only the `@type`, `name` and `url` of each `VirtualLocation`. A `VirtualLocation` never gets its own Artsdata ID: it is stored as part of its event, with an IRI of the form `http://kg.artsdata.ca/genid/<hash>`, computed from its content. Identical virtual locations on different events share the same IRI.
