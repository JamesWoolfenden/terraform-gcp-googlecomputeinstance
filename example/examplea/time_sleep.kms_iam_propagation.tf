# Cloud KMS IAM grants are eventually consistent: the API returns success
# before the compute service agent can actually use the key. Without a pause,
# a fresh apply can fail creating the CMEK boot disk with a permission error.
resource "time_sleep" "kms_iam_propagation" {
  create_duration = "60s"

  depends_on = [google_kms_crypto_key_iam_member.compute_service_agent]
}
