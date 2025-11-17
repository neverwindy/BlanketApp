//
//  SwiftUIView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 03.05.2025.
//

import SwiftUI

struct NavigationTabView: View {
    @EnvironmentObject var tabbarVM: TabBarViewModel
    @State var selectedTab = "Tests"
    @State var NavBarHide = false
    let tabs = ["Plan","Theory","Practice","Tests"]
    
    
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
            ZStack(alignment: .bottom) {
                TabView(selection: $selectedTab){
                    Text("План")
                        .tag("Plan")
                    TheoryView()
                        .tag("Theory")
                    Text("Практика")
                        .tag("Practice")
                    MainTestsView()
                        .tag("Tests")
                }
                
                if tabbarVM.isTabBarVisible
                {
                    HStack{
                        Button {
                            withAnimation(.spring){
                                selectedTab = "Plan"}
                        } label: {
                            Spacer()
                            VStack{
                                Image(systemName: "house.fill")
                                    .padding(.bottom, 1)
                                Text("План")
                                    .font(.custom("SFPro-Regular",size: 14))
                            }
                            .padding(.vertical, 5)
                            .padding(.horizontal, 20)
                            .background(selectedTab == "Plan" ? Color(.mainFontBtn) : Color.clear)
                            .foregroundStyle(selectedTab == "Plan" ? Color(.mainBtn) : Color(.notSelectedTab))
                            .cornerRadius(12)
                            Spacer()
                        }
                        Button {
                            selectedTab = "Theory"
                        } label: {
                            Spacer()
                            VStack{
                                Image(systemName: "book.closed.fill")
                                    .padding(.bottom, 1)
                                Text("Теория")
                                    .font(.custom("SFPro-Regular",size: 14))
                            }
                            .padding(.vertical, 5)
                            .padding(.horizontal, 13)
                            .background(selectedTab == "Theory" ? Color(.mainFontBtn) : Color.clear)
                            .foregroundStyle(selectedTab == "Theory" ? Color(.mainBtn) : Color(.notSelectedTab))
                            .cornerRadius(12)
                            Spacer()
                        }
                        Button {
                            selectedTab = "Practice"
                        } label: {
                            Spacer()
                            VStack{
                                Image(systemName: "face.smiling.inverse")
                                    .padding(.bottom, 1)
                                Text("Практика")
                                    .font(.custom("SFPro-Regular",size: 14))
                            }
                            .padding(.vertical, 5)
                            .padding(.horizontal, 5)
                            .background(selectedTab == "Practice" ? Color(.mainFontBtn) : Color.clear)
                            .foregroundStyle(selectedTab == "Practice" ? Color(.mainBtn) : Color(.notSelectedTab))
                            .cornerRadius(12)
                            
                            Spacer()
                        }
                        Button {
                            withAnimation(.spring){
                                selectedTab = "Tests"
                            }
                        } label: {
                            Spacer()
                            VStack{
                                Image(systemName: "chart.bar.fill")
                                    .padding(.bottom, 1)
                                Text("Тесты")
                                    .font(.custom("SFPro-Regular",size: 14))
                                
                            }
                            .padding(.vertical, 5)
                            .padding(.horizontal)
                            .background(selectedTab == "Tests" ? Color(.mainFontBtn) : Color.clear)
                            .foregroundStyle(selectedTab == "Tests" ? Color(.mainBtn) : Color(.notSelectedTab))
                            .cornerRadius(12)
                            
                            Spacer()
                        }
                        
                        
                        
                    }
                    .frame(width: 362, height: 72)
                    .background(.foreignBtn)
                    .cornerRadius(20)
                    .transition(.move(edge: .bottom))
                }
                
                else
                {}
                
            }
        }
        
        
}


#Preview {
    let viewModel = AuthViewModel()
    let tabbarVM = TabBarViewModel()
    return NavigationTabView()
        .environmentObject(viewModel)
        .environmentObject(tabbarVM)
}
