all: clean build

build:
	hugo

clean:
	rm -rf public/*