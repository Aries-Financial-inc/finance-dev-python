# Watchlist

## Overview

### Available Operations

* [delete](#delete) - Delete Watchlist

## delete

Delete one of the user's watchlists by its numeric ID.

**Important — last-watchlist rule:** If this is the user's *only remaining* watchlist, the server does not actually delete it. Instead it **resets it to a default empty state** (name set to `"Default"`, `symbols` cleared) so the user always has at least one watchlist available in the UI.

**Tip:** The response body returns the affected watchlist — whether it was actually deleted or reset — so you can update your local store without making a follow-up GET request. Compare `name` and `symbols` in the response to decide whether to render the 'reset to default' state.

### Example Usage: deleted

<!-- UsageSnippet language="python" operationID="deleteConfigWatchlistById" method="delete" path="/v1/config/watchlist/{watchlist_id}" example="deleted" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.watchlist.delete(watchlist_id=12345)

    assert res.watchlist is not None

    # Handle response
    print(res.watchlist)

```
### Example Usage: resetToDefault

<!-- UsageSnippet language="python" operationID="deleteConfigWatchlistById" method="delete" path="/v1/config/watchlist/{watchlist_id}" example="resetToDefault" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.watchlist.delete(watchlist_id=12345)

    assert res.watchlist is not None

    # Handle response
    print(res.watchlist)

```

### Parameters

| Parameter                                                                                                                                           | Type                                                                                                                                                | Required                                                                                                                                            | Description                                                                                                                                         | Example                                                                                                                                             |
| --------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| `watchlist_id`                                                                                                                                      | *int*                                                                                                                                               | :heavy_check_mark:                                                                                                                                  | The numeric ID of the watchlist to delete. You can get this from a previous list/create/update response (the `id` field in the returned watchlist). | 12345                                                                                                                                               |
| `retries`                                                                                                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                    | :heavy_minus_sign:                                                                                                                                  | Configuration to override the default retry behavior of the client.                                                                                 |                                                                                                                                                     |

### Response

**[models.DeleteConfigWatchlistByIDResponse](../../models/deleteconfigwatchlistbyidresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.AuthenticationErrorEnvelope | 400                                | application/json                   |
| errors.ErrorResponse               | 400                                | application/json                   |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.ErrorResponse               | 403                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 403                                | application/json                   |
| errors.ErrorResponse               | 404                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 404                                | application/json                   |
| errors.ErrorResponse               | 500                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |