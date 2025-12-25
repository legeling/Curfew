//
//  QuoteService.swift
//  Curfew
//
//  暖心文案服务 - 提供每日睡眠鼓励
//

import Foundation

struct Quote {
    let zh: String
    let en: String
}

class QuoteService {
    static let shared = QuoteService()
    
    // 获取今日文案
    func getTodayQuote() -> String {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        let index = dayOfYear % quotes.count
        let quote = quotes[index]
        
        // 根据当前语言返回
        if LanguageManager.shared.languageCode == "zh-Hans" {
            return quote.zh
        } else {
            return quote.en
        }
    }
    
    private let quotes: [Quote] = [
        // 诗意与名言
        Quote(zh: "今晚的休息，是为了明日更好的启程。", en: "Rest tonight, for a better journey tomorrow."),
        Quote(zh: "睡眠是金链子，把身体和健康系在一起。", en: "Sleep is the golden chain that ties health and our bodies together."),
        Quote(zh: "日出而作，日入而息。顺应自然，方得安宁。", en: "Work with the sun, rest with the moon. Harmony brings peace."),
        Quote(zh: "哪怕是太阳，也需要在夜晚黯淡光芒。", en: "Even the sun needs to set to shine again."),
        Quote(zh: "在这宁静的夜晚，世界在修复，你也是。", en: "In this quiet night, the world heals, and so do you."),
        Quote(zh: "梦境是灵魂的游乐场，快去入场吧。", en: "Dreams are the playground of the soul. Go ahead and enter."),
        Quote(zh: "没有什么问题是一夜好眠解决不了的。", en: "There is no problem that a good night's sleep cannot help."),
        Quote(zh: "给大脑放个假，它已经辛苦一天了。", en: "Give your brain a vacation; it has worked hard all day."),
        Quote(zh: "最好的养生，是睡个好觉。", en: "The best wellness practice is a good night's sleep."),
        Quote(zh: "月亮不睡我不睡？不，月亮其实很早就睡了。", en: "The moon sleeps early to shine bright at night. So should you."),
        
        // 鼓励与关怀
        Quote(zh: "工作永远做不完，但今天是有限的。", en: "Work serves life, not the other way around."),
        Quote(zh: "你已经做得很好了，现在请照顾好自己。", en: "You've done enough today. Now, take care of yourself."),
        Quote(zh: "放下焦虑，拥抱枕头。", en: "Drop the anxiety, embrace the pillow."),
        Quote(zh: "爱自己，从按时睡觉开始。", en: "Loving yourself starts with sleeping on time."),
        Quote(zh: "所有的努力，都需要健康的身体来承载。", en: "All efforts need a healthy body to sustain them."),
        Quote(zh: "无论今天发生了什么，都已过去。晚安。", en: "Whatever happened today is past. Good night."),
        Quote(zh: "明天又是新的一天，充满无限可能。", en: "Tomorrow is a new day with infinite possibilities."),
        Quote(zh: "把烦恼关机，如你此刻关上的电脑。", en: "Shut down your worries, just like you shut down your computer."),
        Quote(zh: "在这个快节奏的世界里，慢下来睡觉是一种智慧。", en: "In a fast-paced world, slowing down to sleep is wisdom."),
        Quote(zh: "对自己温柔一点，早点休息吧。", en: "Be gentle with yourself. Rest early."),
        
        // 科学与益处
        Quote(zh: "睡眠是大脑的清洁工，扫除一天的疲惫。", en: "Sleep cleanses the brain of the day's fatigue."),
        Quote(zh: "深度睡眠是身体最好的修复剂。", en: "Deep sleep is the body's best restorative medicine."),
        Quote(zh: "想要变聪明？睡个好觉吧。", en: "Want to be smarter? Get a good night's sleep."),
        Quote(zh: "充足的睡眠能让你的免疫系统更强大。", en: "Sufficient sleep makes your immune system stronger."),
        Quote(zh: "每一个细胞都在等待这场夜的修复。", en: "Every cell is waiting for this nightly repair."),
        Quote(zh: "睡得好，是为了醒来时更清醒。", en: "Sleep well to wake up clearer."),
        Quote(zh: "好的睡眠是创意的源泉。", en: "Good sleep is the source of creativity."),
        Quote(zh: "通过睡眠充电，明天满血复活。", en: "Recharge through sleep, resurrect fully tomorrow."),
        Quote(zh: "你的记忆需要在睡眠中巩固。", en: "Your memories need sleep to consolidate."),
        Quote(zh: "保持年轻的秘诀：每晚8小时。", en: "The secret to staying young: 8 hours a night."),
        
        // 文艺与意境
        Quote(zh: "星河滚烫，不如梦里花香。", en: "The galaxy is hot, but dreams are sweet."),
        Quote(zh: "且将新火试新茶，诗酒趁年华，睡觉趁当下。", en: "Seize the day for poetry and wine, seize the moment for sleep."),
        Quote(zh: "晚风既然吹过，就让往事随风。", en: "Since the night wind blows, let the past go with it."),
        Quote(zh: "枕头里藏着发霉的梦，晒一晒就好了。", en: "Pillows hide dusty dreams; air them out in sleep."),
        Quote(zh: "去见周公，胜过在那苦想不通。", en: "Meeting the Sandman is better than overthinking."),
        Quote(zh: "在这个深夜，愿你被温柔以待。", en: "In this deep night, may you be treated gently."),
        Quote(zh: "关灯，是给世界的一个吻。", en: "Turning off the light is a kiss to the world."),
        Quote(zh: "睡个好觉，是给明天最好的礼物。", en: "A good sleep is the best gift for tomorrow."),
        Quote(zh: "黑夜给了我黑色的眼睛，我却用它来闭目养神。", en: "The night gave me dark eyes, but I use them to rest."),
        Quote(zh: "愿你今夜无梦，一觉天明。", en: "May you have a dreamless sleep until dawn."),
        
        // 幽默与调侃
        Quote(zh: "被窝是天堂在人间的办事处。", en: "The duvet is Heaven's branch office on Earth."),
        Quote(zh: "不仅要努力赚钱，还要努力睡觉。", en: "Work hard for money, work harder for sleep."),
        Quote(zh: "熬夜是在透支明天的快乐。", en: "Staying up late is overdrawing tomorrow's happiness."),
        Quote(zh: "现在的早睡，是为了以后能跳更久的广场舞。", en: "Sleep early now to dance longer later."),
        Quote(zh: "为了发际线，请放下手机。", en: "For the sake of your hairline, put down the phone."),
        Quote(zh: "手机有电，你的电量已不足。", en: "Phone battery full, your battery low."),
        Quote(zh: "无论你多忙，工作是做不完的，但命是自己的。", en: "Work is endless, but your life is yours."),
        Quote(zh: "老板在睡觉，你为什么还在工作？", en: "The boss is sleeping, why are you still working?"),
        Quote(zh: "早睡早起，做个狠人。", en: "Early to bed, early to rise, be a legend."),
        Quote(zh: "没有什么比躺平更舒服的了，如果有，那就是躺着睡着。", en: "Nothing is comfier than lying down, except falling asleep.")
    ]
}
