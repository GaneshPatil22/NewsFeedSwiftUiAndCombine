//
//  NewsViewModel.swift
//  NewsFeedSwiftUIAndCombines
//
//  Created by Ganesh Patil on 13/08/25.
//


final class NewsViewModel {
    var isLoading: Bool = false
    var isLastPage: Bool = false
    var errorMessage: String?
    
    private let pageSize = 20
    var category: String? = nil
    var query: String? = nil
    
    private let service: NewsAPIService
    
    init(service: NewsAPIService) {
        self.service = service
    }
    
    func loadPage(page: Int) {
        guard !isLoading else { return }
        guard !isLastPage else { return }
        
        isLoading = true
        errorMessage = nil
        
//        self.service.fetchTopHeadlines(country: "us",
//                                       category: category,
//                                       q: query,
//                                       page: page,
//                                       pageSize: pageSize).sink { [weak self]
            
//        }
    }
}
