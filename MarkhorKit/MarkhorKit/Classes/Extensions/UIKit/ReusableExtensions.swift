//
//  ReusableExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit

public protocol Reusable: AnyObject {
    static var reuseIdentifier: String { get }
}

public protocol NibReusable: Reusable {
    static var nib: UINib { get }
}

public struct Rd<Base> {
    public let base: Base
    public init(_ base: Base) {
        self.base = base
    }
}

extension Rd where Base: DispatchQueue {
    func safeAsync(_ block: @escaping () -> Void) {
        if base === DispatchQueue.main && Thread.isMainThread {
            block()
        } else {
            base.async { block() }
        }
    }
}

extension NSObject: RDProtocol {}

public protocol RDProtocol {}

extension RDProtocol {
    public var rd: Rd<Self> {
        return Rd(self)
    }

    public static var rd: Rd<Self>.Type {
        return Rd.self
    }
}

public extension Reusable {
    static var reuseIdentifier: String {
        return String(describing: Self.self)
    }
}

public extension NibReusable {
    static var nib: UINib {
        let bundle: Bundle
        let classBundle = Bundle(for: Self.self)
        let module = NSStringFromClass(Self.self).components(separatedBy: ".").first ?? ""
        if let bundleURL = classBundle.url(forResource: module, withExtension: "bundle") {
            bundle = Bundle(url: bundleURL) ?? classBundle
        } else {
            bundle = classBundle
        }
        return UINib(nibName: String(describing: Self.self), bundle: bundle)
    }
}

public enum UICollectionSupplementaryElementKind {
    case header
    case footer

    public var value: String {
        switch self {
        case .header: return UICollectionView.elementKindSectionHeader
        case .footer: return UICollectionView.elementKindSectionFooter
        }
    }
}

// MARK: - Load Nib

public extension Rd where Base: UIView & NibReusable {

    static func loadFromNib() -> Base {
        return Base.nib.instantiate(withOwner: nil, options: nil)[0] as! Base // swiftlint:disable:this force_cast
    }

    static func loadFromNib(owner: Any) -> UIView {
        return Base.nib.instantiate(withOwner: owner, options: nil)[0] as! UIView // swiftlint:disable:this force_cast
    }
}

// MARK: - UICollectionView

public extension Rd where Base: UICollectionView {

    func register<T: UICollectionViewCell>(reusableCell cellType: T.Type) where T: Reusable {
        base.register(T.self, forCellWithReuseIdentifier: T.reuseIdentifier)
    }

    func register<T: UICollectionViewCell>(reusableCell cellType: T.Type) where T: NibReusable {
        base.register(T.nib, forCellWithReuseIdentifier: T.reuseIdentifier)
    }

    func dequeueReusableCell<T: UICollectionViewCell>(for indexPath: IndexPath) -> T where T: Reusable {
        guard let cell = base.dequeueReusableCell(withReuseIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
            fatalError("Could not dequeue reusable cell with identifier: \(T.reuseIdentifier)")
        }
        return cell
    }

    func registerReusableSupplementaryView<T: UICollectionReusableView>(ofKind elementKind: UICollectionSupplementaryElementKind, viewType: T.Type) where T: NibReusable {
        base.register(T.nib, forSupplementaryViewOfKind: elementKind.value, withReuseIdentifier: T.reuseIdentifier)
    }

    func registerReusableSupplementaryView<T: UICollectionReusableView>(ofKind elementKind: UICollectionSupplementaryElementKind, viewType: T.Type) where T: Reusable {
        base.register(T.self, forSupplementaryViewOfKind: elementKind.value, withReuseIdentifier: T.reuseIdentifier)
    }

    func dequeueReusableSupplementaryView<T: UICollectionReusableView>(ofKind elementKind: UICollectionSupplementaryElementKind, for indexPath: IndexPath) -> T where T: Reusable {
        guard let view = base.dequeueReusableSupplementaryView(ofKind: elementKind.value, withReuseIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
            fatalError("Could not dequeue reusable supplementary view with identifier: \(T.reuseIdentifier)")
        }
        return view
    }

    func dequeueReusableSupplementaryView<T: UICollectionReusableView>(ofKind elementKind: String, for indexPath: IndexPath) -> T where T: Reusable {
        guard let view = base.dequeueReusableSupplementaryView(ofKind: elementKind, withReuseIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
            fatalError("Could not dequeue reusable supplementary view with identifier: \(T.reuseIdentifier)")
        }
        return view
    }
}

// MARK: - UITableView

public extension Rd where Base: UITableView {

    func register<T: UITableViewCell>(reusableCell cellType: T.Type) where T: Reusable {
        base.register(T.self, forCellReuseIdentifier: T.reuseIdentifier)
    }

    func register<T: UITableViewCell>(reusableCell cellType: T.Type) where T: NibReusable {
        base.register(T.nib, forCellReuseIdentifier: T.reuseIdentifier)
    }

    func dequeueReusableCell<T: UITableViewCell>(for indexPath: IndexPath) -> T where T: Reusable {
        guard let cell = base.dequeueReusableCell(withIdentifier: T.reuseIdentifier, for: indexPath) as? T else {
            fatalError("Could not dequeue reusable cell with identifier: \(T.reuseIdentifier)")
        }
        return cell
    }

    func dequeueReusableCell<T: UITableViewCell>() -> T where T: Reusable {
        guard let cell = base.dequeueReusableCell(withIdentifier: T.reuseIdentifier) as? T else {
            fatalError("Could not dequeue reusable cell with identifier: \(T.reuseIdentifier)")
        }
        return cell
    }

    func registerHeaderFooter<T: UITableViewHeaderFooterView>(_ viewType: T.Type) where T: Reusable {

        base.register(T.self, forHeaderFooterViewReuseIdentifier: T.reuseIdentifier)
    }

    func registerHeaderFooter<T: UITableViewHeaderFooterView>(_ viewType: T.Type) where T: NibReusable {

        base.register(T.nib, forHeaderFooterViewReuseIdentifier: T.reuseIdentifier)
    }

    func dequeueReusableHeaderFooter<T: UITableViewHeaderFooterView>() -> T where T: Reusable {

        guard let view = base.dequeueReusableHeaderFooterView(withIdentifier: T.reuseIdentifier) as? T else {
            fatalError("Could not dequeue headerfooter view with identifier: \(T.reuseIdentifier)")
        }

        return view
    }
}

class RDEmptyCollectionHeaderView: UICollectionReusableView, Reusable {}
class RDEmptyCollectionFooterView: UICollectionReusableView, Reusable {}

class RDEmptyCollectionViewCell: UICollectionViewCell, Reusable {}
class RDEmptyTableViewCell: UITableViewCell, Reusable {}

class RDEmptyTableViewHeaderFooterView: UITableViewHeaderFooterView, Reusable {}
