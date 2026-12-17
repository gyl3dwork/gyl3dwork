<div align="center">
  <img src="shots/cover.png" alt="ManualCTK — 桥梁施工结构验算工具箱" width="100%">
</div>

<h1 align="center">ManualCTK</h1>

<p align="center">
  <b>把施工现场最常算的几本规范，做成一台离线的桌面计算器。</b><br>
  模板支架 · 双排作业架 · 型钢悬挑架 · 受弯构件
</p>

<p align="center">
  <img src="https://img.shields.io/badge/平台-Windows%2010%20%2F%2011-0078D4?style=flat-square&logo=windows" alt="平台">
  <img src="https://img.shields.io/badge/.NET-8.0-512BD4?style=flat-square&logo=dotnet" alt=".NET">
  <img src="https://img.shields.io/badge/界面-WPF%20%2B%20Prism-6C2BD9?style=flat-square" alt="WPF">
  <img src="https://img.shields.io/badge/授权-离线机器码-16A34A?style=flat-square" alt="授权">
  <img src="https://img.shields.io/badge/计算核心-有限元矩阵位移法-0F766E?style=flat-square" alt="有限元">
</p>

---

## 它解决什么问题

现场做临时结构方案时，真正耗时间的从来不是那一条公式，而是这三件事：

1. **翻规范找条文** —— 模板支架要看 GB 55023、JT/T 1516，作业架要看 JGJ 130，木方强度还要查 JGJ 162 附录 A。条文散在四五本册子里，还常改版。
2. **算完不知道怎么交** —— 结论、依据条文、利用率散在几张 Excel 里，交审时得重新排版成计算书，图还得另开 CAD 画。
3. **改一个数就要全部重算** —— 步距从 1.5 改成 1.8，面板、纵梁、横梁、立杆、地基一路要重来。

ManualCTK 把这三件事收进同一个窗口：**填参数 → 出验算表（每行带依据条文、需求值、抗力值、利用率、结论）→ 一键导出 Word 计算书，图随书出，也可单独存成 PNG 附在计算书后面。**

---

## 四个模块

| 模块 | 算什么 | 主要依据 | 交付物 |
|---|---|---|---|
| **满堂模板支架**<br>`Formwork` | 扣件式／碗扣式／盘扣式满堂支撑的完整验算 | JT/T 1516-2024、GB 55023-2022 表 4.3.5、JGJ 162-2008 表 A.5、JGJ/T 231-2021 | 面板／纵梁／横梁／立杆验算、构造要求逐项检查、立杆稳定专项、布置图（平面／纵向／横向剖面）、材料数量、6 m 母材下料方案 |
| **双排落地作业架**<br>`WorkScaffold` | 双排落地脚手架的承载力与构造 | JGJ 130-2011 第 5.2／5.6 节、6.1～6.7 节构造 | 13 项结构验算（含连墙件强度与稳定、扣件抗滑、立杆地基）、17 项构造检查、平面与剖面布置图、材料数量与钢管总长 |
| **型钢悬挑架**<br>`CantileverScaffold` | 悬挑段型钢梁、锚固件、卸荷、支承楼板，加上部架体 | JGJ 130-2011 第 5.6 节、5.6.6／5.6.7（锚固件）、6.10.5（锚固长度）、5.2／5.6.10（上部架体） | 悬挑梁抗弯／抗剪／整体稳定、锚固件受拉、卸荷件（钢丝绳或斜撑）、支承楼板局部承压、悬挑段剖面与下撑式剖面、按层分段的材料表 |
| **受弯构件**<br>`Beam` | 1～20 跨连续梁／简支梁，混凝土·钢·木三种材质 | GB 50010-2010（2015 年版）、GB 50017-2017、GB 50005-2017、JGJ 162-2008 表 A.3.1-3 | 内力图、剪力图、荷载图、包络图、截面应力图、影响线、按材质切换的规范验算、两级结果口径（阶段／组合） |

几个刻意的取舍：

- **计算核心统一用有限元**（矩阵位移法），不做三弯矩法之类的简化；连续梁、次梁、立杆的计算长度都走同一套求解器。
- **施工阶段之间不叠加**。一个工况 = 一个施工阶段（"钢筋绑扎前"、"混凝土浇筑前"），各阶段内力独立，程序不会把后一阶段悄悄叠到前一阶段上。
- **活载最不利布置不自动搜索**。程序按你给定的位置算，判断最不利请用「影响线」页签自己看——这样每一份结果的来源都是可追溯的。

---

## 界面

<table>
  <tr>
    <td width="50%"><img src="shots/module-formwork.png" alt="满堂模板支架"><br><sub><b>满堂模板支架</b>：每行验算都带依据条文与利用率条，右侧页签切换验算结果／体型系数／立杆稳定／布置图／材料数量／构造要求</sub></td>
    <td width="50%"><img src="shots/module-workscaffold.png" alt="双排落地作业架"><br><sub><b>双排落地作业架</b>：13 项结构验算 + 17 项构造检查，控制项在顶部口径卡里直接点名</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="shots/module-cantilever.png" alt="型钢悬挑架"><br><sub><b>型钢悬挑架</b>：悬挑梁内力按三支座带弹性支承梁求解，锚固长度与悬挑长度的 1.25 倍关系单列一行判定</sub></td>
    <td width="50%"><img src="shots/module-beam.png" alt="受弯构件"><br><sub><b>受弯构件</b>：左栏按「截面材料 → 结构 → 施工阶段 → 结果」四步建模，右侧八个页签统一跟随两级结果口径</sub></td>
  </tr>
</table>

---

## 使用手册

手册是网页版，按模块分册，含界面地图、参数逐条解释、公式与算例、常见坑：

| 手册 | 链接 |
|---|---|
| 受弯构件（连续梁 / 简支梁） | [manualctk/beam](https://gyl3dwork.github.io/manualctk/beam/) |
| 满堂模板支架 | [manualctk/formwork](https://gyl3dwork.github.io/manualctk/formwork/) |
| 双排落地作业架 | [manualctk/workscaffold](https://gyl3dwork.github.io/manualctk/workscaffold/) |
| 型钢悬挑架 | [manualctk/cantileverscaffold](https://gyl3dwork.github.io/manualctk/cantileverscaffold/) |
| 手册总目录 | [gyl3dwork.github.io](https://gyl3dwork.github.io/) |

软件里的【帮助】按钮会直接打开对应模块的手册，离线时读本地副本，联网时以站点版本为准。

---

## 计算书与图纸

- **Word 计算书**按模块各自的章节结构生成：工程参数 → 结果汇总 → 规范验算（含依据条文与利用率）→ 应力图 → 内力图；标题、表题、条文号都跟着模块和材质变，不需要手工改。
- **图形可单独保存**：每个画图的页签都有「保存为图片」，导出 PNG 后自己附在计算书后面（构造图、节点详图、现场照片都行）。
- **材料数量表**按搭设长度与布置量算，钢管按 6 m 母材、0.5 m 模数出下料方案，木方按定尺接长。

---

## 获取与授权

- 本项目为作者自用与内部交付工具，**源码不公开**。
- **受弯构件模块免费**；满堂模板支架、双排落地作业架、型钢悬挑架三个模块需要授权。
- 授权是**离线**的：授权文件绑定机器码，程序本地做 RSA 签名校验，不联网、不上报任何数据。
- 试用、授权、定制需求，请在 [Issues](https://github.com/gyl3dwork/gyl3dwork/issues) 留言。

---

## 技术栈

`.NET 8` · `WPF` · `Prism`（模块化 + MVVM）· `MaterialDesignInXAML` · `OxyPlot`（内力与布置图）· `OpenXML`（Word 计算书）· 离线授权（RSA-3072 公钥验签）

---

## 免责声明

本软件的计算结果供施工方案编制与内部校核参考。**正式施工方案必须由具备相应资格的注册人员复核签认**；规范版本以工程所在地现行有效版本为准，程序内的条文号与限值请以纸质规范复核。