# quarto-tongji-thesis

A [Quarto](https://quarto.org/) template for thesis of Tongji University. Modified from [marquistj13/TongjiThesis](https://github.com/marquistj13/TongjiThesis).

## Creating a New Article

To create a new article using this format:

```bash
quarto use template haiiliin/quarto-tongji-thesis
```

This will create a new directory with an example document that uses this format.

## Using with an Existing Document

To add this format to an existing document:

```bash
quarto add haiiliin/quarto-tongji-thesis
```

Then, add the format to your document options:

```yaml
format:
  tongji-thesis-pdf: default
```

## Options

- `title`: 中文标题
- `titlewidth`: 中文标题宽度，默认 `\textwidth`
- `headingtitle`: 中文页眉标题
- `abstract`: 中文摘要
- `keywords`: 中文关键词
- `author`: 中文作者
- `studentnumber`: 学号
- `cmajorcategory`: 专业类别
- `cmajorfirst`: 一级专业
- `cmajorsecond`: 二级专业
- `cmajorfield`: 研究方向
- `cdepartment`: 院系
- `cjointdepartment`: 联合培养单位
- `csupervisor`: 导师
- `cassosupervisor`: 副导师
- `cfunds`: 基金
- `etitle`: English title
- `etitlewidth`: 英文标题宽度，默认 `\textwidth`
- `eauthor`: English author
- `eabstract`: English abstract
- `ekeywords`: English keywords
- `emajorcategory`: English major category
- `emajorfirst`: English major first
- `emajorsecond`: English major second
- `emajorfield`: English major field
- `edepartment`: English department
- `ejointdepartment`: English joint department
- `esupervisor`: English supervisor
- `eassosupervisor`: English associate supervisor
- `efunds`: English funds
- `denotation`: List of notations in the `denotation` environment
- `acknowledgement`: Acknowledgement
- `resume`: Resume
