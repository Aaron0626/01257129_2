import SwiftUI

struct Divinity {
    let name: String
    let element: String
    let imageName: String
    let quote: String
    let color: Color
}

struct ContentView: View {
    
    let divinities: [Divinity] = [
        Divinity(name: "溫迪", element: "風神", imageName: "venti", quote: "去追尋自由吧，無拘無束的自由。", color: .green),
        Divinity(name: "鍾離", element: "岩神", imageName: "zhongli", quote: "契約已成，食言者當受食岩之罰。", color: .orange),
        Divinity(name: "雷電影", element: "雷神", imageName: "raiden", quote: "無念，無想。", color: .purple),
        Divinity(name: "納西妲", element: "草神", imageName: "nahida", quote: "這一切都是智慧的安排。", color: Color(red: 0.6, green: 0.8, blue: 0.2)),
        Divinity(name: "芙寧娜", element: "水神", imageName: "furina", quote: "這場審判，還精彩嗎？", color: .blue),
        Divinity(name: "瑪薇卡", element: "火神", imageName: "mavuika", quote: "以競爭之名，重燃榮耀！", color: .red),
        Divinity(name: "巴納巴斯", element: "冰神", imageName: "tsaritsa", quote: "為了憐愛世人，我將燃燒舊世界。", color: .cyan),
        Divinity(name: "歌倫比亞", element: "月神", imageName: "naderkarle", quote: "月輪之下，命運皆顯。", color: .yellow)
    ]
    
    @State private var currentResult: Divinity? = nil
    @State private var opacity: Double = 0.0
    let deepBlue = Color(red: 0.0, green: 0.1, blue: 0.4)
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    deepBlue,   // 深藍
                    Color.blue, // 藍
                    Color.cyan, // 淺藍
                    Color.white,// 白
                    Color.blue  // 藍
                ]),
                startPoint: .topLeading, // 從左上角開始 (斜向)
                endPoint: .bottomTrailing // 到右下角結束
            )
            .edgesIgnoringSafeArea(.all) // 填滿整個螢幕
            
            VStack(spacing: 30) {
                
                // --- 標題區域 ---
                Text("測試你適合什麼元素的神之眼或是月之輪")
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding(.top, 50)
                
                // --- 中間顯示區域 (動態內容) ---
                // 如果 currentResult 有值 (不為 nil)，就顯示內容
                if let result = currentResult {
                    VStack(spacing: 15) {
                        // 顯示圖片
                        Image(result.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 250) // 限制圖片高度
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(result.color, lineWidth: 4)
                            )
                            .shadow(color: result.color.opacity(0.8), radius: 20, x: 0, y: 0)
                        
                        // 名字與稱號
                        Text("\(result.element) - \(result.name)")
                            .font(.headline)
                            .foregroundColor(result.color)
                            .shadow(color: .black.opacity(0.5), radius: 1, x: 1, y: 1)
                        
                        // 台詞
                        Text("「\(result.quote)」")
                            .font(.title3)
                            .fontWeight(.medium)
                            .italic()
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                            .foregroundColor(result.color)
                    }
                    .opacity(opacity)
                    .transition(.scale)
                }
                // --- 按鈕區域 ---
                Button(action: {
                    performWish()
                }) {
                    Text("✨ 祈願 ✨")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(gradient: Gradient(colors: [Color(red: 0.4, green: 0.5, blue: 0.9), Color(red: 0.8, green: 0.4, blue: 0.9)]), startPoint: .leading, endPoint: .trailing)
                        )
                        .foregroundColor(.white)
                        .cornerRadius(30)
                        .shadow(radius: 10)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
    }
    
    func performWish() {
        withAnimation(.easeOut(duration: 0.2)) {
            opacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            currentResult = divinities.randomElement()
            
            withAnimation(.easeIn(duration: 0.5)) {
                opacity = 1.0
            }
        }
    }
}

#Preview {
    ContentView()
}
