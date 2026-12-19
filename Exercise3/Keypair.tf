resource "aws_key_pair" "dove-key" {
  key_name   = "dove-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK6jRVuB1MEUIpBZrPmDFTkB2W/gKhJAfwsi8J96wnSl user@DESKTOP-5LGL9I3"
}

resource "aws_key_pair" "test-key" {
  key_name   = "test-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDe1bbcPXhpe9+9tUw493ltBQsYeM2aMdEGTzFxPhHGF user@DESKTOP-5LGL9I3"
}