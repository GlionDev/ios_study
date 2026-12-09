import Playgrounds

#Playground {    
    /*
     요구사항
     - 재고(stock)가 1개 이상인 상품만 골라서
     - 가격 내림차순으로 정렬한 다음
     - 이름만 뽑은 [String]을 만드세요.
     - 기대 결과: ["모니터", "키보드", "USB 허브"]

     조건: 고차 함수 체이닝으로 작성하세요. for문은 쓰지 않습니다.

     문제 2. 문자열 배열을 Int 배열로

     let rawInputs = ["42", "7", "hello", "", "100", "3.14", "-5"]

     요구사항
     - compactMap으로 Int로 바뀌는 값만 남긴 [Int]를 만드세요.
     - 그 결과의 합계를 reduce로 구하세요.
     - 작성하기 전에 결과 배열과 합계를 먼저 예측해서 적고, 실행 결과와 비교하세요. 특히 "3.14"와 "-5"가 어떻게 될지 생각해 보세요.

     문제 3 (도전). 클로저를 저장하는 함수

     var tasks: [() -> Void] = []
     - String을 출력하는 클로저를 받아 tasks에 추가하는 함수 addTask를 작성하세요.
     - addTask를 두 번 호출해서 클로저 두 개를 넣고, tasks를 돌면서 하나씩 실행하세요.
     - 먼저 @escaping 없이 작성해서 어떤 컴파일 에러가 나는지 확인한 다음 고치세요.
     */
    
    // ##### 문제 1
    struct Product {
        let name: String
        let price: Int
        let stock: Int
    }
    
    let products = [
        Product(name: "키보드", price: 89000, stock: 3),
        Product(name: "마우스", price: 35000, stock: 0),
        Product(name: "모니터", price: 320000, stock: 1),
        Product(name: "USB 허브", price: 25000, stock: 12),
        Product(name: "웹캠", price: 72000, stock: 0)
    ]

    // 축약전
//    let result1 = products.filter({(product: Product) -> Bool in product.stock >= 1})
    let result1 = products.filter { $0.stock >= 1 }
    // 축약 전
//    let result2 = result1.sorted(by: { (product1: Product, product2: Product) -> Bool in return product1.price > product2.price })
    let result2 = result1.sorted { $0.price > $1.price }
    // 축약 전
//    let result3 = result2.map( { (product: Product) -> String in product.name } )
    let result3 = result2.map { $0.name }
    
    // 체이닝 적용 - 정답
    print(
        products.filter { $0.stock >= 1 }
            .sorted { $0.price > $1.price }
            .map { $0.name }
    )
    
    // ##### 문제 2
    // 예측
//    [42, 7, 100, -5] // 144
    // 코드
    let rawInputs = ["42", "7", "hello", "", "100", "3.14", "-5"]
    // 배열 먼저 보기
    let result4 = rawInputs.compactMap { Int($0) }
    print(result4)
    
    // 체이닝 적용 - 정답
    print(rawInputs.compactMap { Int($0) }.reduce(0, +))
    
    // ##### 문제 3
    var tasks: [() -> Void] = []
    func addTask(_ task: @escaping () -> Void) {
        tasks.append(task)
    }
    addTask { print("첫번째 Task") }
    addTask { print("두번째 Task") }
    
//    tasks.forEach { (task: () -> Void) -> Void in
//        task()
//    }
    
    // 정답
    tasks.forEach { $0() }
    
    // @escaping 없이 작성한 경우, converting non-escaping parameter 'task' to generic parameter 'Element' may allow it to escape 오류 발생. 
    // 직역하면 non-escaping 매개변수 task 를 제네릭 매개변수 Element 로 변환하면 탈출할 수 있다 라는 의미. 즉 배열에 넣으면 클로저가 탈출한다는 경고를 준것
}
