variable "REGISTRY" {
  default = "127.0.0.1:443"
}

variable "TAG" {
  default = "latest"
}

variable "NODE_VERSION" {
  default = "22"
}

# target utilisée par défaut si docker buildx bake ne spécifie pas de target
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
    # -------------> utilise la variable ci dessus
    NODE_VERSION = NODE_VERSION
  }
}

# CE target est la ressource de bake
target "dev" {
  inherits = ["_common"]
  # CE target est un stage du Dockerfile
  target   = "dev"
  # noms des tags générés par cette target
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
