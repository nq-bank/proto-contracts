# proto-contracts

Источник истины для gRPC-контрактов. Контракт `users.v1.UserService` — в `users/v1/users.proto`, сгенерированный Go-код — в `gen/` (коммитится).

## Использование

```bash
just generate   # buf generate -> gen/
just lint       # buf lint
just breaking   # buf breaking --against '.git#branch=main'
```

Нужны `buf` и `just` (`just --list` — все рецепты).

После изменения `.proto`: `just generate`, коммит, затем тег.
Версионирование: additive-изменения → minor, breaking → major (текущий тег: `v1.0.0`).

Потребители (`users-service`) импортируют модуль `github.com/nq-bank/proto-contracts` нужной версии.
