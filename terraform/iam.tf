data "aws_iam_policy_document" "ec2_assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ec2" {
  name               = "vigil-ec2"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json
}

resource "aws_iam_role_policy_attachment" "ec2_ssm" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2" {
  name = "vigil-ec2"
  role = aws_iam_role.ec2.name
}

resource "aws_iam_role" "wazuh" {
  name               = "vigil-wazuh"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json
}

resource "aws_iam_role_policy_attachment" "wazuh_ssm" {
  role       = aws_iam_role.wazuh.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "wazuh" {
  name = "vigil-wazuh"
  role = aws_iam_role.wazuh.name
}


data "aws_iam_policy_document" "wazuh_s3_read" {
  statement {
    sid       = "ListLogsBucket"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.logs.arn]
  }

  statement {
    sid       = "ReadLogObjects"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.logs.arn}/*"]
  }

  statement {
    sid       = "DescribeFlowLogs"
    actions   = ["ec2:DescribeFlowLogs"]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "wazuh_s3_read" {
  name   = "vigil-wazuh-s3-read"
  role   = aws_iam_role.wazuh.name
  policy = data.aws_iam_policy_document.wazuh_s3_read.json
}