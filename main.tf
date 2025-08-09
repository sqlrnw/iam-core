 provider "aws"{
    
   region = "us-east-1"

}
  

resource "aws_iam_group" "admins"{

name = "admins"

}

resource "aws_iam_group" "readonly"{ 

name = "readonly" 
}

resource "aws_iam_user" "medo"{
 name ="medo"
}
resource "aws_iam_user" "demo-readonly"{ 
 name ="demo-readonly"
}

resource"aws_iam_group_membership""g-m-1"{
name      = "g-m-1"
group     = aws_iam_group.admins.name
 
users     = [aws_iam_user.medo.name]

}

resource"aws_iam_group_membership""g-m-2"{
name      = "g-m-2"
group     = aws_iam_group.readonly.name

users     = [aws_iam_user.demo-readonly.name]

}

resource "aws_iam_group_policy_attachment" "admins_adminaccess" {
  group      = aws_iam_group.admins.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

data "aws_iam_policy_document" "s3_readonly_custom" {
  statement {
    sid = "S3ReadOnlyAccess"

    actions = [
      "s3:GetObject",
      "s3:ListBucket"
    ]

    resources = [
      "arn:aws:s3:::*",
      "arn:aws:s3:::*/*"
    ]
  }
}

resource "aws_iam_policy" "s3_readonly_custom" {
  name        = "S3ReadOnlyCustom"
  description = "Custom policy for read-only access to all S3 buckets"
  policy      = data.aws_iam_policy_document.s3_readonly_custom.json
}

resource "aws_iam_group_policy_attachment" "readonly_readonlyaccess" {
  group      = aws_iam_group.readonly.name
  policy_arn = aws_iam_policy.s3_readonly_custom.arn
}

resource "aws_iam_account_password_policy""p-po"{

minimum_password_length          = 10

require_symbols                  = true

require_numbers                  = true

require_uppercase_characters     = true

require_lowercase_characters     = true

max_password_age                 = 365

password_reuse_prevention        = 24


}
