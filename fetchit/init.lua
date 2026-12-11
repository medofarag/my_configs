column_padding = 1

art = {
  source = "./logos/archlinux.txt"
}

function fetch()
  return {
    columns = {
      art.out,
      {
        color.red(user.name .. "@" .. host.name),
        color.yellow("os:") .. " " .. os.name,
        color.green("kernel:") .. " " .. kernel.sysname .. " " ..kernel.release,
        color.cyan("cpu:") .. " " .. cpu.name,
        color.blue("gpu:") .. " " .. gpu.name,
        color.magenta("ram:") .. " " .. string.format("%.1fGB/%.1fGB (%.1f%%)", memory.used_gb, memory.total_gb, memory.percent),
        color.cyan("date & time:") .. " " .. os.date(),
      },
    }
  }
end
