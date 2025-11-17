import SwiftUI
import UIKit



struct ContentView1: View {
    
        init() {
                for family in UIFont.familyNames.sorted() {
                    let names = UIFont.fontNames(forFamilyName: family)
                    print("Family: \(family) Font names: \(names)")
                }
            }
    let columns = [
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        //        NavigationStack {
        //
        //            ZStack {
        //
        //                ScrollView(showsIndicators: false) {
        //                    VStack{
        //                        LazyVGrid(columns: columns) {
        //
        //                            VStack {
        //                                Image("Tests1")
        //                                    .resizable()
        //                                    .clipped()
        //                                    .scaledToFill()
        //                                    .frame(width: .infinity, height: 224)
        //                                    .cornerRadius(20)
        //                                HStack {
        //                                    Text("КПТ Дневник")
        //                                        .font(.custom("SFPro-Bold", size: 18))
        //                                        .padding(.vertical, 5)
        //                                        .foregroundStyle(.titleFont)
        //                                    Spacer()
        //                                }
        //                                HStack{
        //                                    HStack {
        //                                        Text("10 минут")
        //                                            .font(.custom("SFPro-Medium", size: 14))
        //                                            .padding(.horizontal, 12)
        //                                            .padding(.vertical, 6)
        //                                            .foregroundStyle(.titleFont)
        //                                    }
        //                                    .background(.foreignBtn)
        //                                    .cornerRadius(20)
        //                                    Spacer()
        //                                }
        //                            }
        //                            .padding(.bottom, 30)
        //                            VStack {
        //                                Image("Tests1")
        //                                    .resizable()
        //                                    .clipped()
        //                                    .scaledToFill()
        //                                    .frame(width: .infinity, height: 224)
        //                                    .cornerRadius(20)
        //                                HStack {
        //                                    Text("КПТ Дневник")
        //                                        .font(.custom("SFPro-Bold", size: 18))
        //                                        .padding(.vertical, 5)
        //                                        .foregroundStyle(.titleFont)
        //                                    Spacer()
        //                                }
        //                                HStack{
        //                                    HStack {
        //                                        Text("10 минут")
        //                                            .font(.custom("SFPro-Medium", size: 14))
        //                                            .padding(.horizontal, 12)
        //                                            .padding(.vertical, 6)
        //                                            .foregroundStyle(.titleFont)
        //                                    }
        //                                    .background(.foreignBtn)
        //                                    .cornerRadius(20)
        //                                    Spacer()
        //                                }
        //                            }
        //                            .padding(.bottom, 30)
        //                            VStack {
        //                                Image("Tests1")
        //                                    .resizable()
        //                                    .clipped()
        //                                    .scaledToFill()
        //                                    .frame(width: .infinity, height: 224)
        //                                    .cornerRadius(20)
        //                                HStack {
        //                                    Text("КПТ Дневник")
        //                                        .font(.custom("SFPro-Bold", size: 18))
        //                                        .padding(.vertical, 5)
        //                                        .foregroundStyle(.titleFont)
        //                                    Spacer()
        //                                }
        //                                HStack{
        //                                    HStack {
        //                                        Text("10 минут")
        //                                            .font(.custom("SFPro-Medium", size: 14))
        //                                            .padding(.horizontal, 12)
        //                                            .padding(.vertical, 6)
        //                                            .foregroundStyle(.titleFont)
        //                                    }
        //                                    .background(.foreignBtn)
        //                                    .cornerRadius(20)
        //                                    Spacer()
        //                                }
        //                            }
        //                            .padding(.bottom, 30)
        //                            VStack {
        //                                Image("Tests1")
        //                                    .resizable()
        //                                    .clipped()
        //                                    .scaledToFill()
        //                                    .frame(width: .infinity, height: 224)
        //                                    .cornerRadius(20)
        //                                HStack {
        //                                    Text("КПТ Дневник")
        //                                        .font(.custom("SFPro-Bold", size: 18))
        //                                        .padding(.vertical, 5)
        //                                        .foregroundStyle(.titleFont)
        //                                    Spacer()
        //                                }
        //                                HStack{
        //                                    HStack {
        //                                        Text("10 минут")
        //                                            .font(.custom("SFPro-Medium", size: 14))
        //                                            .padding(.horizontal, 12)
        //                                            .padding(.vertical, 6)
        //                                            .foregroundStyle(.titleFont)
        //                                    }
        //                                    .background(.foreignBtn)
        //                                    .cornerRadius(20)
        //                                    Spacer()
        //                                }
        //                            }
        //                            .padding(.bottom, 30)
        //                        }
        //                        .padding(.horizontal, 20)
        //                    }
        //
        //
        //                    }
        //                    .padding(.top, 60)
        //                    .padding(.bottom, 90)
        //
        //                    VStack{
        //                        HStack {
        //                            Text("Теория")
        //                                .padding(.leading, 20)
        //                                .padding(.bottom, 10)
        //                                .font(.custom("Cygre-SemiBold", size: 32))
        //                                .fontWeight(.bold)
        //                                .foregroundStyle(.mainTitleFont)
        //
        //                            Spacer()
        //                            Image(systemName: "person.fill")
        //                                .resizable()
        //                                .frame(width: 20,height: 20)
        //                                .scaledToFill()
        //                                .padding(.trailing, 24)
        //                                .padding(.bottom, 15)
        //                                .padding(.top, 15)
        //                                .foregroundStyle(.mainTitleFont)
        //                        }
        //                        .background(.white)
        //                        Spacer()
        //                    }
        //                }
        //
        //
        //            }
        //            .navigationBarHidden(true)
        //            VStack {
        //                VStack{
        //                    Text("ggfewnfwiefniwefniuuiiundwe weifn wieunf eindfwefiu iewfn iwe iwefiefw e efnwiefn fef iwffweju fnwekfn efjejfnw wenfwen kwejfnwekjfn wkejfn kejw kenfwkefjg")
        //
        //                    HStack {
        //                        Text("ggfewnfwiefniwefniuuiiundwe weifn wieunf eindfwefiu iewfn iwe iwefiefw e efnwiefn fef iwffweju fnwekfn efjejfnw wenfwen kwejfnwekjfn wkejfn kejw kenfwkefjg")
        //                            .font(.custom("SFPro-Regular", size: 16))
        //                            .foregroundStyle(.titleFont)
        //                            .padding(.vertical, 14)
        //                            .padding(.horizontal, 16)
        //                    }
        //                    .background(.textBack)
        //                    .cornerRadius(20)
        //                    .padding(.bottom, 30)
        //
        //
        //                    HStack {
        //                        Text("Основы КПТ")
        //                            .font(.custom("SFPro-Bold", size: 24))
        //                            .foregroundStyle(.titleFont)
        //                        Spacer()
        //
        //                    }
        //
        //                    HStack {
        //                        Text("ggfewnfwiefniwefniuuiiundwe weifn wieunf eindfwefiu iewfn iwe iwefiefw e efnwiefn fef iwffweju fnwekfn efjejfnw wenfwen kwejfnwekjfn wkejfn kejw kenfwkefjg")
        //
        //                            .padding(.vertical, 14)
        //                            .padding(.horizontal, 16)
        //                    }
        //                    .background(.textBack)
        //                    .cornerRadius(20)
        //                    .padding(.bottom, 30)
        //                    VStack(alignment: .leading) {
        //                        ZStack {
        //
        //                            ProgressBar(value: 80 / 100, bgcolor: Color(.foreignBtn), color: Color(.pink))
        //                            HStack {
        //                                Text("Баллы 10%")
        //                                    .padding(.leading, 15)
        //                                Spacer()
        //                            }
        //                        }
        //                    }
        //                    VStack(alignment: .leading) {
        //                        ZStack {
        //
        //                            ProgressBar(value: 60 / 100, bgcolor: Color(.foreignBtn), color: Color(.yellow))
        //                            HStack {
        //                                Text("Баллы 60%")
        //                                    .padding(.leading, 15)
        //                                Spacer()
        //                            }
        //                        }
        //                    }
        //                    VStack(alignment: .leading) {
        //                        ZStack {
        //
        //                            ProgressBar(value: 96 / 100, bgcolor: Color(.foreignBtn), color: Color(.pink))
        //                            HStack {
        //                                Text("Баллы 96%")
        //                                    .padding(.leading, 15)
        //                                Spacer()
        //                            }
        //                        }
        //                    }
        //                    VStack(alignment: .leading) {
        //                        ZStack {
        //
        //                            ProgressBar(value: 15 / 100, bgcolor: Color(.foreignBtn), color: Color(.green))
        //                            HStack {
        //                                Text("Баллы 15%")
        //                                    .padding(.leading, 15)
        //                                Spacer()
        //                            }
        //                        }
        //                    }
        //
        //
        //
        //
        //                    Spacer()
        //                }
        //                HStack {
        //                    Text("Рекомендуем")
        //                        .font(.custom("SFPro-Bold", size: 24))
        //                        .foregroundStyle(.titleFont)
        //                    Spacer()
        //
        //                }
        //            }
        //            .padding(.horizontal, 20)
        //
        //            ScrollView(.horizontal, showsIndicators: false)
        //            {
        //                HStack {
        //                    VStack {
        //                        Image(.tests1)
        //                            .resizable()
        //                            .clipped()
        //                            .scaledToFill()
        //                            .frame(width: .infinity, height: 160)
        //                            .cornerRadius(20)
        //
        //
        //                        HStack {
        //                            Text("Убеждения")
        //                                .font(.custom("SFPro-Bold", size: 18))
        //                                .padding(.vertical, 5)
        //                                .foregroundStyle(.titleFont)
        //                            Spacer()
        //                        }
        //                        HStack{
        //                            HStack {
        //                                Text("15 минут")
        //                                    .font(.custom("SFPro-Medium", size: 14))
        //                                    .padding(.horizontal, 12)
        //                                    .padding(.vertical, 6)
        //                                    .foregroundStyle(.titleFont)
        //                            }
        //                            .background(.foreignBtn)
        //                            .cornerRadius(20)
        //
        //                            Spacer()
        //                        }
        //                    }
        //                    .padding(.leading, 20)
        //                    VStack {
        //                        Image(.tests2)
        //                            .resizable()
        //                            .clipped()
        //                            .scaledToFill()
        //                            .frame(width: .infinity, height: 160)
        //                            .cornerRadius(20)
        //
        //
        //                        HStack {
        //                            Text("Убеждения")
        //                                .font(.custom("SFPro-Bold", size: 18))
        //                                .padding(.vertical, 5)
        //                                .foregroundStyle(.titleFont)
        //                            Spacer()
        //                        }
        //                        HStack{
        //                            HStack {
        //                                Text("15 минут")
        //                                    .font(.custom("SFPro-Medium", size: 14))
        //                                    .padding(.horizontal, 12)
        //                                    .padding(.vertical, 6)
        //                                    .foregroundStyle(.titleFont)
        //                            }
        //                            .background(.foreignBtn)
        //                            .cornerRadius(20)
        //
        //                            Spacer()
        //                        }
        //                    }
        //                    .padding(.leading, 20)
        //                    VStack {
        //                        Image(.tests3)
        //                            .resizable()
        //                            .clipped()
        //                            .scaledToFill()
        //                            .frame(width: .infinity, height: 160)
        //                            .cornerRadius(20)
        //
        //
        //                        HStack {
        //                            Text("КПТ-Дневник")
        //                                .font(.custom("SFPro-Bold", size: 18))
        //                                .padding(.vertical, 5)
        //                                .foregroundStyle(.titleFont)
        //                            Spacer()
        //                        }
        //                        HStack{
        //                            HStack {
        //                                Text("10 минут")
        //                                    .font(.custom("SFPro-Medium", size: 14))
        //                                    .padding(.horizontal, 12)
        //                                    .padding(.vertical, 6)
        //                                    .foregroundStyle(.titleFont)
        //                            }
        //                            .background(.foreignBtn)
        //                            .cornerRadius(20)
        //
        //                            Spacer()
        //                        }
        //                    }
        //                    .padding(.leading, 20)
        //                }
        //            }
        //
        
        
        
//        }
    }
    
    //            Text("Смотри консоль Xcode").font(.custom("",size: 50))


}

#Preview {
    ContentView1()
}

