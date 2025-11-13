// @license-start
// Based on a template by OrangeX4, licensed under MIT.
// Copyright (c) 2024 OrangeX4
// Copyright (c) 2025 JasonZhaoWW (Modifications)
// @license-end

#import "../utils/datetime-display.typ": datetime-display
#import "../utils/style.typ": 字体, 字号

// 报告封面
#let cover(
  // document 传入的参数
  fonts: (:),
  info: (:),
  // 其他参数
  stoke-width: 0.5pt,
  min-title-lines: 2,
  info-inset: (x: 0pt, bottom: 1pt),
  info-key-width: 72pt,
  column-gutter: -3pt,
  row-gutter: 11.5pt,
  bold-info-keys: ("title",),
  bold-level: "bold",
  datetime-display: datetime-display,
) = {
  // 1.  默认参数
  fonts = 字体 + fonts
  info = (
    (
      course: "课程报告",
      title: "基于 Typst 的北京交通大学报告",
      student-id: "55555555",
      author: "Jason",
      submit-date: datetime.today(),
    )
      + info
  )

  // 2.  对参数进行处理
  // 2.1 如果是字符串，则使用换行符将标题分隔为列表

  // 2.3 处理提交日期
  if type(info.submit-date) == datetime {
    info.submit-date = datetime-display(info.submit-date)
  }

  // 3.  内置辅助函数
  let info-key(body) = {
    rect(
      width: 100%,
      inset: info-inset,
      stroke: none,
      text(
        font: fonts.at("宋体"),
        weight: "black",
        size: 字号.三号,
        body,
      ),
    )
  }

  let info-value(body) = {
    // 注意：不再使用 set align(center) 在全局设置对齐，而是让 rect 内部居中。
    rect(
      width: 100%,
      inset: info-inset,
      stroke: (bottom: stoke-width + black),
      text(
        font: fonts.at("宋体"),
        size: 字号.三号,
        weight: "regular",
        bottom-edge: "descender",
        body,
      ),
    )
  }

  // 4.  正式渲染

  // 居中对齐
  set align(center)

  // 匿名化处理去掉封面标识

  // 封面图标
  v(52pt)
  // 调整一下左边的间距
  pad(image("../assets/logo.png"))
  v(52pt)


  // 将中文之间的空格间隙从 0.25 em 调整到 0.5 em
  text(size: 字号.一号, font: fonts.宋体, spacing: 200%, weight: "bold")[#info.course]
  v(20pt)
  text(size: 字号.二号, font: fonts.宋体, spacing: 200%, weight: "bold")[#info.title]

  v(150pt)

  block(
    width: 318pt,
    grid(
      // 关键修改：改为 2 列布局
      columns: (info-key-width, 1fr),
      column-gutter: column-gutter,
      row-gutter: row-gutter,

      // --- 第 1 行: 姓名 ---
      info-key("姓名"), info-value(info.author),

      // --- 第 2 行: 学号 ---
      info-key("学号"), info-value(info.student-id),

      // --- 第 3 行: 日期 ---
      info-key("日期"), info-value(info.submit-date),
    ),
  )
}
