// @license-start
// Based on a template by OrangeX4, licensed under MIT.
// Copyright (c) 2024 OrangeX4
// Copyright (c) 2025 JasonZhaoWW (Modifications)
// @license-end

#import "layouts/doc.typ": doc
#import "layouts/mainmatter.typ": mainmatter
#import "pages/fonts-display-page.typ": fonts-display-page
#import "pages/cover.typ": cover

#import "pages/outline-page.typ": outline-page
#import "utils/custom-numbering.typ": custom-numbering
#import "utils/custom-heading.typ": active-heading, current-heading, heading-display
#import "@preview/i-figured:0.2.4": show-equation, show-figure
#import "utils/style.typ": 字体, 字号

#let indent = h(2em)

// 使用函数闭包特性，通过 `documentclass` 函数类进行全局信息配置，然后暴露出拥有了全局配置的、具体的 `layouts` 和 `templates` 内部函数。
#let document(
  fonts: (:), // 字体，应传入「宋体」、「黑体」、「楷体」、「仿宋」、「等宽」
  info: (:),
) = {
  // 默认参数
  fonts = 字体 + fonts
  info = (
    (
      course: "课程报告",
      title: ("基于 Typst 的", "北京交通大学报告"),
      student-id: "55555555",
      author: "Jason",
      submit-date: datetime.today(),
    )
      + info
  )

  return (
    // 将传入参数再导出
    fonts: fonts,
    info: info,
    // 页面布局
    doc: (..args) => {
      doc(
        ..args,
        info: info + args.named().at("info", default: (:)),
      )
    },
    mainmatter: (..args) => {
      mainmatter(
        ..args,
        fonts: fonts + args.named().at("fonts", default: (:)),
      )
    },
    // 字体展示页
    fonts-display-page: (..args) => {
      fonts-display-page(
        twoside: twoside,
        ..args,
        fonts: fonts + args.named().at("fonts", default: (:)),
      )
    },
    // 封面页，通过 type 分发到不同函数
    cover: (..args) => {
      cover(
        ..args,
        fonts: fonts + args.named().at("fonts", default: (:)),
        info: info + args.named().at("info", default: (:)),
      )
    },
    // 目录页
    outline-page: (..args) => {
      outline-page(
        ..args,
        fonts: fonts + args.named().at("fonts", default: (:)),
      )
    },
  )
}
