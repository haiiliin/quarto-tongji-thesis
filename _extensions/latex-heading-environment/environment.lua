-- 判断块是否是指定环境的结束标记
local function is_end_marker(block, envname)
  if block.t ~= "RawBlock" or block.format ~= "html" then
    return false
  end

  -- 转义环境名中的 Lua 模式特殊字符，例如 theorem*
  local escaped_envname = envname:gsub("([^%w])", "%%%1")

  local pattern = "^%s*<!%-%-%s*latex%-"
    .. escaped_envname
    .. "%s+end%s*%-%->%s*$"

  return block.text:match(pattern) ~= nil
end

return {
  {
    Pandoc = function(doc)
      -- 非 LaTeX/PDF 输出不修改文档
      if not quarto.doc.is_format("latex") then
        return nil
      end

      local result = pandoc.List()
      local i = 1

      while i <= #doc.blocks do
        local block = doc.blocks[i]

        -- 第一个 class 必须以 latex- 开头，
        -- 并提取删除前缀后的环境名
        local classname = block.t == "Header"
          and block.classes[1]
          or nil

        local envname = classname
          and classname:match("^latex%-(.+)$")
          or nil

        if envname then
          -- 查找与当前环境名匹配的结束标记
          local end_index = nil
          local j = i + 1

          while j <= #doc.blocks do
            if is_end_marker(doc.blocks[j], envname) then
              end_index = j
              break
            end
            j = j + 1
          end

          if end_index then
            -- 不插入原 Header，避免输出 \chapter、\section 等
            result:insert(pandoc.RawBlock(
              "latex",
              "\\begin{" .. envname .. "}"
            ))

            -- 写入标题与结束标记之间的所有块，
            -- 包括段落、列表、代码块以及其他标题等
            for k = i + 1, end_index - 1 do
              result:insert(doc.blocks[k])
            end

            result:insert(pandoc.RawBlock(
              "latex",
              "\\end{" .. envname .. "}"
            ))

            -- 跳过结束注释，不将其写入输出
            i = end_index + 1
          else
            -- 未找到结束标记：保持原样，避免生成未闭合的环境
            result:insert(block)
            i = i + 1
          end
        else
          result:insert(block)
          i = i + 1
        end
      end

      doc.blocks = result
      return doc
    end
  }
}
