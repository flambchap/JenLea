# Conventions

## Jenkins pipeline files

Jenkins pipelines in this repository are Groovy files with names in kebab case:
lowercase words separated by hyphens, ending in `.groovy`.

| Good                    | Bad                                       |
|-------------------------|-------------------------------------------|
| `hello-world.groovy`    | `HelloWorld.groovy`, `hello_world.groovy` |
| `build-and-test.groovy` | `Jenkinsfile`, `buildAndTest.groovy`      |
