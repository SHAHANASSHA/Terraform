provider "aws" {
alias = "ap"
region = "ap-southeast-1"
}

resource "aws_s3_bucket" "bucket" {
bucket = "mynewnewawsbucket12345678910"
tags = {
Name = "shahanas"
}
}
