output exporter {
  value = {
    endpoint     = cloudfoundry_route.prometheus_pushgateway.endpoint
    name         = cloudfoundry_app.prometheus_pushgateway.name
    scheme       = "https"
    honor_labels = true
  }
}

