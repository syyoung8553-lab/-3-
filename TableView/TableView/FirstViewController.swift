//
//  ViewController.swift
//  TableView
//
//  Created by ios on 1/30/26.
//

/*FirstViewController
  프로퍼티
  tableView (UITableView)
  datas ([Menu])
코드베이스, SnapKit 사용
 ------------------------
 구조체명 : Menu (클래스 아님 주의)
   프로퍼티
   image (UIImage)
   name (String)
 데이터는 원하는대로 만들기

 코드베이스, SnapKit 사용
 ------------------------
 1. 테이블뷰 객체를 만든다
 2. 테이블뷰를 뷰에 추가한다. 레이아웃 설정한다.
 3. 데이터를 만든다.
 4. Delegate, DataSource 설정한다.
 5. Cell을 만들고 register 한다.
 6. cellForRowAt에서 데이터 설정을 한다.
 
 
 테이블뷰 모델만들기 등
*/


import UIKit
import SnapKit


class FirstViewController: UIViewController {

    let tableView = UITableView()
    
    var datas : [String] = ["사과", "바나나", "오렌지", "포도"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
        configureUI()
        setConstraints()
    
    }

    func configureUI(){
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.register(FirstTableViewCell.self, forCellReuseIdentifier: FirstTableViewCell.identifier)
    }

    func setConstraints() {
        tableView.snp.makeConstraints {make in
            make.edges.equalTo(view.safeAreaLayoutGuide)}
    }
    
}


extension FirstViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return datas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) ->
    UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: FirstTableViewCell.identifier,
            for: indexPath
        ) as? FirstTableViewCell else {
            return .init()
        }
        
      //  let section = indexPath.row
        let row = indexPath.row
        let data = datas[row]
        
        
        cell.configure(data: data)
        
        return cell
    }
    
}

struct Menu {
    let image : UIImage
    let name : String
    
    
}




