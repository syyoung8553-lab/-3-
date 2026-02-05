//
//  FirstTableViewCell.swift
//  TableView
//
//  Created by ios on 2/2/26.
//
//
/*------------------------
FirstTableViewCell
  프로퍼티
  
  menuLabel (UILabel)
  menuImageView (UIImageView)
  메뉴이미지뷰는 셀의 상하좌로 8간격
  메뉴레이블은 이미지뷰 오른쪽으로 8 간격 및 셀의 y축 가운데 위치
  
  메서드
  
  이름은 configure, 파라미터로 data라는 이름의 String 타입을 받고
  Menu 값을 받아서 imageView에 image, label의 text에 name 설정
*/


import UIKit
import SnapKit

class FirstTableViewCell: UITableViewCell {
    static let identifier = "FirstTableViewCell"
    let menuLabel = UILabel()
    let menuImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
        setConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureUI(){
        contentView.addSubview(menuLabel)
        contentView.addSubview(menuImageView)
    }
    
    func setConstraints(){
        menuLabel.snp.makeConstraints{
            $0.leading.equalTo(menuImageView.snp.trailing).offset(8)
            $0.centerY.equalToSuperview()
        }
        
        menuImageView.snp.makeConstraints{
            $0.top.equalToSuperview().offset(-8)
            $0.leading.equalToSuperview().offset(-8)
            $0.bottom.equalToSuperview().offset(-8)
        }
    }
    
    func configure(data: String){
        menuLabel.text = data
    }
}
