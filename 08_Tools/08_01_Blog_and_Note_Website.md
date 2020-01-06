# 1. 方式介绍

- 搭建方式
  - 服务端：Github wiki功能
  - 本地：
    - Git 版本控制工具
    - Typora Markdown编辑器

- 链接：
  - [blog](https://github.com/sukepp/blog/wiki)
  - [note](https://github.com/sukepp/note/wiki)

# 2. 使用原因

- blog

  - 其他方式的缺点与坎坷

    - CSDN，简书等博客网站

      这些网站对Markdown语法的支持并不完善，编辑时的用户体验个人感觉不是非常友好，但是CSDN支持导入Markdown，所以也可以后期直接导入CSDN。

    - Hexo, Hugo等静态网站模板

      曾经尝试Hugo模板，本地搭建成功，但是传到Github后显示出现不一致的问题，不希望继续纠缠，否则会陷入自我智商的怀疑之中。

    - Github issues功能

      使用issues无法通过git进行版本控制，而且issues的在线输入框也非常小。

  - Github wiki的优点

    - 对Markdown完美的支持。
    - 界面美观，用户体验非常友好。
    - 可以通过git进行版本控制。

- note

  - 其他方式的缺点与坎坷

    - 有道云笔记，印象笔记

      曾经使用有道云笔记，加载时间有时候会慢到令人发指，而且有广告。

    - OneNote

      输入法切换时会有字体bug，界面排版个人感觉不是非常友好，导入导出格式支持不完善。但是我的一些生活琐碎笔记仍然使用OneNote，优点是记录方便。

    - Gitbook

      新版Gitbook对笔记导入导出支持不完善，有些交互方式比较奇葩。

    - Github issues功能

      使用issues无法通过git进行版本控制，而且issues的在线输入框也非常小。

  - Github wiki的优点

    - 对Markdown完美的支持。
    - 界面美观，用户体验非常友好。
    - 可以通过git进行版本控制。

# 3. 搭建方法（以note为例）

## 3.1. 创建Git仓库和相应的wiki仓库

- 在Github官网上，登录到自己的账号后即刻通过界面进行创建普通的个人仓库，命名无所谓，如note。

- 点击创建的仓库，然后选择导航栏的wiki子选项，创建第一个wiki，此时才会创建wiki的仓库，仓库名显示在右下角，如：

  ```
  https://github.com/sukepp/note.wiki.git
  ```

## 3.2. 在本地克隆仓库

- 假设已经安装了git，目前需要克隆上一步生成的wiki仓库，如：

  ```bash
  git clone https://github.com/sukepp/note.wiki.git Note
  ```

  此时会在当前目录创建一个Note文件夹，该文件夹就是本地的Git仓库。

- 进入该文件夹，已经可以通过终端进行文档创建与编辑，但是我觉得Markdown实时预览的方式比较友好，所以我进一步选择了Typora作为我的编辑器，这个编辑器的界面和用户交互简直是堪称完美！

## 3.3. 使用Markdown编辑器进行文档创建与编辑

打开编辑器，打开本地Git仓库文件夹，创建你需要的文档即可。

## 3.4. 远程同步

通过Git进行同步，如：

```bash
git add .
git commit -m "Init."
git push
```

## 注意：

> 1. 系统创建的Home.md相当于index.html，改了会发生界面变化。
> 2. Github wiki界面右侧栏的Pages，会按命名升序显示仓库中的所有md文件，如果文件重名只会显示第一个检测到的md文档。
> 3. 尽管Pages看似是顺序结构，但是可以利用wiki仓库可以记录结构的梳理，创建不同文件夹进行文档管理，使之成为树形结构。通过home.md进行目录索引会方便很多。
> 4. 如果在文档中插入图片或者其他多媒体资源，需要注意这些资源的导入问题，否则会引起url查询失败问题。

# 4. 感想与思考

- Github wiki就像是一本书，Pages就是每一页，Home.md就是目录，Pages是list结构，目录是一种tree结构，通过tree查找复杂度（O(log(N))）会远远小于使用list查找复杂度（O(N)）。
- 未避免命名冲突，文件采用目录编号（多级） + 文件编号命名，这个类似于Java中为了避免类的命名冲突采用Package命名规则。
- Home.md中超链接中使用了简化命名，因为已经具备了层次结构，不需要再规避命名冲突，所以显示的只是简化命名，但是实际链接仍然是复杂命名，此处用到了OOP中封装的思想，用户并不需要了解到底层命名的复杂操作。

- 虽然说没有绝对的权威，但是查询资料时还是尽量要找相对权威一些的网站或个人，比如说工具官网或者源码，避免多走弯路。