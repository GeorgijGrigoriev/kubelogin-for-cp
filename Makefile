VERSION ?= v1.35.2

build:
	docker build --build-arg KUBELOGIN_VERSION=$(VERSION) -t ghcr.io/georgijgrigoriev/kubelogin-for-cp:$(VERSION) .
