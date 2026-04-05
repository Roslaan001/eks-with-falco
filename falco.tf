resource "helm_release" "falco" {
  name             = "falco"
  repository       = "https://falcosecurity.github.io/charts"
  chart            = "falco"
  version          = "8.0.1"
  namespace        = "falco"
  depends_on       = [module.eks]
  create_namespace = true
  values = [
    file("${path.module}/values.yaml.tpl")
  ]


  set = [
    {
      name  = "tty"
      value = "true"
    },
    {
      name  = "driver.kind"
      value = "kmod"
    },
    {
      name  = "config.debug"
      value = "true"
    },

  ]
}
