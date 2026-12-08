return function(platform)
  if platform.os == "linux" then
    return enewald["linux-pam"]
  end
  return enewald.openpam
end
