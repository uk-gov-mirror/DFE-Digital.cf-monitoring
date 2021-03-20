output endpoint {
  value = cloudfoundry_route.paas_prometheus_exporter.endpoint
}
output name {
  value = cloudfoundry_app.paas_prometheus_exporter.name
}
