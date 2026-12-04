.PHONY: lint
lint:
	ruff check dependency_management/compare_fedora_versions
	ruff check
	pyright

.PHONY: fmt
fmt:
	ruff check --fix --select I dependency_management/compare_fedora_versions
	ruff check --fix --select I
	ruff format dependency_management/compare_fedora_versions
	ruff format

.PHONY: fmt-travis
fmt-travis:
	ruff check --select I dependency_management/compare_fedora_versions
	ruff check --select I
	ruff format --check dependency_management/compare_fedora_versions
	ruff format --check

.PHONY: yamllint
yamllint:
	yamllint --strict .github/workflows/*.yml
	yamllint --strict .yamllint.yaml

.PHONY: check-typos
check-typos:
	typos

.PHONY: fix-typos
fix-typos:
	typos -w
