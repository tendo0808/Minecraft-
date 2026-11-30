variable "aws_region" {
  description = "Region de AWS donde se despliega el servidor."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefijo usado para nombrar todos los recursos."
  type        = string
  default     = "mc-server"
}

variable "instance_type" {
  description = "Tipo de instancia EC2. t3.xlarge = 16 GB (recomendado para 120 mods / 5 jugadores). t3.large = 8 GB (mas economico)."
  type        = string
  default     = "t3.xlarge"
}

variable "server_memory" {
  description = "Memoria heap de Java para el servidor. Debe ser menor que la RAM de la instancia (deja 2-4 GB para el sistema)."
  type        = string
  default     = "10G"
}

variable "max_players" {
  description = "Numero maximo de jugadores."
  type        = number
  default     = 5
}

variable "cf_slug" {
  description = "Slug del modpack en CurseForge (parte final de la URL /minecraft/modpacks/<slug>)."
  type        = string
  default     = "cobbleverse-cobblemon"
}

variable "cf_api_key" {
  description = "API key de CurseForge. Se guarda cifrada en SSM Parameter Store."
  type        = string
  sensitive   = true
}

variable "idle_minutes" {
  description = "Minutos sin jugadores antes de apagar la instancia automaticamente."
  type        = number
  default     = 30
}

variable "data_volume_size" {
  description = "Tamano en GB del volumen EBS de datos (mundo, mods, configs)."
  type        = number
  default     = 50
}

variable "use_spot" {
  description = "Usar instancia Spot (mas barata, puede interrumpirse). Recomendado false para un servidor estable."
  type        = bool
  default     = false
}

variable "eip_enabled" {
  description = "Asignar una IP elastica fija (recomendado para que la IP no cambie al apagar/encender). Tiene un costo aproximado de USD 3.6/mes."
  type        = bool
  default     = true
}

variable "enable_ssh" {
  description = "Abrir el puerto 22 para SSH. Por defecto se administra con SSM Session Manager (sin abrir puertos)."
  type        = bool
  default     = false
}

variable "admin_cidr" {
  description = "CIDR permitido para SSH. Solo se usa si enable_ssh = true. Ej: 190.1.2.3/32."
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "Nombre de un Key Pair existente en EC2 para SSH. Opcional."
  type        = string
  default     = ""
}

variable "backup_bucket_name" {
  description = "Nombre del bucket S3 de backups. Si se deja vacio se genera uno unico."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags adicionales para los recursos."
  type        = map(string)
  default     = {}
}
