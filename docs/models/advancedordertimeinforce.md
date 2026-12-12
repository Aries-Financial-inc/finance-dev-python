# AdvancedOrderTimeInForce

Option orders accept only `DAY` and `GTC`.

## Example Usage

```python
from finance_dev.models import AdvancedOrderTimeInForce

value = AdvancedOrderTimeInForce.DAY

# Open enum: unrecognized values are captured as UnrecognizedStr
```


## Values

| Name             | Value            |
| ---------------- | ---------------- |
| `DAY`            | DAY              |
| `GTC`            | GTC              |
| `IOC`            | IOC              |
| `FOK`            | FOK              |
| `EXTENDED_HOURS` | EXTENDED_HOURS   |
| `AT_THE_OPENING` | AT_THE_OPENING   |
| `AT_THE_CLOSE`   | AT_THE_CLOSE     |
| `ATO`            | ATO              |
| `ATC`            | ATC              |
| `EXT`            | EXT              |