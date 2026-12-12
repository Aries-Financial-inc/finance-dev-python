# Predictions.Orders

## Overview

### Available Operations

* [list](#list) - List current prediction orders
* [place](#place) - Place prediction order
* [list_history](#list_history) - List prediction order history
* [list_mass_cancels](#list_mass_cancels) - List prediction mass cancels
* [mass_cancel](#mass_cancel) - Mass cancel prediction orders
* [get_mass_cancel](#get_mass_cancel) - Get prediction mass cancel
* [get_order](#get_order) - Get prediction order
* [replace](#replace) - Replace prediction order
* [cancel](#cancel) - Cancel prediction order

## list

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Returns the account's current orders, newest first, one page at a time: every order still open, however old (a GTC order), plus every order created or closed since the trading day rolled over at 17:00 America/Chicago. Older orders are read with List Prediction Order History.

### Example Usage

<!-- UsageSnippet language="python" operationID="listPredictionOrders" method="get" path="/v1/predictions/orders" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.list(account_id="ACCOUNT-0001", status="open", limit=50)

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                                                                                            | Type                                                                                                                                                                                 | Required                                                                                                                                                                             | Description                                                                                                                                                                          | Example                                                                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `account_id`                                                                                                                                                                         | *str*                                                                                                                                                                                | :heavy_check_mark:                                                                                                                                                                   | The account. Every order on it is covered, whoever placed it.                                                                                                                        | ACCOUNT-0001                                                                                                                                                                         |
| `status`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Comma-separated order states, or `open` for every state an order can still rest or execute in (`pending_new`, `new`, `partially_filled`, `unknown`). An unknown state returns `400`. | open                                                                                                                                                                                 |
| `placed_by`                                                                                                                                                                          | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Only orders this user placed.                                                                                                                                                        |                                                                                                                                                                                      |
| `symbol`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Only orders on this contract symbol.                                                                                                                                                 |                                                                                                                                                                                      |
| `limit`                                                                                                                                                                              | *Optional[int]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Orders per page. Values above 200 are clamped to 200. `0`, a negative value, or a non-integer returns `400`.                                                                         |                                                                                                                                                                                      |
| `cursor`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | `nextCursor` from the previous page.                                                                                                                                                 |                                                                                                                                                                                      |
| `retries`                                                                                                                                                                            | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                     | :heavy_minus_sign:                                                                                                                                                                   | Configuration to override the default retry behavior of the client.                                                                                                                  |                                                                                                                                                                                      |

### Response

**[models.ListPredictionOrdersResponse](../../models/listpredictionordersresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.PredOrdersErrorEnvelope     | 400                                | application/json                   |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## place

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Places a prediction-market order for the authenticated user. Returns `202` as soon as the order is on its way to the venue, normally in state `pending_new`. Read the venue's answer back with Get Prediction Order.

### Example Usage: flat_message

<!-- UsageSnippet language="python" operationID="placePredictionOrder" method="post" path="/v1/predictions/orders" example="flat_message" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.place(account_id="ACCOUNT-0001", order_type=models.OrderType.LIMIT, outcome=models.PredOrdersPlaceOrderRequestOutcome.YES, quantity="10", side=models.PredOrdersPlaceOrderRequestSide.BUY, symbol="HORC_1126_Republican", time_in_force=models.PredOrdersPlaceOrderRequestTimeInForce.DAY, idempotency_key="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", client_order_ref="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", price="0.54", stop_px="0.50")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: flat_with_codes

<!-- UsageSnippet language="python" operationID="placePredictionOrder" method="post" path="/v1/predictions/orders" example="flat_with_codes" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.place(account_id="ACCOUNT-0001", order_type=models.OrderType.LIMIT, outcome=models.PredOrdersPlaceOrderRequestOutcome.YES, quantity="10", side=models.PredOrdersPlaceOrderRequestSide.BUY, symbol="HORC_1126_Republican", time_in_force=models.PredOrdersPlaceOrderRequestTimeInForce.DAY, idempotency_key="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", client_order_ref="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", price="0.54", stop_px="0.50")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: nested_error_object

<!-- UsageSnippet language="python" operationID="placePredictionOrder" method="post" path="/v1/predictions/orders" example="nested_error_object" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.place(account_id="ACCOUNT-0001", order_type=models.OrderType.LIMIT, outcome=models.PredOrdersPlaceOrderRequestOutcome.YES, quantity="10", side=models.PredOrdersPlaceOrderRequestSide.BUY, symbol="HORC_1126_Republican", time_in_force=models.PredOrdersPlaceOrderRequestTimeInForce.DAY, idempotency_key="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", client_order_ref="7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11", price="0.54", stop_px="0.50")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                                                                                                                                                                         | Type                                                                                                                                                                                                                                                              | Required                                                                                                                                                                                                                                                          | Description                                                                                                                                                                                                                                                       | Example                                                                                                                                                                                                                                                           |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `account_id`                                                                                                                                                                                                                                                      | *str*                                                                                                                                                                                                                                                             | :heavy_check_mark:                                                                                                                                                                                                                                                | The account to place the order on.                                                                                                                                                                                                                                | ACCOUNT-0001                                                                                                                                                                                                                                                      |
| `order_type`                                                                                                                                                                                                                                                      | [models.OrderType](../../models/ordertype.md)                                                                                                                                                                                                                     | :heavy_check_mark:                                                                                                                                                                                                                                                | ForecastEx does not support `stop` or `market_to_limit` orders.                                                                                                                                                                                                   | limit                                                                                                                                                                                                                                                             |
| `outcome`                                                                                                                                                                                                                                                         | [models.PredOrdersPlaceOrderRequestOutcome](../../models/predordersplaceorderrequestoutcome.md)                                                                                                                                                                   | :heavy_check_mark:                                                                                                                                                                                                                                                | The binary outcome the order trades. It is never inferred from `side`.                                                                                                                                                                                            | YES                                                                                                                                                                                                                                                               |
| `quantity`                                                                                                                                                                                                                                                        | *str*                                                                                                                                                                                                                                                             | :heavy_check_mark:                                                                                                                                                                                                                                                | Number of contracts as an exact decimal string. Must be greater than zero.                                                                                                                                                                                        | 10                                                                                                                                                                                                                                                                |
| `side`                                                                                                                                                                                                                                                            | [models.PredOrdersPlaceOrderRequestSide](../../models/predordersplaceorderrequestside.md)                                                                                                                                                                         | :heavy_check_mark:                                                                                                                                                                                                                                                | N/A                                                                                                                                                                                                                                                               | buy                                                                                                                                                                                                                                                               |
| `symbol`                                                                                                                                                                                                                                                          | *str*                                                                                                                                                                                                                                                             | :heavy_check_mark:                                                                                                                                                                                                                                                | Prediction-market contract symbol, as returned by search or Get Event Contracts.                                                                                                                                                                                  | HORC_1126_Republican                                                                                                                                                                                                                                              |
| `time_in_force`                                                                                                                                                                                                                                                   | [models.PredOrdersPlaceOrderRequestTimeInForce](../../models/predordersplaceorderrequesttimeinforce.md)                                                                                                                                                           | :heavy_check_mark:                                                                                                                                                                                                                                                | N/A                                                                                                                                                                                                                                                               | day                                                                                                                                                                                                                                                               |
| `idempotency_key`                                                                                                                                                                                                                                                 | *Optional[str]*                                                                                                                                                                                                                                                   | :heavy_minus_sign:                                                                                                                                                                                                                                                | Makes a retry safe. A placement repeating a key you already used returns the order that key placed and places nothing new. The same key with different order terms returns `400` `INVALID_ORDER`. Without it, every request is a new order. Send it at most once. | 7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11                                                                                                                                                                                                                              |
| `client_order_ref`                                                                                                                                                                                                                                                | *Optional[str]*                                                                                                                                                                                                                                                   | :heavy_minus_sign:                                                                                                                                                                                                                                                | Your own reference for the order, unique per account. Reusing one returns `409` `CLIENT_ORDER_REF_IN_USE`; it is not a retry key. To retry safely, use the `Idempotency-Key` header.                                                                              | 7d1c8e0a-4b8f-4e3a-9f43-2a6b1d0c9e11                                                                                                                                                                                                                              |
| `expire_time`                                                                                                                                                                                                                                                     | [date](https://docs.python.org/3/library/datetime.html#date-objects)                                                                                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                                                                | Required when `timeInForce` is `gtd`.                                                                                                                                                                                                                             |                                                                                                                                                                                                                                                                   |
| `price`                                                                                                                                                                                                                                                           | *Optional[str]*                                                                                                                                                                                                                                                   | :heavy_minus_sign:                                                                                                                                                                                                                                                | Limit price as an exact decimal string. Required for `limit` and `stop_limit`.                                                                                                                                                                                    | 0.54                                                                                                                                                                                                                                                              |
| `stop_px`                                                                                                                                                                                                                                                         | *Optional[str]*                                                                                                                                                                                                                                                   | :heavy_minus_sign:                                                                                                                                                                                                                                                | Stop price as an exact decimal string. Required for `stop_limit`.                                                                                                                                                                                                 | 0.50                                                                                                                                                                                                                                                              |
| `retries`                                                                                                                                                                                                                                                         | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                                                | Configuration to override the default retry behavior of the client.                                                                                                                                                                                               |                                                                                                                                                                                                                                                                   |

### Response

**[models.PlacePredictionOrderResponse](../../models/placepredictionorderresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 400, 409, 429                      | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500, 503, 504                      | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## list_history

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Returns every order on the account, newest first, one page at a time, optionally bounded by creation time.

### Example Usage

<!-- UsageSnippet language="python" operationID="listPredictionOrderHistory" method="get" path="/v1/predictions/orders/history" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.list_history(account_id="ACCOUNT-0001", status="open", limit=50)

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                                                                                            | Type                                                                                                                                                                                 | Required                                                                                                                                                                             | Description                                                                                                                                                                          | Example                                                                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `account_id`                                                                                                                                                                         | *str*                                                                                                                                                                                | :heavy_check_mark:                                                                                                                                                                   | The account. Every order on it is covered, whoever placed it.                                                                                                                        | ACCOUNT-0001                                                                                                                                                                         |
| `status`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Comma-separated order states, or `open` for every state an order can still rest or execute in (`pending_new`, `new`, `partially_filled`, `unknown`). An unknown state returns `400`. | open                                                                                                                                                                                 |
| `placed_by`                                                                                                                                                                          | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Only orders this user placed.                                                                                                                                                        |                                                                                                                                                                                      |
| `symbol`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Only orders on this contract symbol.                                                                                                                                                 |                                                                                                                                                                                      |
| `limit`                                                                                                                                                                              | *Optional[int]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | Orders per page. Values above 200 are clamped to 200. `0`, a negative value, or a non-integer returns `400`.                                                                         |                                                                                                                                                                                      |
| `cursor`                                                                                                                                                                             | *Optional[str]*                                                                                                                                                                      | :heavy_minus_sign:                                                                                                                                                                   | `nextCursor` from the previous page.                                                                                                                                                 |                                                                                                                                                                                      |
| `from_`                                                                                                                                                                              | [date](https://docs.python.org/3/library/datetime.html#date-objects)                                                                                                                 | :heavy_minus_sign:                                                                                                                                                                   | Only orders created at or after this time (RFC 3339). Not RFC 3339 returns `400` `INVALID_FROM`.                                                                                     |                                                                                                                                                                                      |
| `to`                                                                                                                                                                                 | [date](https://docs.python.org/3/library/datetime.html#date-objects)                                                                                                                 | :heavy_minus_sign:                                                                                                                                                                   | Only orders created before this time (RFC 3339). Not RFC 3339 returns `400` `INVALID_TO`.                                                                                            |                                                                                                                                                                                      |
| `retries`                                                                                                                                                                            | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                     | :heavy_minus_sign:                                                                                                                                                                   | Configuration to override the default retry behavior of the client.                                                                                                                  |                                                                                                                                                                                      |

### Response

**[models.ListPredictionOrderHistoryResponse](../../models/listpredictionorderhistoryresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.PredOrdersErrorEnvelope     | 400                                | application/json                   |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## list_mass_cancels

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Returns the account's mass cancels, newest first, one page at a time.

### Example Usage

<!-- UsageSnippet language="python" operationID="listPredictionMassCancels" method="get" path="/v1/predictions/orders/mass-cancels" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.list_mass_cancels(account_id="ACCOUNT-0001", limit=50)

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         | Example                                                             |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `account_id`                                                        | *str*                                                               | :heavy_check_mark:                                                  | The account. Every order on it is covered, whoever placed it.       | ACCOUNT-0001                                                        |
| `limit`                                                             | *Optional[int]*                                                     | :heavy_minus_sign:                                                  | Mass cancels per page. Values above 200 are clamped to 200.         |                                                                     |
| `cursor`                                                            | *Optional[str]*                                                     | :heavy_minus_sign:                                                  | `nextCursor` from the previous page.                                |                                                                     |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |                                                                     |

### Response

**[models.ListPredictionMassCancelsResponse](../../models/listpredictionmasscancelsresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.PredOrdersErrorEnvelope     | 400                                | application/json                   |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## mass_cancel

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Cancels every working order on an account, or only those in one contract, in one request to the venue. Returns `202` with the request, normally `pending`. A `202` does not mean any order is canceled: each order the venue cancels arrives as an ordinary order update.

### Example Usage: flat_message

<!-- UsageSnippet language="python" operationID="massCancelPredictionOrders" method="post" path="/v1/predictions/orders/mass-cancels" example="flat_message" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.mass_cancel(account_id="ACCOUNT-0001", symbol="HORC_1126_Republican")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: flat_with_codes

<!-- UsageSnippet language="python" operationID="massCancelPredictionOrders" method="post" path="/v1/predictions/orders/mass-cancels" example="flat_with_codes" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.mass_cancel(account_id="ACCOUNT-0001", symbol="HORC_1126_Republican")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: nested_error_object

<!-- UsageSnippet language="python" operationID="massCancelPredictionOrders" method="post" path="/v1/predictions/orders/mass-cancels" example="nested_error_object" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.mass_cancel(account_id="ACCOUNT-0001", symbol="HORC_1126_Republican")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                 | Type                                                                                                      | Required                                                                                                  | Description                                                                                               | Example                                                                                                   |
| --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| `account_id`                                                                                              | *str*                                                                                                     | :heavy_check_mark:                                                                                        | The account whose working orders to cancel.                                                               | ACCOUNT-0001                                                                                              |
| `outcome`                                                                                                 | [Optional[models.PredOrdersMassCancelRequestOutcome]](../../models/predordersmasscancelrequestoutcome.md) | :heavy_minus_sign:                                                                                        | Cancel only this outcome's orders. Requires `symbol`.                                                     |                                                                                                           |
| `symbol`                                                                                                  | *Optional[str]*                                                                                           | :heavy_minus_sign:                                                                                        | Cancel only orders in this contract. Omit to cancel every working order on the account.                   | HORC_1126_Republican                                                                                      |
| `retries`                                                                                                 | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                          | :heavy_minus_sign:                                                                                        | Configuration to override the default retry behavior of the client.                                       |                                                                                                           |

### Response

**[models.MassCancelPredictionOrdersResponse](../../models/masscancelpredictionordersresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 400, 429                           | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500, 503, 504                      | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## get_mass_cancel

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Returns one mass cancel and the venue's answer to it. The orders it canceled carry its `massCancelId` in their events.

### Example Usage

<!-- UsageSnippet language="python" operationID="getPredictionMassCancel" method="get" path="/v1/predictions/orders/mass-cancels/{massCancelId}" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.get_mass_cancel(mass_cancel_id="97599149-c654-4879-ab4b-aaac771b2949", account_id="ACCOUNT-0001")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         | Example                                                             |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `mass_cancel_id`                                                    | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |                                                                     |
| `account_id`                                                        | *str*                                                               | :heavy_check_mark:                                                  | The account the mass cancel was sent for.                           | ACCOUNT-0001                                                        |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |                                                                     |

### Response

**[models.GetPredictionMassCancelResponse](../../models/getpredictionmasscancelresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 400, 404                           | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## get_order

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Returns one order on the account together with every fill against it and every step of its history.

### Example Usage

<!-- UsageSnippet language="python" operationID="getPredictionOrder" method="get" path="/v1/predictions/orders/{orderId}" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.get_order(order_id="26cc5dad-e417-4e9f-acfd-09d65e80b551", account_id="ACCOUNT-0001")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                               | Type                                                                    | Required                                                                | Description                                                             | Example                                                                 |
| ----------------------------------------------------------------------- | ----------------------------------------------------------------------- | ----------------------------------------------------------------------- | ----------------------------------------------------------------------- | ----------------------------------------------------------------------- |
| `order_id`                                                              | *str*                                                                   | :heavy_check_mark:                                                      | `orderId` returned by Place Prediction Order or List Prediction Orders. |                                                                         |
| `account_id`                                                            | *str*                                                                   | :heavy_check_mark:                                                      | The account the order is on.                                            | ACCOUNT-0001                                                            |
| `retries`                                                               | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)        | :heavy_minus_sign:                                                      | Configuration to override the default retry behavior of the client.     |                                                                         |

### Response

**[models.GetPredictionOrderResponse](../../models/getpredictionorderresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 404                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500                                | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## replace

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Amends a working order's terms. Returns `202` with the order and its amend outstanding (`pendingAction` `replace`). The order keeps its working terms until the venue confirms; if the venue refuses, they stay as they were and the reason is on the order.

### Example Usage: flat_message

<!-- UsageSnippet language="python" operationID="replacePredictionOrder" method="patch" path="/v1/predictions/orders/{orderId}" example="flat_message" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.replace(order_id="921c6861-f62f-49f2-9f94-5cc33496c5be", account_id="ACCOUNT-0001", price="0.45", quantity="20")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: flat_with_codes

<!-- UsageSnippet language="python" operationID="replacePredictionOrder" method="patch" path="/v1/predictions/orders/{orderId}" example="flat_with_codes" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.replace(order_id="47bb47c0-3414-4b7a-9d44-6ade2d5c0f4d", account_id="ACCOUNT-0001", price="0.45", quantity="20")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: nested_error_object

<!-- UsageSnippet language="python" operationID="replacePredictionOrder" method="patch" path="/v1/predictions/orders/{orderId}" example="nested_error_object" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.replace(order_id="ac743bd7-eca0-4de3-8850-ff3e84165bec", account_id="ACCOUNT-0001", price="0.45", quantity="20")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                                             | Type                                                                                                                  | Required                                                                                                              | Description                                                                                                           | Example                                                                                                               |
| --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| `order_id`                                                                                                            | *str*                                                                                                                 | :heavy_check_mark:                                                                                                    | `orderId` returned by Place Prediction Order or List Prediction Orders.                                               |                                                                                                                       |
| `account_id`                                                                                                          | *str*                                                                                                                 | :heavy_check_mark:                                                                                                    | The account the order is on.                                                                                          | ACCOUNT-0001                                                                                                          |
| `expire_time`                                                                                                         | [date](https://docs.python.org/3/library/datetime.html#date-objects)                                                  | :heavy_minus_sign:                                                                                                    | New expiry, for `gtd` orders.                                                                                         |                                                                                                                       |
| `price`                                                                                                               | *Optional[str]*                                                                                                       | :heavy_minus_sign:                                                                                                    | New limit price as an exact decimal string.                                                                           | 0.45                                                                                                                  |
| `quantity`                                                                                                            | *Optional[str]*                                                                                                       | :heavy_minus_sign:                                                                                                    | New total quantity as an exact decimal string. Must be greater than zero.                                             | 20                                                                                                                    |
| `stop_px`                                                                                                             | *Optional[str]*                                                                                                       | :heavy_minus_sign:                                                                                                    | New stop price as an exact decimal string, for an order that has not triggered.                                       |                                                                                                                       |
| `time_in_force`                                                                                                       | [Optional[models.PredOrdersReplaceOrderRequestTimeInForce]](../../models/predordersreplaceorderrequesttimeinforce.md) | :heavy_minus_sign:                                                                                                    | N/A                                                                                                                   |                                                                                                                       |
| `retries`                                                                                                             | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                      | :heavy_minus_sign:                                                                                                    | Configuration to override the default retry behavior of the client.                                                   |                                                                                                                       |

### Response

**[models.ReplacePredictionOrderResponse](../../models/replacepredictionorderresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 400, 404, 409, 429                 | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500, 503, 504                      | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |

## cancel

**Closed beta.** Available only to accounts enrolled in the prediction-market orders closed beta. Cancels a working order in full; the venue has no partial cancel. Returns `202` with the order and its cancel outstanding (`pendingAction` `cancel`). Whether the venue canceled it arrives as an order update.

### Example Usage: flat_message

<!-- UsageSnippet language="python" operationID="cancelPredictionOrder" method="post" path="/v1/predictions/orders/{orderId}/cancel" example="flat_message" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.cancel(order_id="b96f4fb8-14e1-472d-8996-8ad676e6baed", account_id="ACCOUNT-0001")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: flat_with_codes

<!-- UsageSnippet language="python" operationID="cancelPredictionOrder" method="post" path="/v1/predictions/orders/{orderId}/cancel" example="flat_with_codes" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.cancel(order_id="bbc50f07-2a0f-411a-b275-427d01e5593e", account_id="ACCOUNT-0001")

    assert res.object is not None

    # Handle response
    print(res.object)

```
### Example Usage: nested_error_object

<!-- UsageSnippet language="python" operationID="cancelPredictionOrder" method="post" path="/v1/predictions/orders/{orderId}/cancel" example="nested_error_object" -->
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.predictions.orders.cancel(order_id="28fa94ca-8efa-47cc-b2c2-c77b0901c7c8", account_id="ACCOUNT-0001")

    assert res.object is not None

    # Handle response
    print(res.object)

```

### Parameters

| Parameter                                                                                | Type                                                                                     | Required                                                                                 | Description                                                                              | Example                                                                                  |
| ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| `order_id`                                                                               | *str*                                                                                    | :heavy_check_mark:                                                                       | `orderId` returned by Place Prediction Order or List Prediction Orders.                  |                                                                                          |
| `account_id`                                                                             | *str*                                                                                    | :heavy_check_mark:                                                                       | The account the order is on. Requests act on the account; you are recorded as who asked. | ACCOUNT-0001                                                                             |
| `retries`                                                                                | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                         | :heavy_minus_sign:                                                                       | Configuration to override the default retry behavior of the client.                      |                                                                                          |

### Response

**[models.CancelPredictionOrderResponse](../../models/cancelpredictionorderresponse.md)**

### Errors

| Error Type                         | Status Code                        | Content Type                       |
| ---------------------------------- | ---------------------------------- | ---------------------------------- |
| errors.ErrorResponse               | 401                                | application/json                   |
| errors.AuthenticationErrorEnvelope | 401                                | application/json                   |
| errors.PredOrdersErrorEnvelope     | 400, 404, 409, 429                 | application/json                   |
| errors.PredOrdersErrorEnvelope     | 500, 503, 504                      | application/json                   |
| errors.APIError                    | 4XX, 5XX                           | \*/\*                              |