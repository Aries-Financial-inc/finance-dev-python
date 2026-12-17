# Finance.dev Python SDK

Official Python SDK for the Aries API (Finance.dev): trade stocks, ETFs, options and prediction markets, with real-time market data and WebSockets. Docs: [finance.dev/sdks/python](https://finance.dev/sdks/python/overview)

<!-- Start Summary [summary] -->
## Summary

Aries API: Brokerage API for developers and AI agents. Trade stocks, ETFs, options and prediction markets, with real-time market data, research data and a hosted MCP server.

Documentation: [finance.dev](https://finance.dev). Authentication: [OAuth2 guide](https://finance.dev/api-reference/oauth2/guide).
<!-- End Summary [summary] -->

<!-- Start Table of Contents [toc] -->
## Table of Contents
<!-- $toc-max-depth=2 -->
* [Finance.dev Python SDK](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#financedev-python-sdk)
  * [SDK Installation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#sdk-installation)
  * [IDE Support](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#ide-support)
  * [SDK Example Usage](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#sdk-example-usage)
  * [Authentication](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#authentication)
  * [Available Resources and Operations](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#available-resources-and-operations)
  * [Pagination](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#pagination)
  * [Retries](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#retries)
  * [Error Handling](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#error-handling)
  * [Server Selection](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#server-selection)
  * [Custom HTTP Client](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#custom-http-client)
  * [Resource Management](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#resource-management)
  * [Debugging](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#debugging)
* [WebSocket streaming](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#websocket-streaming)
* [Development](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#development)
  * [Maturity](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#maturity)
  * [Contributions](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#contributions)

<!-- End Table of Contents [toc] -->

<!-- Start SDK Installation [installation] -->
## SDK Installation

> [!NOTE]
> **Python version upgrade policy**
>
> Once a Python version reaches its [official end of life date](https://devguide.python.org/versions/), a 3-month grace period is provided for users to upgrade. Following this grace period, the minimum python version supported in the SDK will be updated.

The SDK can be installed with *uv*, *pip*, or *poetry* package managers.

### uv

*uv* is a fast Python package installer and resolver, designed as a drop-in replacement for pip and pip-tools. It's recommended for its speed and modern Python tooling capabilities.

```bash
uv add finance_dev
```

### PIP

*PIP* is the default package installer for Python, enabling easy installation and management of packages from PyPI via the command line.

```bash
pip install finance_dev
```

### Poetry

*Poetry* is a modern tool that simplifies dependency management and package publishing by using a single `pyproject.toml` file to handle project metadata and dependencies.

```bash
poetry add finance_dev
```

### Shell and script usage with `uv`

You can use this SDK in a Python shell with [uv](https://docs.astral.sh/uv/) and the `uvx` command that comes with it like so:

```shell
uvx --from finance_dev python
```

It's also possible to write a standalone Python script without needing to set up a whole project like so:

```python
#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = [
#     "finance_dev",
# ]
# ///

from finance_dev import FinanceDev

sdk = FinanceDev(
  # SDK arguments
)

# Rest of script here...
```

Once that is saved to a file, you can run it with `uv run script.py` where
`script.py` can be replaced with the actual file name.
<!-- End SDK Installation [installation] -->

<!-- Start IDE Support [idesupport] -->
## IDE Support

### PyCharm

Generally, the SDK will work well with most IDEs out of the box. However, when using PyCharm, you can enjoy much better integration with Pydantic by installing an additional plugin.

- [PyCharm Pydantic Plugin](https://docs.pydantic.dev/latest/integrations/pycharm/)
<!-- End IDE Support [idesupport] -->

<!-- Start SDK Example Usage [usage] -->
## SDK Example Usage

### Example

```python
# Synchronous Example
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001")

    assert res.get_positions_response is not None

    # Handle response
    print(res.get_positions_response)
```

</br>

The same SDK client can also be used to make asynchronous requests by importing asyncio.

```python
# Asynchronous Example
import asyncio
from finance_dev import FinanceDev, models

async def main():

    async with FinanceDev(
        security=models.Security(
            client_id="<YOUR_CLIENT_ID_HERE>",
            client_secret="<YOUR_CLIENT_SECRET_HERE>",
        ),
    ) as fd_client:

        res = await fd_client.accounts.get_positions_async(id="TEST-ACCOUNT-001")

        assert res.get_positions_response is not None

        # Handle response
        print(res.get_positions_response)

asyncio.run(main())
```
<!-- End SDK Example Usage [usage] -->

<!-- Start Authentication [security] -->
## Authentication

### Per-Client Security Schemes

This SDK supports the following security scheme globally:

| Name                                            | Type   | Scheme                         |
| ----------------------------------------------- | ------ | ------------------------------ |
| `client_id`<br/>`client_secret`<br/>`token_url` | oauth2 | OAuth2 Client Credentials Flow |

You can set the security parameters through the `security` optional parameter when initializing the SDK client instance. For example:
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001")

    assert res.get_positions_response is not None

    # Handle response
    print(res.get_positions_response)

```
<!-- End Authentication [security] -->

<!-- Start Available Resources and Operations [operations] -->
## Available Resources and Operations

<details open>
<summary>Available methods</summary>

### [Accounts](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/accounts/README.md)

* [get_positions](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/accounts/README.md#get_positions) - Get Account Positions
* [get_balance](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/accounts/README.md#get_balance) - Get Account Balance
* [get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/accounts/README.md#get) - Get User Accounts

### [AlternativeData](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md)

* [get_bank_branches](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_bank_branches) - Get Bank Branch
* [get_congressional_trading](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_congressional_trading) - Get Congressional Trading
* [get_covid19_us](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_covid19_us) - Get COVID-19 US
* [get_earnings_call_live](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_earnings_call_live) - Get Earnings Call Live
* [get_earnings_quality_score](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_earnings_quality_score) - Get Earnings Quality Score
* [get_company_esg](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_company_esg) - Get Company ESG
* [get_fda_advisory](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_fda_advisory) - Get FDA Advisory Committee Calendar
* [get_historical_esg](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_historical_esg) - Get Historical ESG
* [get_investment_theme](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_investment_theme) - Get Investment Theme
* [get_lobbying](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_lobbying) - Get Lobbying
* [get_presentation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_presentation) - Get Company Presentation
* [get_social_sentiment](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_social_sentiment) - Get Social Sentiment
* [get_supply_chain](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_supply_chain) - Get Supply Chain
* [get_transcripts](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_transcripts) - Get Transcript by ID
* [list_transcripts](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#list_transcripts) - Get Transcripts List
* [get_usa_spending](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_usa_spending) - Get USA Spending
* [get_uspto_patents](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_uspto_patents) - Get USPTO Patent
* [get_visa_applications](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/alternativedata/README.md#get_visa_applications) - Get Visa Application (H1-B)

### [Analytics](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md)

* [get_insights](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_insights) - Get Analyst Insights
* [get_market_breadth](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_market_breadth) - Get Market Breadth
* [get_net_inflow](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_net_inflow) - Get Net Inflow
* [get_ratings](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_ratings) - Get Analyst Ratings
* [get_sector_tickers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_sector_tickers) - Get Sector Tickers
* [get_sector_wise_change](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_sector_wise_change) - Get Sector-wise Change
* [get_top_gainers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_top_gainers) - Get Top Gaining Stocks
* [get_top_losers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_top_losers) - Get Top Losing Stocks
* [get_top_active](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_top_active) - Get Most Active Stocks
* [get_options_etfs_top_volume](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_options_etfs_top_volume) - Get Top ETF Options by Volume
* [get_options_stocks_top_gainers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_options_stocks_top_gainers) - Get Top Stock Options by Gains
* [get_top_volume_options](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#get_top_volume_options) - Get Top Stock Options by Volume
* [screen_stocks](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/analytics/README.md#screen_stocks) - Stock Screener

### [Calendar](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md)

* [get_conference_calls](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md#get_conference_calls) - Get Conference Calls
* [get_earnings](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md#get_earnings) - Get Earnings Calendar
* [get_economics](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md#get_economics) - Get Economics Calendar
* [get_historical](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md#get_historical) - Get Historical Economic Data
* [get_mergers_and_acquisitions](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/calendar/README.md#get_mergers_and_acquisitions) - Get Mergers & Acquisitions

### [Chart](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md)

* [get_config](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_config) - Get Chart Configuration
* [get_history](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_history) - Get Historical Chart Data
* [get_quotes](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_quotes) - Get Real-Time Quotes
* [search](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#search) - Search Symbols
* [get_symbol_info](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_symbol_info) - Get Symbol Information
* [get_tick_based](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_tick_based) - Get Tick-Based Chart Data
* [get_time](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/chart/README.md#get_time) - Get Server Time

### [Company](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/company/README.md)

* [get_executives](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/company/README.md#get_executives) - Get Company Executives
* [get_metrics](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/company/README.md#get_metrics) - Get Company Financial Metrics
* [get_peers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/company/README.md#get_peers) - Get Company Peers
* [get_profile](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/company/README.md#get_profile) - Get Company Profile

### [CorporateActions](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md)

* [get_dividends](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md#get_dividends) - Get Dividend History
* [get_ipo_calendar](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md#get_ipo_calendar) - Get IPO Calendar
* [get_spinoffs](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md#get_spinoffs) - Get Corporate Spinoffs
* [get_tender_offers](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md#get_tender_offers) - Get Tender Offers
* [get_splits](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/corporateactions/README.md#get_splits) - Get Stock Split History

### [Economy](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/economy/README.md)

* [get_inflation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/economy/README.md#get_inflation) - Get Latest Inflation Data
* [get_inflation_expectations](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/economy/README.md#get_inflation_expectations) - Get Latest Inflation Expectations
* [get_treasury_yields](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/economy/README.md#get_treasury_yields) - Get Latest Treasury Yields

### [Estimates](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md)

* [get_earnings_surprises](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_earnings_surprises) - Get Earnings Surprises
* [get_ebit](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_ebit) - Get EBIT Estimates
* [get_ebitda](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_ebitda) - Get EBITDA Estimates
* [get_eps](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_eps) - Get EPS Estimates
* [get_price_target](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_price_target) - Get Analyst Price Targets
* [get_revenue](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_revenue) - Get Revenue Estimates
* [get_upgrades_downgrades](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/estimates/README.md#get_upgrades_downgrades) - Get Analyst Upgrades & Downgrades

### [Etf](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/etf/README.md)

* [get_country_allocation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/etf/README.md#get_country_allocation) - Get ETF Country Allocation
* [get_holdings](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/etf/README.md#get_holdings) - Get ETF Holdings
* [get_profile](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/etf/README.md#get_profile) - Get ETF Profile
* [get_sector_allocation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/etf/README.md#get_sector_allocation) - Get ETF Sector Allocation

### [Filings](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/filings/README.md)

* [get_sec](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/filings/README.md#get_sec) - Get SEC Filings
* [get_similarity_index](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/filings/README.md#get_similarity_index) - Get Filings Similarity Index

### [Financials](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md)

* [get_cash_flow_statements](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_cash_flow_statements) - Get Cash Flow Statements
* [get_income_statements](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_income_statements) - Get Income Statements
* [get_ratios](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_ratios) - Get Financial Ratios
* [get_reported](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_reported) - Get Reported Financials
* [get_revenue_breakdown](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_revenue_breakdown) - Get Revenue Breakdown
* [get_short_interest](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_short_interest) - Get Short Interest Data
* [get_short_volume](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_short_volume) - Get Short Volume Data
* [get_statements](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/financials/README.md#get_statements) - Get Financial Statements

### [Indices](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md)

* [get_bar](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#get_bar) - Get Index Bar Data
* [get_bars](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#get_bars) - Get Index Bars Data
* [list_by_group](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#list_by_group) - Get Indices By Group
* [get_chart_bars](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#get_chart_bars) - Get Index Chart Data
* [get_groups](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#get_groups) - Get Index Groups
* [list](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#list) - Get Index List
* [get_realtime_values](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#get_realtime_values) - Get Realtime Indices Values
* [search](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/indices/README.md#search) - Search Indices

### [Logos](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/logos/README.md)

* [search](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/logos/README.md#search) - Search Company Logos
* [sync](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/logos/README.md#sync) - Sync Company Logos

### [Market](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md)

* [get_etb_list](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#get_etb_list) - Get Easy-to-Borrow List
* [search_etb_symbols](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#search_etb_symbols) - Search Easy-to-Borrow Symbols
* [get_holidays](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#get_holidays) - Get Market Holidays
* [get_status](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#get_status) - Get Market Status
* [get_equity_details](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#get_equity_details) - Get equity details
* [get_option_details](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#get_option_details) - Get option details
* [search](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/market/README.md#search) - Search Symbols

### [News](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/newssdk/README.md)

* [get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/newssdk/README.md#get) - Get Market News
* [get_sentiment](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/newssdk/README.md#get_sentiment) - Get News Sentiment
* [get_by_id](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/newssdk/README.md#get_by_id) - Get News by ID

### [Options](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md)

* [get_activity](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_activity) - Get Options Activity
* [get_last_trade](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_last_trade) - Get Options Last Trade
* [get_open_close](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_open_close) - Get Option Open/Close Data
* [get_previous_day](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_previous_day) - Get Previous Day Option Data
* [get_quotes](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_quotes) - Get Options Quotes
* [get_chain_snapshot](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_chain_snapshot) - Get option chain snapshot
* [get_contract_snapshot](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_contract_snapshot) - Get option contract snapshot
* [get_trades](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_trades) - Get Options Trades
* [get_unusual_activity](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#get_unusual_activity) - Get Options Unusual Activity by Symbol
* [list_contracts](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#list_contracts) - Get Options Contract Symbols
* [list_expiry_dates](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/options/README.md#list_expiry_dates) - Get Options Expiry Dates

### [Orders](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md)

* [place](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#place) - Place an order
* [cancel](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#cancel) - Cancel an order
* [preview](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#preview) - Preview order
* [replace](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#replace) - Replace an order
* [list_active](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#list_active) - List active orders (v2)
* [list_history](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#list_history) - List order history (v2)
* [place_advanced_order](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/orders/README.md#place_advanced_order) - Place an advanced order

### [Ownership](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md)

* [get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md#get) - Get Institutional Ownership
* [get_institutional_portfolio](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md#get_institutional_portfolio) - Get Institutional Portfolio
* [get_data](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md#get_data) - Get Company Ownership Data
* [get_fund](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md#get_fund) - Get Fund Ownership Data
* [get_insider_transactions](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/ownership/README.md#get_insider_transactions) - Get Insider Transactions

### [Predictions.History](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/history/README.md)

* [get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/history/README.md#get) - Get historical ticks for a single symbol
* [batch_get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/history/README.md#batch_get) - Batch historical ticks for up to 5 symbols

### [Predictions.Markets](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md)

* [get_base_event](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md#get_base_event) - Get a base event with its events and each event's contracts
* [list_categories](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md#list_categories) - List prediction market categories
* [get_election_map](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md#get_election_map) - Get every race of an election cycle with its candidates' prices
* [get_event_contracts](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md#get_event_contracts) - Get an event and all contracts under it
* [search](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/markets/README.md#search) - Search contracts, events or base events

### [Predictions.Orders](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md)

* [list](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#list) - List current prediction orders
* [place](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#place) - Place prediction order
* [list_history](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#list_history) - List prediction order history
* [list_mass_cancels](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#list_mass_cancels) - List prediction mass cancels
* [mass_cancel](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#mass_cancel) - Mass cancel prediction orders
* [get_mass_cancel](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#get_mass_cancel) - Get prediction mass cancel
* [get_order](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#get_order) - Get prediction order
* [replace](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#replace) - Replace prediction order
* [cancel](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/predictionsorders/README.md#cancel) - Cancel prediction order

### [Signals](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/signals/README.md)

* [get_bull_bear](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/signals/README.md#get_bull_bear) - Get Bull & Bear Analysis

### [Stocks](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md)

* [get_aggregates](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_aggregates) - Get Aggregate Bars
* [get_market_summary](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_market_summary) - Get Daily Market Summary
* [get_last_quote](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_last_quote) - Get Last Quote (NBBO)
* [get_last_trade](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_last_trade) - Get Last Trade
* [get_open_close](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_open_close) - Get Daily Ticker Summary
* [get_previous_day](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_previous_day) - Get Previous Day Bar
* [get_quotes](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_quotes) - Get Stock Quotes (NBBO)
* [get_snapshot](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_snapshot) - Get Full Market Snapshot
* [get_trades](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_trades) - Get Stock Trades
* [get_unified_snapshot](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/stocks/README.md#get_unified_snapshot) - Get Unified Snapshot

### [TechnicalAnalysis](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/technicalanalysissdk/README.md)

* [get_indicator](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/technicalanalysissdk/README.md#get_indicator) - Get Technical Indicator Data
* [get_patterns](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/technicalanalysissdk/README.md#get_patterns) - Get Technical Patterns
* [get_support_resistance](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/technicalanalysissdk/README.md#get_support_resistance) - Get Support & Resistance Levels
* [get_aggregate_indicators](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/technicalanalysissdk/README.md#get_aggregate_indicators) - Get Aggregate Technical Indicators

### [Users](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/users/README.md)

* [get_info](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/users/README.md#get_info) - Get User Info

### [Watchlist](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md)

* [list](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#list) - List Watchlists
* [create](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#create) - Create Watchlist
* [replace_all](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#replace_all) - Replace All Watchlists
* [delete](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#delete) - Delete Watchlist
* [get](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#get) - Get Watchlist
* [update_watchlist](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/sdks/watchlistsdk/README.md#update_watchlist) - Update Watchlist

</details>
<!-- End Available Resources and Operations [operations] -->

<!-- Start Pagination [pagination] -->
## Pagination

Some of the endpoints in this SDK support pagination. To use pagination, you make your SDK calls as usual, but the
returned response object will have a `Next` method that can be called to pull down the next group of results. If the
return value of `Next` is `None`, then there are no more pages to be fetched.

Here's an example of one such pagination call:
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.analytics.get_insights()

    while res is not None:
        # Handle items

        res = res.next()

```
<!-- End Pagination [pagination] -->

<!-- Start Retries [retries] -->
## Retries

Some of the endpoints in this SDK support retries. If you use the SDK without any configuration, it will fall back to the default retry strategy provided by the API. However, the default retry strategy can be overridden on a per-operation basis, or across the entire SDK.

To change the default retry strategy for a single API call, simply provide a `RetryConfig` object to the call:
```python
from finance_dev import FinanceDev, models
from finance_dev.utils import BackoffStrategy, RetryConfig


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001",
        RetryConfig("backoff", BackoffStrategy(1, 50, 1.1, 100), False))

    assert res.get_positions_response is not None

    # Handle response
    print(res.get_positions_response)

```

If you'd like to override the default retry strategy for all operations that support retries, you can use the `retry_config` optional parameter when initializing the SDK:
```python
from finance_dev import FinanceDev, models
from finance_dev.utils import BackoffStrategy, RetryConfig


with FinanceDev(
    retry_config=RetryConfig("backoff", BackoffStrategy(1, 50, 1.1, 100), False),
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001")

    assert res.get_positions_response is not None

    # Handle response
    print(res.get_positions_response)

```
<!-- End Retries [retries] -->

<!-- Start Error Handling [errors] -->
## Error Handling

[`FinanceDevAPIError`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/financedevapierror.py) is the base class for all HTTP error responses. It has the following properties:

| Property           | Type             | Description                                                                             |
| ------------------ | ---------------- | --------------------------------------------------------------------------------------- |
| `err.message`      | `str`            | Error message                                                                           |
| `err.status_code`  | `int`            | HTTP response status code eg `404`                                                      |
| `err.headers`      | `httpx.Headers`  | HTTP response headers                                                                   |
| `err.body`         | `str`            | HTTP body. Can be empty string if no body is returned.                                  |
| `err.raw_response` | `httpx.Response` | Raw HTTP response                                                                       |
| `err.data`         |                  | Optional. Some errors may contain structured data. [See Error Classes](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#error-classes). |

### Example
```python
from finance_dev import FinanceDev, errors, models


with FinanceDev(
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:
    res = None
    try:

        res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001")

        assert res.get_positions_response is not None

        # Handle response
        print(res.get_positions_response)


    except errors.FinanceDevAPIError as e:
        # The base class for HTTP error responses
        print(e.message)
        print(e.status_code)
        print(e.body)
        print(e.headers)
        print(e.raw_response)

        # Depending on the method different errors may be thrown
        if isinstance(e, errors.AuthenticationErrorEnvelope):
            print(e.data.error)  # Optional[models.AuthenticationErrorDetail]
            print(e.data.meta)  # Optional[Dict[str, Any]]
            print(e.data.http_meta)  # models.HTTPMetadata
```

### Error Classes
**Primary errors:**
* [`FinanceDevAPIError`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/financedevapierror.py): The base class for HTTP error responses.
  * [`AuthenticationErrorEnvelope`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/authenticationerrorenvelope.py): JSON envelope where `error` is a nested object (`type`, `code`, `message`, …). Many services use this shape for 400, 401, 403, 404, and 5xx when using the shared HTTP error format. *
  * [`ErrorResponse`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/errorresponse.py): Flat error body: an `error` string, with optional structured `codes` and additional `metadata`. *

<details><summary>Less common errors (7)</summary>

<br />

**Network errors:**
* [`httpx.RequestError`](https://www.python-httpx.org/exceptions/#httpx.RequestError): Base class for request errors.
    * [`httpx.ConnectError`](https://www.python-httpx.org/exceptions/#httpx.ConnectError): HTTP client was unable to make a request to a server.
    * [`httpx.TimeoutException`](https://www.python-httpx.org/exceptions/#httpx.TimeoutException): HTTP request timed out.


**Inherit from [`FinanceDevAPIError`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/financedevapierror.py)**:
* [`PredOrdersErrorEnvelope`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/predorderserrorenvelope.py): Invalid request. `INVALID_ORDER` carries the reason in `message`; on placement this includes refusals from order entry and the venue (price, tick size, account setup). Applicable to 9 of 160 methods.*
* [`ErrorEnvelope`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/errorenvelope.py): Prediction-market error envelope. Returned by historical-data and prediction-market reference endpoints on 400/404/500/502. Applicable to 7 of 160 methods.*
* [`ResponseValidationError`](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/./src/finance_dev/errors/responsevalidationerror.py): Type mismatch between the response data and the expected Pydantic model. Provides access to the Pydantic validation error via the `cause` attribute.

</details>

\* Check [the method documentation](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/#available-resources-and-operations) to see if the error is applicable.
<!-- End Error Handling [errors] -->

<!-- Start Server Selection [server] -->
## Server Selection

### Override Server URL Per-Client

The default server can be overridden globally by passing a URL to the `server_url: str` optional parameter when initializing the SDK client instance. For example:
```python
from finance_dev import FinanceDev, models


with FinanceDev(
    server_url="https://api.aries.com",
    security=models.Security(
        client_id="<YOUR_CLIENT_ID_HERE>",
        client_secret="<YOUR_CLIENT_SECRET_HERE>",
    ),
) as fd_client:

    res = fd_client.accounts.get_positions(id="TEST-ACCOUNT-001")

    assert res.get_positions_response is not None

    # Handle response
    print(res.get_positions_response)

```
<!-- End Server Selection [server] -->

<!-- Start Custom HTTP Client [http-client] -->
## Custom HTTP Client

The Python SDK makes API calls using the [httpx](https://www.python-httpx.org/) HTTP library.  In order to provide a convenient way to configure timeouts, cookies, proxies, custom headers, and other low-level configuration, you can initialize the SDK client with your own HTTP client instance.
Depending on whether you are using the sync or async version of the SDK, you can pass an instance of `HttpClient` or `AsyncHttpClient` respectively, which are Protocol's ensuring that the client has the necessary methods to make API calls.
This allows you to wrap the client with your own custom logic, such as adding custom headers, logging, or error handling, or you can just pass an instance of `httpx.Client` or `httpx.AsyncClient` directly.

For example, you could specify a header for every request that this sdk makes as follows:
```python
from finance_dev import FinanceDev
import httpx

http_client = httpx.Client(headers={"x-custom-header": "someValue"})
s = FinanceDev(client=http_client)
```

or you could wrap the client with your own custom logic:
```python
from finance_dev import FinanceDev
from finance_dev.httpclient import AsyncHttpClient
import httpx

class CustomClient(AsyncHttpClient):
    client: AsyncHttpClient

    def __init__(self, client: AsyncHttpClient):
        self.client = client

    async def send(
        self,
        request: httpx.Request,
        *,
        stream: bool = False,
        auth: Union[
            httpx._types.AuthTypes, httpx._client.UseClientDefault, None
        ] = httpx.USE_CLIENT_DEFAULT,
        follow_redirects: Union[
            bool, httpx._client.UseClientDefault
        ] = httpx.USE_CLIENT_DEFAULT,
    ) -> httpx.Response:
        request.headers["Client-Level-Header"] = "added by client"

        return await self.client.send(
            request, stream=stream, auth=auth, follow_redirects=follow_redirects
        )

    def build_request(
        self,
        method: str,
        url: httpx._types.URLTypes,
        *,
        content: Optional[httpx._types.RequestContent] = None,
        data: Optional[httpx._types.RequestData] = None,
        files: Optional[httpx._types.RequestFiles] = None,
        json: Optional[Any] = None,
        params: Optional[httpx._types.QueryParamTypes] = None,
        headers: Optional[httpx._types.HeaderTypes] = None,
        cookies: Optional[httpx._types.CookieTypes] = None,
        timeout: Union[
            httpx._types.TimeoutTypes, httpx._client.UseClientDefault
        ] = httpx.USE_CLIENT_DEFAULT,
        extensions: Optional[httpx._types.RequestExtensions] = None,
    ) -> httpx.Request:
        return self.client.build_request(
            method,
            url,
            content=content,
            data=data,
            files=files,
            json=json,
            params=params,
            headers=headers,
            cookies=cookies,
            timeout=timeout,
            extensions=extensions,
        )

s = FinanceDev(async_client=CustomClient(httpx.AsyncClient()))
```
### httpx2 (Pydantic's httpx fork)

[httpx2](https://httpx2.pydantic.dev/) is Pydantic's maintained fork of `httpx`. To run this SDK on httpx2, call `alias_httpx()` at your program's entry point, before importing the SDK, so every `import httpx` — including the ones inside the SDK — resolves to `httpx2`:
```python
import httpx2

httpx2.alias_httpx()

from finance_dev import FinanceDev

s = FinanceDev()
```

An SDK can also be generated against httpx2 directly, so it depends on the fork instead of `httpx`, by setting `python.httpClientLibrary: httpx2` in `gen.yaml`.
<!-- End Custom HTTP Client [http-client] -->

<!-- Start Resource Management [resource-management] -->
## Resource Management

The `FinanceDev` class implements the context manager protocol and registers a finalizer function to close the underlying sync and async HTTPX clients it uses under the hood. This will close HTTP connections, release memory and free up other resources held by the SDK. In short-lived Python programs and notebooks that make a few SDK method calls, resource management may not be a concern. However, in longer-lived programs, it is beneficial to create a single SDK instance via a [context manager][context-manager] and reuse it across the application.

[context-manager]: https://docs.python.org/3/reference/datamodel.html#context-managers

```python
from finance_dev import FinanceDev, models
def main():

    with FinanceDev(
        security=models.Security(
            client_id="<YOUR_CLIENT_ID_HERE>",
            client_secret="<YOUR_CLIENT_SECRET_HERE>",
        ),
    ) as fd_client:
        # Rest of application here...


# Or when using async:
async def amain():

    async with FinanceDev(
        security=models.Security(
            client_id="<YOUR_CLIENT_ID_HERE>",
            client_secret="<YOUR_CLIENT_SECRET_HERE>",
        ),
    ) as fd_client:
        # Rest of application here...
```
<!-- End Resource Management [resource-management] -->

<!-- Start Debugging [debug] -->
## Debugging

You can setup your SDK to emit debug logs for SDK requests and responses.

You can pass your own logger class directly into your SDK.
```python
from finance_dev import FinanceDev
import logging

logging.basicConfig(level=logging.DEBUG)
s = FinanceDev(debug_logger=logging.getLogger("finance_dev"))
```
<!-- End Debugging [debug] -->

<!-- Placeholder for Future Speakeasy SDK Sections -->

# WebSocket streaming

`FinanceDev` exposes market, chart, and account WebSocket clients under
`sdk.websocket`. Connections authenticate on entry and support both sync and
async context managers. See the [WebSocket guide](https://github.com/Aries-Financial-inc/finance-dev-python/blob/main/docs/websocket/README.md)
for examples, token providers, event semantics, and reconnect behavior.

Market field selectors use `"*"` for all fields. To combine Time & Sales with
quotes and trades, set `time_and_sales=True`, `quote_fields="*"`, and
`trade_fields="*"`; Time & Sales alone selects only that stream.

# Development

## Maturity

This SDK is in beta, and there may be breaking changes between versions without a major version update. Therefore, we recommend pinning usage
to a specific package version. This way, you can install the same version each time without breaking changes unless you are intentionally
looking for the latest version.

## Contributions

While we value open-source contributions to this SDK, this library is generated programmatically. Any manual changes added to internal files will be overwritten on the next generation. 
We look forward to hearing your feedback. Feel free to open a PR or an issue with a proof of concept and we'll do our best to include it in a future release. 

### SDK Created by [Speakeasy](https://www.speakeasy.com/?utm_source=finance-dev&utm_campaign=python)
