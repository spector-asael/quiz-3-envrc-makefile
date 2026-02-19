# CMPS3162 Advanced Databases - Banking Ledger System
# Asael Tobar
# February 19, 2026

# Pass in the .envrc file, which exports BANK_DB_DSN
include .envrc

## run/api: Run the API server application
.PHONY: run/api
run/api:
	go run ./cmd/api -db-dsn=${BANK_DB_DSN}

## db/psql: Connect to the banking database using psql
.PHONY: db/psql
db/psql:
	psql ${BANK_DB_DSN}

## db/migrations/new name=$1: Create a new database migration
.PHONY: db/migrations/new
db/migrations/new:
	@echo 'Creating migration files for ${name}...'
	migrate create -seq -ext=.sql -dir=./migrations ${name}

## db/migrations/up: Apply all up database migrations
.PHONY: db/migrations/up
db/migrations/up:
	@echo 'Running up migrations...'
	migrate -path ./migrations -database ${BANK_DB_DSN} up

## db/migrations/down: Revert all migrations
.PHONY: db/migrations/down
db/migrations/down:
	@echo 'Reverting all migrations...'
	migrate -path ./migrations -database ${BANK_DB_DSN} down

## db/migrations/fix version=$1: Force schema_migrations version
.PHONY: db/migrations/fix
db/migrations/fix:
	@echo 'Forcing schema migrations version to ${version}...'
	migrate -path ./migrations -database ${BANK_DB_DSN} force ${version}

## db/migrations/init: Create all initial banking system migrations
.PHONY: db/migrations/init
db/migrations/init:
	make db/migrations/new name=create_persons_table
	make db/migrations/new name=create_branches_table
	make db/migrations/new name=create_position_table
	make db/migrations/new name=create_employees_table
	make db/migrations/new name=create_kyc_statuses_table
	make db/migrations/new name=create_customers_table
	make db/migrations/new name=create_gl_accounts_table
	make db/migrations/new name=create_journal_reference_types_table
	make db/migrations/new name=create_journal_entries_table
	make db/migrations/new name=create_ledger_entries_table
	make db/migrations/new name=create_account_types_table
	make db/migrations/new name=create_accounts_table
	make db/migrations/new name=create_account_ownerships_table
	make db/migrations/new name=create_loan_types_table
	make db/migrations/new name=create_loans_table
	make db/migrations/new name=create_loan_payments_table