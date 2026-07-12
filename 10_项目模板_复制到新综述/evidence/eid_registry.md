# E-ID 生命周期登记

- Current max E-ID：E-0000

| E-ID | Identity key | Title | DOI | First seen Export ID | Last seen Export ID | Lifecycle status | Superseded/Merged into | Reappearance check | Notes |
|---|---|---|---|---|---|---|---|---|---|

规则：空白登记表没有预分配数据行；first actual allocation is E-0001。`Current max E-ID` 只在本登记表更新。登记表 append-only；retired/merged/duplicate 的 E-ID 永不回填或复用（never reuse）；记录重新出现时恢复原 E-ID 并登记 reappearance。
