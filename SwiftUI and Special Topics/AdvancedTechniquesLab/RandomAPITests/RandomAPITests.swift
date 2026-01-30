//
//  RandomAPITests.swift
//  RandomAPITests
//
//  Created by Ethan Allgaier on 1/27/26.
//

import XCTest
@testable import AdvancedTechniquesLab

final class tests: XCTestCase {
   
    func testValidUserName() {
        let view = MainView()
        let result = view.isUserNameValid("")
        
        XCTAssertFalse(result.isValid)
    }
   
    func testEmptyPassword() {
        let view = MainView()
        let result = view.passwordisEmpty("")
        
        XCTAssertTrue(result)
    }
    
    func testPasswordCountMax() {
        let view = MainView()
        let result = view.passwordHasMaximumLength("09876543234567890")
        
        XCTAssertFalse(result)
    }
    func testPasswordCountMin() {
        let view = MainView()
        let result = view.passwordHasMinimumLength("1")
        
        XCTAssertFalse(result)
    }
    
    func testIfPasswordContainsCapitalLetter() {
        let view = MainView()
        let result = view.passwordHasCapitalLetter("Frog")
        
        XCTAssertTrue(result)
    }
    
    func testPasswordContainsSpecialCharacter() {
        let view = MainView()
        let result = view.passwordHasSpecialCharacter("!@#")
        
        XCTAssertTrue(result)
    }
    func testPasswordHasNoSpaces() {
        let view = MainView()
        let result = view.passwordHasNoSpaces("assaosn f4in 4n   ")
        
        XCTAssertFalse(result)
    }
    func testPasswordHasNoNumbers() {
        let view = MainView()
        let results = view.passwordHasNoNumbers("12345")
        
        XCTAssertFalse(results)
    }
    
    
    
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
        }
    }
    
    
    
    
    
    
    

}
