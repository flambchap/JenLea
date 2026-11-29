# Usage:
#   make                          build the JenLea library
#   make hello-world              write examples/jenkinsfiles/hello-world.groovy
#   make hello-world OUT=a/path   write the hello-world Jenkinsfile to a/path instead
#   make clean                    delete generated Jenkinsfiles

# Empty by default: each example program picks its own output path.
OUT ?=

.PHONY: build hello-world clean

build:
	lake build

hello-world:
	lake exe hello-world $(OUT)

clean:
	rm -f examples/jenkinsfiles/*.groovy
