resource cloudfoundry_route prometheus_pushgateway {
  domain   = data.cloudfoundry_domain.cloudapps.id
  space    = var.monitoring_space_id
  hostname = "prometheus-pushgateway-${var.monitoring_instance_name}"
}

resource cloudfoundry_app prometheus_pushgateway {
  name         = "prometheus-pushgateway-${var.monitoring_instance_name}"
  space        = var.monitoring_space_id
  docker_image = "prom/pushgateway:latest"
  routes {
    route = cloudfoundry_route.prometheus_pushgateway.id
  }
}
