terraform {
    backend "s3" {
        bucket = "jazeel-hashi-tfstate-bucket"
        key    = "tfc-workload-identity.tfstate"
        region = "ap-southeast-1"
    }
}