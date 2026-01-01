variable "region" {
  default = "ap-south-1"
}

variable "cluster_name" {
  default = "shoe-eks-cluster"
}

variable "node_instance_type" {
  default = "t3.large"
}

variable "desired_nodes" {
  default = 2
}

variable "max_nodes" {
  default = 4
}

variable "min_nodes" {
  default = 1
}
