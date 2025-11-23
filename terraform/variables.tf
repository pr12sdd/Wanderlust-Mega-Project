variable "ami"{
    default= "ami-0f5fcdfbd140e4ab7"
    type = string
}

variable "volume-size" {
  default = 30
  type = number
}

variable "volume_type" {
  default = "gp3"
  type = string
}

variable "instance-type"{
    default="t2.large"
    type = string
}

