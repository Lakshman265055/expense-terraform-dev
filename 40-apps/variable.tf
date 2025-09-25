variable "project_name" {
  default = "expense"
}

variable "environment" {
  default = "dev"

}

variable "common_tags" {
  default = {
    project     = "expense"
    terraform   = "true"
    Environment = "Dev"
  }

}

variable "mysql_tags" {
  default = {
    component = "mysql"
  }
  
}

variable "backend_tags" {
  default = {
    component = "backend"
  }
  
}

variable "frontend_tags" {
  default = {
    component = "frontend"
  }
  
}

variable "ansible_tags" {
  default = {
    component = "frontend"
  }
  
}

 variable "zone_name" {
   default =  "lakshmangundapu.icu"

}

variable "zone_id" {
    default = "Z0273878MO51HBY4V78N"
}