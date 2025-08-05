all: clean build

build:
	hugo build

clean:
	rm -rf public/*