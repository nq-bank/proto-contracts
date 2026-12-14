# Contributing — proto-contracts

Спасибо за вклад! Работаем по **GitHub Flow** и **Conventional Commits**.

## GitHub Flow

1. `main` всегда в рабочем состоянии (проходит CI, контракт не сломан).
2. Отвечаешь ветку от актуального `main`: `feat/<short-name>`, `fix/<short-name>`, `docs/<short-name>`, `chore/<short-name>`.
3. Вносишь изменения небольшими логичными коммитами (см. ниже).
4. Открываешь Pull Request в `main`: что сделано, зачем, как проверено; ссылка на задачу/issue, если есть.
5. PR проходит CI (`buf lint`, проверка breaking changes, актуальность `gen/`) и ревью (минимум 1 апрув).
6. Мерж — squash-merge, ветка удаляется. Прямые пуши в `main` запрещены.

## Conventional Commits

Формат: `<type>[optional scope]: <description>`

Типы: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.

Примеры:

```
feat(users): add GetUser rpc
fix(users): reserve field 2 after removal
docs: clarify versioning in README
chore: bump buf to 1.57.0
```

Правила: повелительное наклонение («add», не «added»), ≤ 72 символов, без точки в конце. Тело коммита — подробности и мотивы; ломающие изменения — `BREAKING CHANGE:` в футере или `feat!:`.

## Специфика этого репозитория

- `gen/` коммитится и должен совпадать с `.proto`: после любого изменения `.proto` — `just generate`, затем `just lint` и `just breaking` перед PR.
- Теги: additive-изменения → minor, breaking → major (текущий релиз `v1.0.0`). Тег ставится только после мержа в `main`.
- Не коммитить секреты и `token.txt`.
