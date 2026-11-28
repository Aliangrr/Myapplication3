class NewsItem {
  id: number
  title: string
  content: string

  constructor(id: number, title: string, content: string) {
    this.id = id
    this.title = title
    this.content = content
  }
}

@Component
struct PostCard {
  @Prop item: NewsItem

  build() {
    Column() {
      Text(this.item.title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#222222')
        .width('100%')
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ bottom: 8 })

      Text(this.item.content)
        .fontSize(14)
        .fontColor('#666666')
        .width('100%')
        .lineHeight(21)
        .maxLines(3)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%')
    .padding(14)
    .borderRadius(10)
    .backgroundColor('#ffffff')
    .margin({ bottom: 10 })
  }
}

@Entry
@Component
struct Index {
  @State newsList: NewsItem[] = []
  @State loading: boolean = true
  @State errorMessage: string = ''

  aboutToAppear(): void {
    this.loadMockNews()
  }

  private createMockNews(): NewsItem[] {
    return [
      new NewsItem(1, '鸿蒙系统新版本更新，新增多项实用组件',
        '本次更新优化了Navigation路由能力，修复预览器部分兼容性问题，开发者调试效率提升。'),
      new NewsItem(2, 'DevEco Studio调试小技巧分享',
        '清理缓存、关闭hvigor守护进程可以大幅减少预览构建失败的问题。'),
      new NewsItem(3, 'ArkTS状态管理基础讲解',
        '@State装饰器用于页面内状态，数据变化自动驱动UI刷新，是鸿蒙开发核心知识点。'),
      new NewsItem(4, 'HarmonyOS组件容器介绍',
        'Column、Row、Scroll是最常用的容器组件，用来搭建页面布局结构。'),
      new NewsItem(5, 'Navigation路由使用说明',
        'Navigation可以实现页面跳转，本项目后续可以扩展点击新闻卡片跳转详情页。'),
      new NewsItem(6, '网络请求NetworkKit使用要点',
        '请求结束必须调用destroy释放资源，避免内存泄漏。'),
      new NewsItem(7, '课程大作业规范提醒',
        '项目需要独立开发，做好Git提交记录，代码规范清晰。'),
      new NewsItem(8, 'ArkTS代码规范',
        '变量命名使用驼峰，增加注释，便于阅读和老师评审。')
    ]
  }

  private loadMockNews(): void {
    this.loading = true
    this.errorMessage = ''

    try {
      this.newsList = this.createMockNews()
    } catch (error) {
      console.error('模拟新闻加载失败：' + JSON.stringify(error))
      this.errorMessage = '本地新闻加载失败，请查看日志'
    } finally {
      this.loading = false
    }
  }

  build() {
    Scroll() {
      Column() {
        if (this.loading) {
          Column({ space: 12 }) {
            LoadingProgress()
              .width(36)
              .height(36)
              .color('#2f6fed')

            Text('加载中...')
              .fontSize(16)
              .fontColor('#666666')
          }
          .width('100%')
          .margin({ top: 60 })
        } else if (this.errorMessage.length > 0) {
          Text(this.errorMessage)
            .fontSize(16)
            .fontColor('#c0392b')
            .width('100%')
            .textAlign(TextAlign.Center)
            .margin({ top: 60 })
        } else {
          ForEach(this.newsList, (item: NewsItem) => {
            PostCard({ item: item })
          }, (item: NewsItem) => item.id.toString())
        }
      }
      .width('100%')
      .padding(12)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f4f4f4')
  }
}
