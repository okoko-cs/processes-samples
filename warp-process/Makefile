# Copyright 2024 CS GROUP - France, http://www.c-s.fr
# All rights reserved

.DEFAULT_GOAL := all

IMAGE_VERSION=`cat ./VERSION`
IMAGE_NAME=$(shell basename $(CURDIR))

# Self-documented Makefile
# thanks to https://marmelab.com/blog/2016/02/29/auto-documented-makefile.html
help: ## this help
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST) | sort

all: rm build  ## re-create Docker image and container

rm: ## delete Docker container
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Removing ${IMAGE_NAME}-${IMAGE_VERSION} Docker image if exists."
	@-docker rm ${IMAGE_NAME}-${IMAGE_VERSION} -f 2>/dev/null
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Docker image ${IMAGE_NAME}-${IMAGE_VERSION} successfully removed if existing"

build: ## build Docker image (use DOCKER_NO_CACHE="--no-cache" make to build with no-cache option)
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Building ${IMAGE_NAME}:${IMAGE_VERSION} Docker image..."

	@echo "image:    ${IMAGE_NAME}" > .meta
	@echo "version:  $$(cat ./VERSION)" >> .meta
	@echo "date:     $$(date +%d/%m/%Y-%H:%M:%S)" >> .meta
	@echo "branch:   $$(git branch --show-current)" >> .meta
	@echo "commit:   $$(git rev-parse HEAD | cut -c -7)" >> .meta
	@echo "tag:      $$(git tag --points-at HEAD)" >> .meta
	@echo "comment:  $$(git log -1 --pretty=%B | head -n 1)" >> .meta
	@echo "---" >> .meta

	@-DOCKER_BUILDKIT=1 docker build --progress=plain \
		${DOCKER_NO_CACHE} \
		-t ${IMAGE_NAME}:${IMAGE_VERSION} \
		.

run: ## create Docker container
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Running container from image ${IMAGE_NAME}:${IMAGE_VERSION}..."
	@docker run \
		--rm \
		--name ${IMAGE_NAME}-${IMAGE_VERSION} \
		${IMAGE_NAME}:${IMAGE_VERSION}
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Terminated"

build-singularity: ## convert Docker image to Singularity image
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Creating Singularity image ${IMAGE_NAME}-${IMAGE_VERSION}.simg..."
	@docker run \
		-v /var/run/docker.sock:/var/run/docker.sock \
		-v $(PWD):/output \
		--privileged \
		-t --rm \
		singularityware/docker2singularity \
		--name ${IMAGE_NAME}-${IMAGE_VERSION}.simg \
		${IMAGE_NAME}:${IMAGE_VERSION}

run-singularity: ## run the built Singularity container
	@# Notice specific way to declare env var
	@# at runtime for Singularity with ""SINGULARITYENV_" prefix
	@echo "[INFO - $$(date +'%d/%m/%Y %H:%M:%S')] Running container from image ${IMAGE_NAME}:${IMAGE_VERSION}..."
	@SINGULARITYENV_JUPYTER_ENABLE_LAB=true \
	singularity run \
		--containall \
		${IMAGE_NAME}-${IMAGE_VERSION}.simg

shell: ## get bash console into Docker container
	@docker run -ti --rm --entrypoint bash ${IMAGE_NAME}:${IMAGE_VERSION}
