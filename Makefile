VERSION ?= v1.35.2

build, build-amd64:
	docker build --platform linux/amd64 --build-arg KUBELOGIN_VERSION=$(VERSION) -t ghcr.io/georgijgrigoriev/kubelogin-for-cp:$(VERSION)-amd64 .

build-arm64:
	docker build --platform linux/arm64 --build-arg KUBELOGIN_VERSION=$(VERSION) -t ghcr.io/georgijgrigoriev/kubelogin-for-cp:$(VERSION)-arm64 .
