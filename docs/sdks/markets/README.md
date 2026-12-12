# Predictions.Markets

## Overview

### Available Operations

* [get_base_event](#get_base_event) - Get a base event with its events and each event's contracts
* [list_categories](#list_categories) - List prediction market categories
* [get_election_map](#get_election_map) - Get every race of an election cycle with its candidates' prices
* [get_event_contracts](#get_event_contracts) - Get an event and all contracts under it
* [search](#search) - Search contracts, events or base events

## get_base_event

Get a base event with its events and each event's contracts

### Example Usage

<!-- UsageSnippet language="python" operationID="getBaseEvent" method="get" path="/v1/predictions/base-events/{baseEventId}" -->
```python
from finance_dev import FinanceDev


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.get_base_event(base_event_id="UNR")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         | Example                                                             |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `base_event_id`                                                     | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 | UNR                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |                                                                     |

### Response

**[models.GetBaseEventResponse](../../models/getbaseeventresponse.md)**

### Errors

| Error Type           | Status Code          | Content Type         |
| -------------------- | -------------------- | -------------------- |
| errors.ErrorEnvelope | 400, 404             | application/json     |
| errors.ErrorEnvelope | 500                  | application/json     |
| errors.APIError      | 4XX, 5XX             | \*/\*                |

## list_categories

The category tree of every category with at least one ACTIVE contract, so each one finds something when passed to search as category. Each level is ordered by name. Read from the search index, which trails the catalogue by seconds.

### Example Usage

<!-- UsageSnippet language="python" operationID="listCategories" method="get" path="/v1/predictions/categories" -->
```python
from finance_dev import FinanceDev


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.list_categories()

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.ListCategoriesResponse](../../models/listcategoriesresponse.md)**

### Errors

| Error Type           | Status Code          | Content Type         |
| -------------------- | -------------------- | -------------------- |
| errors.ErrorEnvelope | 502                  | application/json     |
| errors.APIError      | 4XX, 5XX             | \*/\*                |

## get_election_map

Every Senate, House and governor race of the cycle in all 50 states, with each candidate's latest price and 24-hour change, plus the House-control, Senate-majority and balance-of-power markets, in one response. Built for an election map: poll it with `If-None-Match`.

### Example Usage

<!-- UsageSnippet language="python" operationID="getElectionMap" method="get" path="/v1/predictions/elections/{cycle}/states" -->
```python
from finance_dev import FinanceDev


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.get_election_map(cycle=2026, state="TX", office="senate,house", race_type="general,special", include_resolved=True, include_non_front_runners=False)

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                                                                                | Type                                                                                                                                                                     | Required                                                                                                                                                                 | Description                                                                                                                                                              | Example                                                                                                                                                                  |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `cycle`                                                                                                                                                                  | *int*                                                                                                                                                                    | :heavy_check_mark:                                                                                                                                                       | Election year. `2026` is the only cycle served.                                                                                                                          | 2026                                                                                                                                                                     |
| `state`                                                                                                                                                                  | *Optional[str]*                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                       | Two-letter code of one of the 50 states. Returns that state only.                                                                                                        | TX                                                                                                                                                                       |
| `office`                                                                                                                                                                 | *Optional[str]*                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                       | Comma-separated: `senate`, `governor`, `house`. Default: all.                                                                                                            | senate,house                                                                                                                                                             |
| `race_type`                                                                                                                                                              | *Optional[str]*                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                       | Comma-separated: `general`, `special`, `primary_d`, `primary_r`, `primary_open`, `runoff`. Default: all.                                                                 | general,special                                                                                                                                                          |
| `include_resolved`                                                                                                                                                       | *Optional[bool]*                                                                                                                                                         | :heavy_minus_sign:                                                                                                                                                       | `false` leaves out races the venue has settled.                                                                                                                          |                                                                                                                                                                          |
| `include_non_front_runners`                                                                                                                                              | *Optional[bool]*                                                                                                                                                         | :heavy_minus_sign:                                                                                                                                                       | `true` also returns candidates the venue marks as no longer in the race (`frontRunner: false`), such as primary losers. `leader` is computed from the outcomes returned. |                                                                                                                                                                          |
| `if_none_match`                                                                                                                                                          | *Optional[str]*                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                       | The `ETag` of a previous response. Answers `304` while the map is unchanged.                                                                                             |                                                                                                                                                                          |
| `retries`                                                                                                                                                                | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                         | :heavy_minus_sign:                                                                                                                                                       | Configuration to override the default retry behavior of the client.                                                                                                      |                                                                                                                                                                          |

### Response

**[models.GetElectionMapResponse](../../models/getelectionmapresponse.md)**

### Errors

| Error Type           | Status Code          | Content Type         |
| -------------------- | -------------------- | -------------------- |
| errors.ErrorEnvelope | 400, 404             | application/json     |
| errors.ErrorEnvelope | 500                  | application/json     |
| errors.APIError      | 4XX, 5XX             | \*/\*                |

## get_event_contracts

Get an event and all contracts under it

### Example Usage

<!-- UsageSnippet language="python" operationID="getEventContracts" method="get" path="/v1/predictions/events/{eventId}/contracts" -->
```python
from finance_dev import FinanceDev


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.get_event_contracts(event_id="HORC_1126")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         | Example                                                             |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `event_id`                                                          | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 | HORC_1126                                                           |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |                                                                     |

### Response

**[models.GetEventContractsResponse](../../models/geteventcontractsresponse.md)**

### Errors

| Error Type           | Status Code          | Content Type         |
| -------------------- | -------------------- | -------------------- |
| errors.ErrorEnvelope | 400, 404             | application/json     |
| errors.ErrorEnvelope | 500                  | application/json     |
| errors.APIError      | 4XX, 5XX             | \*/\*                |

## search

Full-text search over one index of event contracts. Filters always apply to contracts, so with type=events or type=base-events an event or base event is found through its matching contracts: one with none (for example, only DELETED contracts under the default state) is not returned. Contracts under the venue's Conditional category are never returned. The index trails the catalogue by seconds. sortBy picks the order. With `none`, the default, a q match comes first, then symbol ascending, at every level. With `openInterest`, results are ordered by open interest, as of the venue's last daily prices file, each type by its own: type=contracts by the contract's, type=events by the event's total and type=base-events by the base event's total, then each hit's contracts by their own, ties broken by symbol. With q, relevance comes first and open interest breaks ties. Anything the file did not name comes last.

### Example Usage: base-events

<!-- UsageSnippet language="python" operationID="search" method="get" path="/v1/predictions/search" example="base-events" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.search(type_=models.SearchType.CONTRACTS, q="unemployment june", state="ACTIVE", base_event_id="UNR", event_id="UNR_0822", category="Elections > United States House", sort_by=models.SortBy.NONE, page=1, per_page=20, contracts_per_hit=2)

    while res is not None:
        # Handle items

        res = res.next()

```
### Example Usage: contracts

<!-- UsageSnippet language="python" operationID="search" method="get" path="/v1/predictions/search" example="contracts" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.search(type_=models.SearchType.CONTRACTS, q="unemployment june", state="ACTIVE", base_event_id="UNR", event_id="UNR_0822", category="Elections > United States House", sort_by=models.SortBy.NONE, page=1, per_page=20, contracts_per_hit=2)

    while res is not None:
        # Handle items

        res = res.next()

```
### Example Usage: events

<!-- UsageSnippet language="python" operationID="search" method="get" path="/v1/predictions/search" example="events" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev() as fd_client:

    res = fd_client.predictions.markets.search(type_=models.SearchType.CONTRACTS, q="unemployment june", state="ACTIVE", base_event_id="UNR", event_id="UNR_0822", category="Elections > United States House", sort_by=models.SortBy.NONE, page=1, per_page=20, contracts_per_hit=2)

    while res is not None:
        # Handle items

        res = res.next()

```

### Parameters

| Parameter                                                                                                                                                                                                                                                                                                                        | Type                                                                                                                                                                                                                                                                                                                             | Required                                                                                                                                                                                                                                                                                                                         | Description                                                                                                                                                                                                                                                                                                                      | Example                                                                                                                                                                                                                                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `type`                                                                                                                                                                                                                                                                                                                           | [Optional[models.SearchType]](../../models/searchtype.md)                                                                                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Level hits come back at. `contracts` (default) returns matching contracts; `events` returns one hit per event and `base-events` one per base event, each with its own fields, a count of matching contracts and the first contractsPerHit of them in the sortBy order. Echoed in the response.                                   |                                                                                                                                                                                                                                                                                                                                  |
| `q`                                                                                                                                                                                                                                                                                                                              | *Optional[str]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Full-text query over symbols, questions, event names and base-event specifications. Symbols split on _, - and . so `BPM 0822` finds `BPM_0822_1750`. Omit to browse, in the sortBy order.                                                                                                                                        | unemployment june                                                                                                                                                                                                                                                                                                                |
| `state`                                                                                                                                                                                                                                                                                                                          | *Optional[str]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Contract state. Omitted means ACTIVE; `*` matches every state, including DELETED.                                                                                                                                                                                                                                                | ACTIVE                                                                                                                                                                                                                                                                                                                           |
| `base_event_id`                                                                                                                                                                                                                                                                                                                  | *Optional[str]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Only contracts under this base event.                                                                                                                                                                                                                                                                                            | UNR                                                                                                                                                                                                                                                                                                                              |
| `event_id`                                                                                                                                                                                                                                                                                                                       | *Optional[str]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Only contracts under this event.                                                                                                                                                                                                                                                                                                 | UNR_0822                                                                                                                                                                                                                                                                                                                         |
| `category`                                                                                                                                                                                                                                                                                                                       | *Optional[str]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Only contracts in this category or any category under it. Takes a `path` from List Categories, URL-encoded. A bare level name such as `United States` matches nothing, because level names repeat under different parents.                                                                                                       | Elections > United States House                                                                                                                                                                                                                                                                                                  |
| `tradable`                                                                                                                                                                                                                                                                                                                       | *Optional[bool]*                                                                                                                                                                                                                                                                                                                 | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Only tradable (true) or non-tradable (false) contracts.                                                                                                                                                                                                                                                                          |                                                                                                                                                                                                                                                                                                                                  |
| `sort_by`                                                                                                                                                                                                                                                                                                                        | [Optional[models.SortBy]](../../models/sortby.md)                                                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Result order. `none` (default): a q match first, then symbol ascending, at every level, so pages are stable. `openInterest`: by open interest from the venue's last daily prices file, each type by its own total, with a q match first; contracts with no open interest come last. Any other value returns 400 INVALID_SORT_BY. |                                                                                                                                                                                                                                                                                                                                  |
| `page`                                                                                                                                                                                                                                                                                                                           | *Optional[int]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | 1-based page number; 0 or omitted means 1.                                                                                                                                                                                                                                                                                       | 1                                                                                                                                                                                                                                                                                                                                |
| `per_page`                                                                                                                                                                                                                                                                                                                       | *Optional[int]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Hits per page, counting whatever type returns; 0 or omitted means 20, values above 100 are clamped to 100.                                                                                                                                                                                                                       | 20                                                                                                                                                                                                                                                                                                                               |
| `contracts_per_hit`                                                                                                                                                                                                                                                                                                              | *Optional[int]*                                                                                                                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | With type=events or type=base-events, how many of each hit's matching contracts to return in contracts, in the sortBy order. 0 or omitted means 2; values above 10 are clamped to 10. A negative or non-integer value returns 400 INVALID_CONTRACTS_PER_HIT. Ignored by type=contracts.                                          | 2                                                                                                                                                                                                                                                                                                                                |
| `retries`                                                                                                                                                                                                                                                                                                                        | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                                                                                                                                                                 | :heavy_minus_sign:                                                                                                                                                                                                                                                                                                               | Configuration to override the default retry behavior of the client.                                                                                                                                                                                                                                                              |                                                                                                                                                                                                                                                                                                                                  |

### Response

**[models.SearchResponse](../../models/searchresponse.md)**

### Errors

| Error Type           | Status Code          | Content Type         |
| -------------------- | -------------------- | -------------------- |
| errors.ErrorEnvelope | 400                  | application/json     |
| errors.ErrorEnvelope | 502                  | application/json     |
| errors.APIError      | 4XX, 5XX             | \*/\*                |