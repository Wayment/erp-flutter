//
//  MKExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit
import RxSwift

public struct MKWrapper<Base> {
    public let base: Base
    public init(_ base: Base) {
        self.base = base
    }
}

public protocol MKCompatible: AnyObject { }

public protocol MKCompatibleValue { }

extension MKCompatible {
    public var mk: MKWrapper<Self> {
        get { MKWrapper(self) }
        set { }
    }

    public static var mk: MKWrapper<Self>.Type {
        get { MKWrapper<Self>.self }
        set { }
    }
}

extension MKCompatibleValue {
    public var ve: MKWrapper<Self> {
        get { MKWrapper(self) }
        set { }
    }
}

extension UIViewController: MKCompatible { }
extension UIColor: MKCompatible { }
extension UIImage: MKCompatible { }
extension UIView: MKCompatible { }
extension UIApplication: MKCompatible { }


public func MKMainAsync(after: TimeInterval = 0, handler: @escaping (() -> Void)) {
    if after > 0 {
        DispatchQueue.main.asyncAfter(deadline: .now() + after) {
            handler()
        }
    } else {
        if Thread.isMainThread {
            handler()
        } else {
            DispatchQueue.main.async {
                handler()
            }
        }
    }
}

public func MKGlobalAsync(after: TimeInterval = 0, handler: @escaping (() -> Void)) {
    if after > 0 {
        DispatchQueue.global().asyncAfter(deadline: .now() + after) {
            handler()
        }
    } else {
        DispatchQueue.global().async {
            handler()
        }
    }
}


/// 主线程快速节流
extension ObservableType {

    public func mainThrottle(_ second: Int) -> Observable<Element> {
        throttle(.seconds(second), scheduler: MainScheduler())
    }
    
}
