import { http } from '@kit.NetworkKit';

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

interface PostResponse {
  id: number
  title: string
  body: string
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

      Text('查看详情')
        .fontSize(13)
        .fontColor('#2f6fed')
        .width('100%')
        .textAlign(TextAlign.End)
        .margin({ top: 10 })
    }
    .width('100%')
    .padding(14)
    .borderRadius(10)
    .backgroundColor('#ffffff')
    .margin({ bottom: 10 })
  }
}

@Component
struct NewsDetailPage {
  @Prop item: NewsItem

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          Text(this.item.title)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#222222')
            .width('100%')
            .lineHeight(34)
            .margin({ bottom: 18 })

          Text(this.item.content)
            .fontSize(17)
            .fontColor('#555555')
            .width('100%')
            .lineHeight(29)
        }
        .width('100%')
        .padding(20)
      }
      .width('100%')
      .height('100%')
    }
    .title('新闻详情')
    .backgroundColor('#f4f4f4')
  }
}

@Entry
@Component
struct Index {
  private readonly requestUrl: string = 'https://jsonplaceholder.typicode.com/posts';
  private pathStack: NavPathStack = new NavPathStack();

  @State newsList: NewsItem[] = []
  @State loading: boolean = true
  @State errorMessage: string = ''
  @State selectedNews: NewsItem = new NewsItem(0, '', '')

  aboutToAppear(): void {
    this.loadMockNews()
    this.fetchNetworkNews(false)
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

  private async fetchNetworkNews(showLoading: boolean): Promise<void> {
    if (showLoading) {
      this.loading = true
    }
    this.errorMessage = ''

    const request: http.HttpRequest = http.createHttp()
    try {
      const response: http.HttpResponse = await request.request(this.requestUrl, {
        method: http.RequestMethod.GET,
        expectDataType: http.HttpDataType.STRING,
        connectTimeout: 5000,
        readTimeout: 5000,
        usingCache: false
      })

      if (response.responseCode !== http.ResponseCode.OK) {
        throw new Error('网络请求状态码异常：' + response.responseCode)
      }

      const resultText: string = response.result as string
      const posts: PostResponse[] = JSON.parse(resultText) as PostResponse[]
      if (posts.length === 0) {
        throw new Error('接口未返回新闻数据')
      }

      this.newsList = posts.map((item: PostResponse) =>
        new NewsItem(item.id, item.title, item.body))
      this.errorMessage = ''
    } catch (error) {
      console.error('新闻网络请求失败：' + JSON.stringify(error))
      this.errorMessage = '网络请求失败，当前继续显示本地中文新闻'
    } finally {
      request.destroy()
      if (showLoading) {
        this.loading = false
      }
    }
  }

  private openNewsDetail(item: NewsItem): void {
    this.selectedNews = item
    this.pathStack.pushPathByName('NewsDetail', item)
  }

  @Builder
  pageMap(name: string) {
    if (name === 'NewsDetail') {
      NewsDetailPage({ item: this.selectedNews })
    }
  }

  build() {
    Navigation(this.pathStack) {
      Scroll() {
        Column() {
          Row({ space: 10 }) {
            Text('课程新闻')
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor('#222222')
              .layoutWeight(1)

            Button('刷新网络数据')
              .fontSize(13)
              .height(34)
              .fontColor('#ffffff')
              .backgroundColor('#2f6fed')
              .onClick(() => {
                this.fetchNetworkNews(true)
              })
          }
          .width('100%')
          .margin({ bottom: 12 })

          if (this.errorMessage.length > 0) {
            Text(this.errorMessage)
              .fontSize(14)
              .fontColor('#c0392b')
              .width('100%')
              .padding(12)
              .borderRadius(8)
              .backgroundColor('#fdeceb')
              .margin({ bottom: 12 })
          }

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
          } else {
            ForEach(this.newsList, (item: NewsItem) => {
              Column() {
                PostCard({ item: item })
              }
              .width('100%')
              .onClick(() => {
                this.openNewsDetail(item)
              })
            }, (item: NewsItem) => item.id.toString())
          }
        }
        .width('100%')
        .padding(12)
      }
      .width('100%')
      .height('100%')
    }
    .title('MyApplication3 新闻列表')
    .titleMode(NavigationTitleMode.Mini)
    .mode(NavigationMode.Stack)
    .navDestination(this.pageMap)
    .width('100%')
    .height('100%')
    .backgroundColor('#f4f4f4')
  }
}
