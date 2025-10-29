import SwiftUI

class ItemModelView: ObservableObject {
    @Published var items: [Item] = []
    
    @Published var createdItemName = ""
    @Published var createdItemPrice = ""
    @Published var createdItemImage: UIImage?
    
    @Published var isLoading = false
    
    
    let repo = FirebaseRepository.shared
    
    func startListener() {
        repo.addListenerForItems() { result in
            if result {
                print("items 리스너 등록 완료")
            } else {
                print("items 리스너 등록 실패")
            }
        }
    }
    
    func createItem() {
        // 예외 처리 스킵
        
        // 이미지 업로드 먼저
        saveItemImage { result in
            if result {
                let newItem = Item(id: UUID().uuidString, name: self.createdItemName, price: self.convertItemPrice(), imageURL: self.repo.currentUploadImageURL)
                self.repo.saveItemInfo(data: newItem.toDictionary()) { result in
                    if result {
                        print("아이템 정보를 저장하는데 성공했습니다.")
                    } else {
                        print("아이템 정보를 저장하는데 실패하였습니다.")
                    }
                }
            } else {
                print("아이템 이미지를 저장하는데 실패하였습니다.")
            }
        }
    }
    
    func saveItemImage(completion: @escaping (Bool) -> Void) {
        guard let image = createdItemImage, let imageData = image.jpegData(compressionQuality: 0.7) else {
            print("이미지를 선택하지 않았거나, 이미지 데이터 변환에 실패하였습니다.")
            completion(false)
            return
        }
        
        repo.uploadImage(imageData: imageData) { result in
            if result {
                print("아이템 이미지 업로드에 성공하였습니다.")
                completion(true)
            } else {
                print("아이템 이미지 업로드에 실패하였습니다.")
                completion(false)
            }
        }
    }
    
    private func convertItemPrice() -> Double {
        let result = Double(self.createdItemPrice) ?? 0.0
        return result
    }
}
