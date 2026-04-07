import SwiftUI

struct TaskSaveRequest: Codable {
    let text: String
}

struct TaskDeleteRequest: Codable {
    let user_task_id: UUID
}

struct TaskUpdate: Codable {
    let user_task_id: UUID
    let text: String
    let is_complete: Bool
}


struct TaskResp: Identifiable, Codable {
    let id: UUID
    var text: String
    let createdAt: Date
    var isComplete: Bool
    let user_id: UUID

    enum CodingKeys: String, CodingKey {
        case id
        case text
        case createdAt = "created_at"
        case isComplete = "is_complete"
        case user_id
    }
}


class TasksViewModel: ObservableObject {
    
    @Published var isEditingMode = false
    
    @Published var tasks: [TaskResp] = []

    // состояние UI
    @Published var isAdding = false
    @Published var newTaskText = ""

    // редактирование
    @Published var editingTaskID: UUID?
    @Published var editingText = ""
    
    // MARK: - CRUD
    
    @MainActor
    func addTask()  async{
        guard !newTaskText.isEmpty else { return }
        
        let text = newTaskText
        
        let newTask = TaskResp(
            id: UUID(),
            text: newTaskText,
            createdAt: Date(),
            isComplete: Bool(),
            user_id: UUID()
        )
        
        
        tasks.append(newTask)
        

        newTaskText = ""
        isAdding = false
        
        do {
            let requestBody = TaskSaveRequest(
                text: text
            )
            
            let response: TaskSaveRequest = try await APIClient.shared.request(
                endpoint: "user-task",
                method: "POST",
                body: requestBody,
                responseType: TaskSaveRequest.self
            )
            
            print(response)
            
        } catch {
            print(error)
        }
        
        
    } 

    func deleteTask(_ task: TaskResp) async {
        tasks.removeAll { $0.id == task.id }
        
        do {
            let requestBody = TaskDeleteRequest(
                user_task_id: task.id
            )
            
            let response: TaskDeleteRequest = try await APIClient.shared.request(
                endpoint: "user-task",
                method: "DELETE",
                body: requestBody,
                responseType: TaskDeleteRequest.self
            )
            
            print(response)
            
        } catch {
            print(error)
        }
        
        
    }

    func startEditing(_ task: TaskResp) {
        editingTaskID = task.id
        editingText = task.text
    }

    func saveEditing(_ task: TaskResp) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        
            tasks[index].text = editingText
        
        Task{
            do{
                let requestBody = TaskUpdate(
                    user_task_id: task.id,
                    text: editingText,
                    is_complete: task.isComplete
                )
                
                let _: TaskUpdate = try await APIClient.shared.request(
                    endpoint: "user-task/update",
                    method: "PATCH",
                    body: requestBody,
                    responseType: TaskUpdate.self
                )
            } catch {
                print(error)
                
            }
        }

        editingTaskID = nil
    }

    func cancelEditing() {
        editingTaskID = nil
    }
    
    func toggleTask(_ task: TaskResp) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        
        tasks[index].isComplete.toggle()
        
        let newValue = tasks[index].isComplete
        
        Task{
            do{
                let requestBody = TaskUpdate(
                    user_task_id: task.id,
                    text: task.text,
                    is_complete: newValue
                )
                
                let _: TaskUpdate = try await APIClient.shared.request(
                    endpoint: "user-task/update",
                    method: "PATCH",
                    body: requestBody,
                    responseType: TaskUpdate.self
                )
            } catch {
                print(error)
                
            }
        }
        
        editingTaskID = nil
        
        
    }
    
}





extension TasksViewModel {
    
    var groupedTasks: [(title: String, tasks: [TaskResp])] {
            let calendar = Calendar.current
            _ = Date()
            
            // 1. TODAY
            let todayTasks = tasks.filter { task in
                let isToday = calendar.isDateInToday(task.createdAt)
                return isToday || !task.isComplete
            }
            .sorted {
                // старые незавершённые выше
                if !$0.isComplete && !$1.isComplete {
                    return $0.createdAt < $1.createdAt
                }
                return $0.createdAt > $1.createdAt
            }
            
            // 2. OTHER (только завершённые и не сегодня)
            let otherTasks = tasks.filter { task in
                let isToday = calendar.isDateInToday(task.createdAt)
                return task.isComplete && !isToday
            }
            
            // группировка остальных по датам
            let grouped = Dictionary(grouping: otherTasks) { task in
                calendar.startOfDay(for: task.createdAt)
            }
            
            let otherSections = grouped.map { (date, tasks) in
                (
                    title: formatSectionTitle(date),
                    tasks: tasks.sorted { $0.createdAt > $1.createdAt }
                )
            }
            .sorted { $0.tasks.first!.createdAt > $1.tasks.first!.createdAt }
            
            // итог
            return [("Сегодня", todayTasks)] + otherSections
        }

    private func formatSectionTitle(_ date: Date) -> String {
        let calendar = Calendar.current

        if calendar.isDateInToday(date) {
            return "Сегодня"
        } else if calendar.isDateInYesterday(date) {
            return "ВЧЕРА"
        } else if let dayBeforeYesterday = calendar.date(byAdding: .day, value: -2, to: Date()),
                  calendar.isDate(date, inSameDayAs: dayBeforeYesterday) {
            return "ПОЗАВЧЕРА"
        } else {
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "ru_RU")
            formatter.dateFormat = "EEEE, d MMMM"
            return formatter.string(from: date).prefix(1).uppercased()+formatter.string(from: date).dropFirst()
        }
    }
}





struct TasksView: View {
    @StateObject var vm = TasksViewModel()
    
    var addSection: some View {
        HStack {
            if vm.isAdding {
                TextField("Новая задача", text: $vm.newTaskText)
                
                Button(action: {
                    Task{
                        await vm.addTask()
                    }
                }) {
                    Image(systemName: "checkmark")
                }
                .buttonStyle(.borderless)
                
                Button(action: {
                    vm.isAdding = false
                    vm.newTaskText = ""
                }) {
                    Image(systemName: "xmark")
                }
                .buttonStyle(.borderless)

            } else {
                HStack{
                    Spacer()
                    Button(action: {
                        vm.isAdding = true
                    }) {
                        Image(systemName: "plus")
                    }
                    Spacer()
                }
            }
        }
    }
    
    

    var body: some View {
        GeometryReader{
            geo in
            NavigationView {
                let todaySection = vm.groupedTasks.first { $0.title == "Сегодня" }
                let otherSections = vm.groupedTasks.filter { $0.title != "Сегодня" }
                ScrollView{
                    
                    
                    VStack{
                        if let section = todaySection {
                            sectionView(section, isToday: true)
                            
                            
                        }
                        
                        addSection
                            .environmentObject(vm)
                            .padding()
                            .listRowInsets(EdgeInsets())
                            .listRowBackground(Color.clear)
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(.foreignBtn)
                            )
                            .foregroundStyle(.foreignFontBtn)
                            .clipShape(RoundedRectangle(cornerRadius: 25))
                        
                    }
                    .padding(.top, geo.safeAreaInsets.top)
                    .padding(.horizontal)
                    .padding(.bottom)
                    .background(.mainBtn)
                    
                    
                    VStack {
                        ForEach(otherSections, id: \.title) { section in
                            sectionView(section, isToday: false)
                        }
                    }
                    .background(.mainBack)
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
                .background(.mainBack)
                .ignoresSafeArea()
                
                
            }
            .onTapGesture {
                if vm.isEditingMode {
                    withAnimation {
                        vm.isEditingMode = false
                    }
                }
            }
            .task {
                await fetchTasksList()
                await fetchCompletedTasksList()
            }
        }
        
    }
    
    func sectionView(_ section: (title: String, tasks: [TaskResp]), isToday: Bool) -> some View {
        Section() {
            HStack{
                if section.title == "Сегодня"
                {
                    Text(section.title)
                        .font(.custom("Cygre-Regular", size: 32))
                        .fontWeight(.bold)
                        .foregroundStyle(.profile)
                }
                else{
                    Text(section.title)
                        .font(.custom("Cygre-SemiBold", size: 20))
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            .padding(.top, 5)
            
            ForEach(section.tasks, id: \.id) { task in
                TaskRow(task: task)
                    .environmentObject(vm)
            }
            .onDelete { indexSet in
                for index in indexSet {
                    let task = section.tasks[index]
                    
                    if vm.tasks.firstIndex(where: {$0.id == task.id}) != nil {
                        
                    }
                    
                    Task{
                       await vm.deleteTask(task)
                    }
                }
            }
        }
    }
    
    
    func fetchCompletedTasksList() async {
        let calendar = Calendar.current
        let today = Date()
        
        guard let startDate = calendar.date(byAdding: .day,value: -8, to: today),
              let endDate = calendar.date(byAdding: .day,value: -1, to: today) else {
            return
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyy-MM-dd"
        
        let start = formatter.string(from: startDate)
        let end = formatter.string(from: endDate)
        
        
        do {
            let response: [TaskResp] = try await APIClient.shared.request(
                endpoint: "user-task/completed?start_date=\(start)&end_date=\(end)",
                method: "GET",
                responseType: [TaskResp].self
            )

            await MainActor.run {
                vm.tasks += response
            }

        } catch {
            print("Error:", error)
        }
    }
    
    func fetchTasksList() async {
        do {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyy-MM-dd"
            let today = formatter.string(from: Date())
            
            
            let response: [TaskResp] = try await APIClient.shared.request(
                endpoint: "user-task/actual?day=\(today)",
                method: "GET",
                responseType: [TaskResp].self
            )

            await MainActor.run {
                vm.tasks = response
            }

        } catch {
            print("Error:", error)
        }
    }
    
    
}



struct TaskRow: View {
    var task: TaskResp
    @EnvironmentObject var vm: TasksViewModel
    @State private var wiggle = false
    @State private var angle: Double = 0
    
    var isEditing: Bool {
        vm.editingTaskID == task.id
    }
    
    var body: some View {
        HStack {
            Image(systemName: task.isComplete ? "checkmark.circle.fill" : "circle")

            
            if isEditing {
                TextField("", text: $vm.editingText)
                
                Button(action: {
                    vm.saveEditing(task)
                }) {
                    Image(systemName: "checkmark")
                }
                .buttonStyle(.borderless)
                
                
                Button(action: {
                    vm.cancelEditing()
                }) {
                    Image(systemName: "xmark")
                }
                .buttonStyle(.borderless)
                
            } else {
                Text(task.text)
                Spacer()
                if !vm.isEditingMode{
                    Button(action: {
                        vm.startEditing(task)
                    }) {
                        Image(systemName: "pencil")
                    }
                    .buttonStyle(.borderless)
                }

            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
        .onTapGesture {
            if !vm.isEditingMode{
                vm.toggleTask(task)
            }
            
        }
        .swipeActions {
            Button(role: .destructive) {
                Task{
                    await vm.deleteTask(task)
                }
            } label: {
                Image(systemName: "trash")
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.foreignBtn)
        )
        
        .clipShape(RoundedRectangle(cornerRadius: 25))
        
        .onLongPressGesture{
            withAnimation {
                vm.isEditingMode = true
            }
        }

        .overlay(alignment: .topTrailing){
            ZStack(alignment: .topTrailing){
                if vm.isEditingMode {
                    Button {
                        Task {
                            await vm.deleteTask(task)
                        }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .foregroundColor(.red)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    .offset(x: 10, y: -10)
                }
            }
        }
        
        
        .rotationEffect(.degrees(vm.isEditingMode ? (wiggle ? 0.5 : -0.5) : 0))
        .onChange(of: vm.isEditingMode) { isEditing in
            if isEditing {
                let delay = Double.random(in: 0...0.2)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    withAnimation(
                        Animation.easeInOut(duration: 0.12)
                            .repeatForever(autoreverses: true)
                    ) {
                        wiggle.toggle()
                    }
                }
            } else {
                wiggle = false
            }
        }
        .animation(
            vm.isEditingMode
            ? Animation.easeInOut(duration: 0.15).repeatForever(autoreverses: true)
            : .default,
            value: wiggle
        )
        .onAppear{
            wiggle = true
        }

    }
}




#Preview {
    let viewModel = AuthViewModel()
    let tabbarVM = TabBarViewModel()
    return TasksView()
        .environmentObject(viewModel)
        .environmentObject(tabbarVM)
    
}
