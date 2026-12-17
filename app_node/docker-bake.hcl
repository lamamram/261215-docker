variable "REGISTRY" {
  default = "localhost:5000"
}

variable "TAG" {
  default = "latest"
}

variable "NODE_VERSION" {
  default = "22"
}

group "default" {
  targets = ["dev"]
}

group "all" {
  targets = ["dev", "staging", "prod"]
}

target "_common" {
  context    = "."
  dockerfile = "Dockerfile"
  args = {
    NODE_VERSION = NODE_VERSION
  }
}

target "dev" {
  inherits = ["_common"]
  target   = "dev"
  tags     = ["${REGISTRY}/app-node:dev"]
  output   = ["type=docker"] # ou --load
}

# Exécute les tests (stage builder) sans produire d'image applicative
target "test" {
  inherits = ["_common"]
  target   = "builder"
  output   = ["type=cacheonly"] # que les couches de cache sont utilisées, pas d'image produite
}

target "staging" {
  inherits = ["_common"]
  target   = "prod"
  args = {
    APP_ENV = "staging"
  }
  tags = ["${REGISTRY}/app-node:staging", "${REGISTRY}/app-node:staging-${TAG}"]
  output   = ["type=registry"] # ou --push
}

target "prod" {
  inherits = ["_common"]
  target   = "prod"
  args = {
    APP_ENV = "prod"
  }
  tags = ["${REGISTRY}/app-node:prod", "${REGISTRY}/app-node:${TAG}"]
  output   = ["type=registry"] # ou --push
}
