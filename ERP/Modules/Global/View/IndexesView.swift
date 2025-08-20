
import UIKit
import MarkhorKit
import SnapKit
import AudioToolbox

extension IndexesView{
    public struct Item {
        public var title:String?
        public var icon:UIImage?
        public var font:UIFont
        public var color:UIColor
        public var size:CGSize
        
        public init(title:String?, icon:UIImage? = nil) {
            self.title = title
            self.icon = icon
            self.font = .semibold(10)
            self.color = .hex(0x7C7975)
            self.size = CGSize(width: 14, height: 14)
        }
    }
}

public class IndexesView: UIView {
    /// 索引
    open var items:[Item] = [] {
        didSet {
            reloadData()
            lastIndex = items.count - 1
        }
    }
    /// 选中
    open var selectIndex:Int = -1 {
        didSet {
            guard selectIndex >= 0 else { return }
            highlighting( highlight(with: selectIndex) )
        }
    }
    /// 设置起始选项 - 当选中的<firstIndex时候不显示 HUD
    open var firstIndex = 0
    /// 设置起始选项 - 当选中>lastIndex的时候不显示 HUD
    open var lastIndex = 0
    open var selectHandler:((_ item:Item, _ index:Int)->Void)?
    
    lazy var stack:UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.distribution = .fillProportionally
        stackView.spacing = 6
        return stackView
    }()
    // - HUD
    var hud: IndexesViewHUD?
    
    func makeHUD() -> IndexesViewHUD {
        let newHud = IndexesViewHUD()
        superview?.addSubview(newHud)
        guard let btn = stack.arrangedSubviews.filter({ ($0 as! UIButton).isSelected }).first else {
            return newHud
        }
        newHud.snp.makeConstraints { make in
            make.right.equalTo(self.snp.left).offset(-10)
            make.centerY.equalTo(btn)
            make.width.equalTo(60)
            make.height.equalTo(50)
        }
        return newHud
    }

    override public init(frame: CGRect) {
        super.init(frame: frame)
        makeUI()
    }
    required public init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        makeUI()
    }
    override public func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        highlight(with: touches)
    }
    override public func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        highlight(with: touches)
    }
    override public func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard selectIndex >= 0 else { return }
        selectIndex = -1
        hud?.animationFade(true, completion: { [weak self] in
            self?.hud = nil
        })
        stack.arrangedSubviews.forEach({ ($0 as? UIButton)?.isSelected = false })
    }
    override public func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.touchesCancelled(touches, with: event)
    }
}

//MARK:--- highlight ----------
extension IndexesView {
    func makeUI() {
        self.backgroundColor = .clear
        self.addSubview(stack)
        stack.snp.makeConstraints { make in
            make.right.equalTo(-8)
            make.left.equalTo(8)
            make.top.bottom.equalToSuperview()
        }
    }
    
    func reloadData(){
        stack.arrangedSubviews.forEach{ $0.removeFromSuperview() }
        for (i, item) in items.enumerated() {
            let button = UIButton(type: .custom)
            button.tag = i
            button.isUserInteractionEnabled = false
            if item.icon != nil {
                button.setImage(item.icon, for: .normal)
                button.setImage(item.icon, for: .selected)
            } else {
                button.setTitleColor(item.color, for: .normal)
                button.setTitleColor(.white, for: .selected)
                button.titleLabel?.font = item.font
                button.setTitle(item.title, for: .normal)
                button.setBackgroundImage(UIImage(color: .clear, size: item.size, cornerRadius: item.size.width*0.5), for: .normal)
                button.setBackgroundImage(UIImage(color: .theme, size: item.size, cornerRadius: item.size.width*0.5), for: .selected)
            }
            button.mk.setConstraintSize(item.size)
            stack.addArrangedSubview(button)
        }
    }
    
    func highlight(with touches: Set<UITouch>) {
        guard let touch = touches.first else {
            return
        }
        let point:CGPoint = touch.location(in: self.stack)
        highlighting( highlight(with: point) )
    }
    
    func highlight(with index:Int) -> UIButton? {
        guard index >= 0 , index < stack.arrangedSubviews.count else {
            return nil
        }
        return stack.arrangedSubviews[index] as? UIButton
    }
    
    func highlight(with point:CGPoint) -> UIButton? {
        var btn = stack.arrangedSubviews
            .filter{
                $0.frame.minY < point.y && point.y < $0.frame.maxY
            }
            .map{($0 as! UIButton)}.first
        if btn == nil, let first = stack.arrangedSubviews.first as? UIButton, let last = stack.arrangedSubviews.last as? UIButton  {
            btn = point.y < first.frame.minY ? first : point.y > last.frame.maxY ? last : nil
        }
        return btn
    }
    
    func highlighting(_ btn:UIButton?) {
        guard let btn = btn else { return }
        
        guard selectIndex != btn.tag else { return }
        
        stack.arrangedSubviews.forEach {
            ($0 as? UIButton)?.isSelected = false
        }
        
        btn.isSelected = true
        selectIndex = btn.tag
        selectHandler?(items[btn.tag], btn.tag)
        AudioServicesPlayAlertSound(1519)

        guard btn.tag >= firstIndex, btn.tag <= lastIndex else {
            hud?.removeFromSuperview()
            hud = nil
            return
        }
        if hud == nil {
            hud = makeHUD()
        }
        hud?.snp.remakeConstraints { make in
            make.right.equalTo(self.snp.left).offset(-10)
            make.centerY.equalTo(btn)
            make.width.equalTo(60)
            make.height.equalTo(50)
        }
        hud?.show(item: items[btn.tag])
        hud?.animationFade(false)
    }
}


//MARK:--- HUD ----------
class IndexesViewHUD: UIView {
    
    var completion:(()->Void)?
    var remove:Bool = false
    var isShow = false
    
    lazy var button: UIButton  = {
        let button = UIButton(type: .custom)
        return button
    }()
    
    func show(item: IndexesView.Item) {
        button.setImage(item.icon, for: .normal)
        button.setTitle(item.title, for: .normal)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        makeUI()
    }
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        makeUI()
    }
    func makeUI() {
        addSubview(button)
        backgroundColor = UIColor.hex(0x000000).withAlphaComponent(0)
        button.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().offset((50-60)/2)
        }
        button.titleLabel?.font = .bold(38)
        button.setTitleColor(UIColor.hex(0xFFFFFF), for: .normal)
    }
    
    func animationFade(_ remove: Bool, completion:(()->Void)? = nil) {
        self.completion = completion
        self.remove = remove
        self.isShow = remove ? false : isShow
        guard !isShow else { return }
        isShow = remove ? false : true
        let animote = CABasicAnimation(keyPath: "opacity")
        animote.duration = remove ? 0.25 : 0.1
        animote.isRemovedOnCompletion = false
        animote.fillMode = .forwards
        animote.fromValue = remove ? 1 : 0
        animote.toValue = remove ? 0.0 : 1
        animote.delegate = self
        layer.add(animote, forKey: animote.keyPath)
    }
    
    override func draw(_ rect: CGRect) {
        /// 绘制气泡
        let mid = (rect.size.height/2.0)
        let a = CGPoint(x:rect.size.width, y: mid)
        let bezierPath = UIBezierPath(arcCenter: CGPoint(x: mid, y: mid), radius: mid, startAngle: CGFloat.pi/4, endAngle: CGFloat.pi*7/4, clockwise: true)
        bezierPath.lineCapStyle = .round
        bezierPath.addLine(to: a)
        bezierPath.close()
        UIColor.hex(0x000000, alpha: 0.4).setFill()
        bezierPath.fill()
    }
}

extension IndexesViewHUD: CAAnimationDelegate {
    
    func animationDidStart(_ anim: CAAnimation) {}
    func animationDidStop(_ anim: CAAnimation, finished flag: Bool) {
        if remove {
            self.removeFromSuperview()
        }
        self.completion?()
    }
    
}
