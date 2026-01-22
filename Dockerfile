ARG KUBELOGIN_VERSION=latest
FROM ghcr.io/int128/kubelogin:${KUBELOGIN_VERSION} AS builder

FROM ubuntu:latest

COPY --from=builder /kubelogin /kubectl/kubelogin
COPY --from=builder /kubelogin /kubectl/kubectl-oidc-login

RUN chmod 0755 /kubectl/kubelogin /kubectl/kubectl-oidc-login
