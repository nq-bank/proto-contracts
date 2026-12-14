# proto-contracts tasks (requires buf: https://buf.build/docs/installation)

# Сгенерировать gen/ из .proto (remote plugins, см. buf.gen.yaml)
generate:
    buf generate

# buf lint
lint:
    buf lint

# Проверка breaking changes против main
breaking:
    buf breaking --against '.git#branch=main'
