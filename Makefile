LOCAL_BIN := $(CURDIR)/bin-deps

POSTGRES_CONTAINER ?= sem2-postgres
POSTGRES_IMAGE     ?= postgres:13
POSTGRES_USER      ?= postgres
POSTGRES_PASSWORD  ?= postgres
POSTGRES_DB        ?= public
POSTGRES_PORT      ?= 5432

GOOSE_DRIVER       ?= postgres
GOOSE_MIGRATIONS   ?= migrations
GOOSE_DBSTRING     ?= host=localhost port=$(POSTGRES_PORT) user=$(POSTGRES_USER) password=$(POSTGRES_PASSWORD) dbname=$(POSTGRES_DB) sslmode=disable


.PHONY: postgres-up postgres-down postgres-logs postgres-psql migrate-up migrate-down migrate-status test test-update

.bin-deps:
	$(info Installing binary dependencies...)
	GOBIN=$(LOCAL_BIN) go install github.com/pressly/goose/v3/cmd/goose@latest

## Поднять Postgres в Docker
postgres-up:
	docker run -d \
		--name $(POSTGRES_CONTAINER) \
		-e POSTGRES_USER=$(POSTGRES_USER) \
		-e POSTGRES_PASSWORD=$(POSTGRES_PASSWORD) \
		-e POSTGRES_DB=$(POSTGRES_DB) \
		-p $(POSTGRES_PORT):5432 \
		$(POSTGRES_IMAGE)

## Остановить и удалить контейнер Postgres
postgres-down:
	docker rm -f $(POSTGRES_CONTAINER)

## Логи Postgres
postgres-logs:
	docker logs -f $(POSTGRES_CONTAINER)

## Подключиться к psql внутри контейнера
postgres-psql:
	docker exec -it $(POSTGRES_CONTAINER) psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)

## Накатить миграции goose
migrate-up:
	goose -dir $(GOOSE_MIGRATIONS) $(GOOSE_DRIVER) "$(GOOSE_DBSTRING)" up

## Откатить последнюю миграцию goose
migrate-down:
	goose -dir $(GOOSE_MIGRATIONS) $(GOOSE_DRIVER) "$(GOOSE_DBSTRING)" down

## Статус миграций goose
migrate-status:
	$(LOCAL_BIN)/goose -dir $(GOOSE_MIGRATIONS) $(GOOSE_DRIVER) "$(GOOSE_DBSTRING)" status

## Прогнать SQL-скрипты и сравнить вывод с эталонами (*.expected)
test:
	POSTGRES_CONTAINER=$(POSTGRES_CONTAINER) POSTGRES_USER=$(POSTGRES_USER) POSTGRES_DB=$(POSTGRES_DB) \
		bash tests/run_tests.sh check

## Перезаписать эталоны (*.expected) текущим выводом скриптов
test-update:
	POSTGRES_CONTAINER=$(POSTGRES_CONTAINER) POSTGRES_USER=$(POSTGRES_USER) POSTGRES_DB=$(POSTGRES_DB) \
		bash tests/run_tests.sh update
