output endpoint {
  value = cloudfoundry_route.redis_exporter.endpoint
}

output name {
  value = cloudfoundry_app.redis-exporter.name
}
