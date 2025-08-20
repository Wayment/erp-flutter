//
//  KeenUtils.swift
//  KeenCodeUnit
//
//  Created by chongzone on 2021/3/16.
//

import UIKit



extension String {
    
    /// 截取特定范围的字符串 索引从 0 开始
    /// - Parameters:
    ///   - location: 开始的索引位置
    ///   - length: 截取长度
    /// - Returns: 字符串
    public func substring(at location: Int, length: Int) -> String {
        if location > self.count || (location+length > self.count) {
            assert(location < self.count && location+length <= self.count, "越界, 检查设置的范围")
        }
        var subStr: String = ""
        for idx in location..<(location+length) {
            subStr += self[self.index(self.startIndex, offsetBy: idx)].description
        }
        return subStr
    }
}


extension CALayer {
    
    /// 基础动画配置 默认配置: 执行 1 次 时长 2s 无延迟 效果慢进慢出
    /// - Parameters:
    ///   - keyPath: 动画类型
    ///   - fromValue: 开始值
    ///   - toValue: 结束值
    ///   - duration: 动画持续时间 单位 s
    ///   - delay: 延迟时间 单位 s
    ///   - repeatCount: 动画重复次数
    ///   - fillMode: 动画填充模式 默认 forwards
    ///   - speed: 动画速度 默认 1.0 若速度为 0 且设置对应的 timeOffset 则可暂停动画
    ///   - timeOffset: 附加的偏移量 默认 0
    ///   - repeatDuration: 动画重复的时长 默认 0
    ///   - autoreverses: 动画结束是否自动反向运动 默认 false
    ///   - isCumulative: 是否累计动画 默认 false
    ///   - removedOnCompletion: 结束后是否回到原状态 默认 false
    ///   - option: 动画的控制方式
    ///   - animationKey: 控制动画执行对应的key
    public func basicAnimationKeyPath(
        keyPath: String,
        fromValue: Any?,
        toValue: Any?,
        duration: TimeInterval = 2.0,
        delay: TimeInterval = 0,
        repeatCount: Float = 1,
        fillMode: CAMediaTimingFillMode = .forwards,
        speed: Float = 1.0,
        timeOffset: TimeInterval = 0,
        repeatDuration: TimeInterval = 0,
        autoreverses: Bool = false,
        isCumulative: Bool = false,
        removedOnCompletion: Bool = false,
        option: CAMediaTimingFunctionName = .default,
        animationKey: String?
    ) {
        let animation: CABasicAnimation = CABasicAnimation()
        animation.beginTime = delay + self.convertTime(CACurrentMediaTime(), to: nil)
        
        if let fValue = fromValue { animation.fromValue = fValue }
        if let tValue = toValue { animation.toValue = tValue }
        
        animation.keyPath = keyPath
        animation.duration = duration
        animation.fillMode = fillMode
        animation.repeatCount = repeatCount
        animation.autoreverses = autoreverses
        
        animation.speed = speed
        animation.timeOffset = timeOffset
        animation.repeatDuration = repeatDuration
        
        animation.isCumulative = isCumulative
        animation.isRemovedOnCompletion = removedOnCompletion
        animation.timingFunction = CAMediaTimingFunction(name: option)
        self.add(animation, forKey: animationKey)
    }
}
