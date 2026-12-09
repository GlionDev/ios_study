import Playgrounds

#Playground {
    // ###### Array 관련
    let array: [Int] = [1,2,3]
    print(array)
//    array.insert(4) // let 의 array 는 값 변경 불가능.
    
    var array2: [Int] = [1,2,3]
    array2.append(4)
    array2.insert(5, at: 2) // insert 는 at 을 통해 위치 지정해주어야 함
    print(array2)
    print("array2의 사이즈는 \(array2.count), 비어있는가? \(array.isEmpty)")
//    print(array2[6]) // 범위 밖 인덱스라면 런타임 크래시 발생
    
    // 빈 배열 생성
    var empty = [Int]()
    print("empty 배열은 비어있는가? \(empty.isEmpty)")

    // kotlin 의 firsOrNull 과 같은 swift 의 first.
    // 비어있을 수도 있기 때문에 first 의 반환 타입은 Optional 타입
    print(array.first) // 첫번째 값
    print(empty.first) // 비어있을 경우 nil
    
    // ###### Dictionary 관련
    let dict: [String: Int] = ["철수": 90, "영희": 80]
//    dict["철수"] = 95 // 수정 불가능
//    dict["길동"] = 60 // 추가 불가능
    
    var dict2: [String: Int] = ["철수": 90, "영희": 80]
    dict2["철수"] = 95 // 수정
    dict2["길동"] = 60 // 추가
    dict2["영희"] = nil // 키 삭제. 키에 대한 값을 삭제하는것이 아니라 키 자체를 삭제함
    dict2["A"] = 10 // 추가
    dict2["B"] = 20 // 추가
    dict2["C"] = 30 // 추가

    print(dict2)
    // 넣은 순서를 보장하지 않음. 출력할때마다 순서가 달라질 수 있음
    
    let s = dict2["길동"]
    print(s) // Dictionary 의 값을 꺼내면, 없는 키의 값을 요청했을 가능성이 있으므로 Optional 타입으로 반환된다.
    
    let y = dict2["영희", default: 0] // 기본 문법. 없을 경우에 기본값 지정
    print(y)
    
    // ##### Set 관련 - 순서가 없고 중복도 없다.
    var set: Set<Int> = [1, 2] // 타입을 명시해주어야 Set 이다.
    let set2 = [1,2] // 타임 명시 안하면 Array 로 추론된다
    set.insert(2) // 중복이라 insert 가 무시됨
    print(set)
    set.contains(1)
    
    // ##### 반복문
    for i in 0 ... 5 { print(i) } // 0~5까지
    for i in 0 ..< 5 { print(i) } // 0 ~ 4까지 반복
    for i in (0...5).reversed() { print(i) } // 0 ~ 5까지 거꾸로 반복
    for i in stride(from: 0, to: 5, by: 2) { print(i) } // 0부터 5까지 2 간격으로
    let list: [Int] = [1,2,3,4,5,6,7]
    for (i, k) in list.enumerated() { print(i, k) } // 리스트 반복문. enumerated 사용
    let map: [String:Int] = ["A": 1, "B": 2, "C": 3, "D": 4]
    for (i, k) in map { print(i, k) } // (i, k) 는 튜플, 순서 보장 X
    
    // i 사용하지 않을때는 _ 로 지정
    
    
    // ##### Argument Label
    /*
     함수 기본 형태
     func name(p1: T, p2: T2...) -> T3 {  }
     반환값이 있다면 T3 없으면 생략
     
     호출 시 파라미터 이름 반드시 붙여야 함. 순서도 지켜야 함
     */
    func signUp(id: String?, pw: String?) -> Bool {
        guard let id else { return false }
        guard let pw else { return false }
        
        print("입력한 id : \(id) / 입력한 pw : \(pw)")
        return true
    }
    
    /*
     argument label 과 parameter name
     Swift 파라미터는 이름을 2개 가질 수 있다.
     fun move(to x: Int) {}
     
     to : argument label
     x : parameter name(함수 내부에서 쓴다)
     
     move(to: 10) // 호출부
     move to 10 => 영어처럼 읽히게 하기 위함
     
     _ 를 사용하여 생략 가능한데, 이는 함수 이름만 봐도 무엇인지 분명할때 사용한다.
     
     함수 이름 표기는 move(to:) 이런 식으로
     argument label 로 함수 오버로딩을 한다. 즉 argument label 이 다르면 다른 함수다.
     */
    
    func log(_ message: String, level: String = "INFO") {
        print("[\(level)] \(message)")
    }
    
    log("메시지1")
    log("메시지2", level: "Error") // argument label 이 없는 level 은 실제론 level level: String 형태임.
    
    // ### 실습 코드 ###
    /*
     문제: 점수를 등급별로 분류하는 함수

     학생 이름과 점수가 담긴 Dictionary를 받아서, 등급별 학생 이름 목록을 반환하는 함수를 Playground에 작성하세요.

     입력 데이터 (그대로 복사해서 쓰세요)
     let scores: [String: Int] = [
         "철수": 95, "영희": 82, "민수": 67, "지은": 100,
         "현우": 78, "수진": 55, "도윤": 89, "하린": 105, "서준": -3
     ]

     등급 기준

     ┌──────────────────────────┬─────────────────────────┐
     │           점수            │          등급             │
     ├──────────────────────────┼─────────────────────────┤
     │ 90~100                   │ A                       │
     ├──────────────────────────┼─────────────────────────┤
     │ 80~89                    │ B                       │
     ├──────────────────────────┼─────────────────────────┤
     │ 70~79                    │ C                       │
     ├──────────────────────────┼─────────────────────────┤
     │ 60~69                    │ D                       │
     ├──────────────────────────┼─────────────────────────┤
     │ 0~59                     │ F                       │
     ├──────────────────────────┼─────────────────────────┤
     │ 그 외 (0 미만, 100 초과)     │ 잘못된 점수로 따로 분류       │
     └──────────────────────────┴─────────────────────────┘
     요구사항
     1. 등급을 정할 때는 반드시 switch 범위 매칭을 쓰세요.
     2. 함수에 argument label을 직접 정하세요. 호출부가 영어 문장처럼 읽히게 만드는 게 목표입니다. 왜 그렇게 정했는지도 한 줄로 설명해 주세요.
     3. 반환 타입은 직접 설계하세요. 오늘 배운 컬렉션 중에서 무엇이 적절할지 생각해 보면 됩니다.
     4. 결과를 출력할 때 등급 순서(A → B → C → D → F → 잘못된 점수)대로 출력하세요. Dictionary는 순서가 없다는 점에 주의하세요.

     도전 과제 (선택)
     - 함수가 등급별 결과와 함께 잘못된 점수의 개수도 tuple로 반환하게 바꿔 보세요.
     - 등급 안의 학생 이름도 가나다순으로 정렬해 보세요. 힌트: Array에는 sorted()가 있습니다.
     */
    let scores: [String: Int] = [
        "철수": 95, "영희": 82, "민수": 67, "지은": 100,
        "현우": 78, "수진": 55, "도윤": 89, "하린": 105, "서준": -3
    ]
    
    // 순차 출력을 위한 사전 정의된 순서
    let order: [String] = ["A", "B", "C", "D", "F", "Error"]
    
    // argument label 을 for 로 정함. 호출부는 학생들의 점수. for 무엇의 - 이 점수들에 대한 학생들의 점수 분류 의 의미로 사용
    func studentsByGrade(for scores: [String: Int]) -> (gradeResult: [String: [String]], invalidCount: Int) {
        // 결과를 담을 Dictionary 초기화. 키 - 등급, 값 - 학생 이름 목록
        var results: [String: [String]] = [:]
        for (name, score) in scores {
            // 등급 정할때의 switch 범위 매칭
            let grade = switch score {
            case 90...100:
                "A"
            case 80...89:
                "B"
            case 70...79:
                "C"
            case 60...69:
                "D"
            case 0...59:
                "F"
            default:
                "Error"
            }
            results[grade, default: []].append(name)
        }
        
        // 도전과제 : 잘못된 점수 갯수 Tuple 로 반환
        return (results, results["Error", default: []].count)
    }
    
    let result = studentsByGrade(for: scores)
    
    for grade in order {
        // 사전 정의된 순서의 키에 해당하는 값이 없을 경우 다음으로 넘어감
        guard let students = result.gradeResult[grade] else {
            continue
        }
        // 도전과제 : 가나다 순 정렬
        print("\(grade) 등급 : \(students.sorted())")
    }
    print("잘못된 점수 개수 : \(result.invalidCount)")
    
    let array3 = [1, 2, 3, 4, 5]
    for (offset, element) in array3.enumerated() {
        print(offset, element)
    }
}
