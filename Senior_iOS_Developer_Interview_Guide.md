# Senior iOS Developer Interview Prep Guide

## Table of Contents
1. [Swift Language Fundamentals](#swift-language-fundamentals)
2. [UIKit Deep Dive](#uikit-deep-dive)
3. [SwiftUI Modern Development](#swiftui-modern-development)
4. [Combine Framework](#combine-framework)
5. [Concurrency & Threading](#concurrency--threading)
6. [Memory Management](#memory-management)
7. [Design Patterns & Architecture](#design-patterns--architecture)
8. [System Design](#system-design)
9. [Testing Strategies](#testing-strategies)
10. [Debugging & Performance](#debugging--performance)
11. [CI/CD & DevOps](#cicd--devops)
12. [Behavioral Questions](#behavioral-questions)

---

## Swift Language Fundamentals

### Core Language Features

**Q: Explain the difference between `struct` and `class` in Swift. When would you use each?**

**A:** 
- **Structs**: Value types, copied when assigned/passed, automatic memberwise initializers, no inheritance, stack allocated
- **Classes**: Reference types, shared instances, inheritance support, require explicit initializers, heap allocated

**Use structs for**: Data models, simple entities, when you need value semantics, immutable data
**Use classes for**: Complex objects, inheritance hierarchies, reference semantics needed, shared mutable state

**Cross-Q: How does copy-on-write work in Swift collections?**
**A:** Swift collections use COW optimization - they share storage until mutation occurs, then create a copy only when necessary. This provides value semantics with reference type performance.

---

**Q: What are optionals and how do you safely unwrap them?**

**A:** Optionals represent values that might be `nil`. Safe unwrapping methods:
1. **Optional Binding (`if let`)**: Safely extracts value if present
2. **Guard Statement**: Early exit pattern for cleaner code flow
3. **Nil Coalescing (`??`)**: Provides default value when nil
4. **Optional Chaining (`?.`)**: Safely calls methods on optional values
5. **Force Unwrapping (`!`)**: Use sparingly, only when certain value exists

**Cross-Q: What's the difference between `!` and `?` in optional declarations?**
**A:** `String?` is optional (can be nil), `String!` is implicitly unwrapped optional (IUO) - behaves like optional but auto-unwraps when accessed.

---

**Q: Explain closures, escaping vs non-escaping, and capture semantics.**

**A:** Closures are self-contained blocks of functionality that can capture values from their surrounding context.

- **Non-escaping (default)**: Closure executes before function returns
- **Escaping (`@escaping`)**: Closure outlives the function call (stored, async operations)
- **Capture Semantics**: `[weak self]` prevents retain cycles, `[unowned self]` assumes self won't be deallocated

**Cross-Q: When would you use `@autoclosure`?**
**A:** For delayed evaluation of expressions, commonly in assertion functions or when you want to pass expressions that might not be evaluated (like `assert()` or custom logging).

---

### Advanced Swift Concepts

**Q: Explain generics and associated types with practical examples.**

**A:** Generics enable type-safe, reusable code by parameterizing types.

- **Generic Functions**: Work with any type that meets constraints
- **Generic Types**: Collections, wrappers that work with multiple types
- **Associated Types**: Placeholder types in protocols
- **Type Constraints**: Restrict generics to specific capabilities

**Benefits**: Code reuse, type safety, performance (no boxing), compile-time optimization

**Cross-Q: What's the difference between `some` and `any` keywords?**
**A:** `some` is for opaque return types (compile-time type identity), `any` is for existential types (runtime type erasure). Use `some` when returning consistent type, `any` when type varies.

---

**Q: What are property wrappers and how do they work?**

**A:** Property wrappers encapsulate common property patterns into reusable components.

**Common Examples:**
- `@State`: SwiftUI local state management
- `@Published`: Combine automatic change notifications
- `@UserDefault`: Automatic UserDefaults persistence
- `@Atomic`: Thread-safe property access

**How they work**: Compiler transforms property declarations, adding getter/setter logic and storage management.

---

## UIKit Deep Dive

### View Controller Lifecycle

**Q: Explain the complete view controller lifecycle and when to use each method.**

**A:**

1. **`loadView()`**: Only override for programmatic views (don't call super)
2. **`viewDidLoad()`**: View loaded into memory - setup UI, delegates, observers
3. **`viewWillAppear(_:)`**: Called every time view appears - refresh data, start animations
4. **`viewDidAppear(_:)`**: View fully visible - start location services, timers
5. **`viewWillDisappear(_:)`**: View will disappear - pause operations, validate input
6. **`viewDidDisappear(_:)`**: View disappeared - stop expensive operations
7. **`deinit`**: Cleanup - remove observers, invalidate timers

**Cross-Q: What's the difference between `viewWillAppear` and `viewDidLoad`?**
**A:** `viewDidLoad` is called once when view loads into memory. `viewWillAppear` is called every time the view appears (including returning from other views).

---

**Q: How do you handle different screen sizes and orientations?**

**A:**

**Techniques:**
- **Size Classes**: Abstract representations (compact/regular) for adaptive layouts
- **Auto Layout**: Constraint-based layout system
- **Safe Areas**: Handle notches, home indicators
- **Trait Collections**: Respond to environment changes

**Key Methods:**
- `viewWillTransition(to:with:)`: Handle orientation changes
- `traitCollectionDidChange(_:)`: Respond to trait changes
- `viewSafeAreaInsetsDidChange()`: Handle safe area updates

**Cross-Q: What are size classes and how do they work?**
**A:** Size classes are abstract representations of screen dimensions (compact/regular) that help create adaptive layouts across different devices without hardcoding specific sizes.

---

### Auto Layout & Constraints

**Q: Explain Auto Layout priorities and how to resolve constraint conflicts.**

**A:**

**Priority Levels:**
- **Required (1000)**: Must be satisfied
- **High (750)**: Should be satisfied if possible
- **Low (250)**: Nice to have
- **Custom**: Any value 1-999

**Conflict Resolution:**
- Use priorities to create flexible layouts
- Content Hugging: Resistance to growing
- Compression Resistance: Resistance to shrinking
- Intrinsic Content Size: Natural size of views

**Cross-Q: How do you debug constraint conflicts?**
**A:** Use Xcode's view debugger, enable constraint debugging in scheme, check console for conflict messages, use `po` commands in debugger to inspect constraints.

---

### Table Views & Collection Views

**Q: Explain the difference between `UITableView` and `UICollectionView`. How do you optimize performance?**

**A:**

**UITableView**: Single column, vertical scrolling, simpler data structure
**UICollectionView**: Grid layouts, custom flows, more flexible

**Performance Optimizations:**
- **Cell Reuse**: Dequeue and configure cells efficiently
- **Estimated Heights**: Avoid expensive height calculations
- **Prefetching**: Load data before cells appear
- **Image Loading**: Async loading with caching
- **Lazy Loading**: Load content on demand

**Cross-Q: How do you implement infinite scrolling efficiently?**
**A:** Use pagination, prefetching, and load more data when approaching the end of current dataset. Implement proper loading states and error handling.

---

## SwiftUI Modern Development

### Declarative UI Basics

**Q: Compare SwiftUI with UIKit. When would you choose each?**

**A:**

**SwiftUI Advantages:**
- Declarative syntax (describe what, not how)
- Automatic state management
- Cross-platform (iOS, macOS, watchOS, tvOS)
- Less boilerplate code
- Built-in animations and transitions

**UIKit Advantages:**
- Mature ecosystem
- Fine-grained control
- Better performance for complex UIs
- Extensive customization options
- Backward compatibility

**Choose SwiftUI for**: New projects (iOS 13+), rapid prototyping, simple-medium UIs, cross-platform
**Choose UIKit for**: Complex custom UIs, performance-critical apps, older iOS support

**Cross-Q: How does SwiftUI's view update mechanism work?**
**A:** SwiftUI uses a diffing algorithm to compare view hierarchies and only updates changed parts. State changes trigger view invalidation and re-rendering of affected views.

---

**Q: Explain SwiftUI's state management (@State, @Binding, @ObservableObject, etc.)**

**A:**

**Property Wrappers:**
- **`@State`**: Local view state, owned by view
- **`@Binding`**: Two-way connection to external state
- **`@StateObject`**: Creates and owns ObservableObject
- **`@ObservedObject`**: Observes existing ObservableObject
- **`@EnvironmentObject`**: Dependency injection through environment
- **`@Environment`**: Access system-provided values

**Data Flow**: Unidirectional data flow with explicit state dependencies

**Cross-Q: What's the difference between @StateObject and @ObservedObject?**
**A:** `@StateObject` creates and owns the object (use in the view that creates it), `@ObservedObject` observes an existing object (use in child views).

---

### Advanced SwiftUI

**Q: How do you create custom ViewModifiers and Views?**

**A:**

**ViewModifiers**: Encapsulate common styling and behavior
- Implement `ViewModifier` protocol
- Use `@ViewBuilder` for complex content
- Create extension methods for convenience

**Custom Views**: Reusable components with parameters
- Use `@ViewBuilder` for flexible content
- Implement proper data flow
- Consider performance implications

**Cross-Q: How do you optimize SwiftUI performance for complex views?**
**A:** Use `LazyVStack`/`LazyHStack`, minimize state updates, use appropriate property wrappers, implement custom `Equatable` for complex models, avoid expensive operations in view body.

---

## Combine Framework

### Publishers and Subscribers

**Q: Explain the core concepts of Combine and provide practical examples.**

**A:**

**Core Components:**
- **Publishers**: Emit values over time
- **Subscribers**: Receive and react to values
- **Operators**: Transform, filter, combine streams
- **Subjects**: Publishers you can send values to manually

**Key Publishers:**
- `Just`: Single value
- `Future`: Async single value
- `PassthroughSubject`: Manual value sending
- `CurrentValueSubject`: Holds current value
- `@Published`: Property wrapper for automatic publishing

**Cross-Q: What's the difference between PassthroughSubject and CurrentValueSubject?**
**A:** `PassthroughSubject` doesn't hold state, just passes values through. `CurrentValueSubject` holds the current value and emits it to new subscribers immediately.

---

**Q: How do you handle complex data transformations and error handling in Combine?**

**A:**

**Transformation Operators:**
- `map`: Transform values
- `flatMap`: Transform to new publisher
- `filter`: Remove unwanted values
- `debounce`: Delay rapid changes
- `removeDuplicates`: Eliminate repeated values

**Error Handling:**
- `catch`: Handle errors and continue
- `retry`: Retry failed operations
- `replaceError`: Replace error with default value
- `mapError`: Transform error types

**Combination Operators:**
- `combineLatest`: Combine multiple streams
- `merge`: Combine same-type streams
- `zip`: Pair up values from multiple streams

**Cross-Q: How do you test Combine code?**
**A:** Use test schedulers, expectation fulfillment, mock publishers, and test individual operators and complete pipelines separately.

---

## Concurrency & Threading

### Grand Central Dispatch (GCD)

**Q: Explain different types of queues in GCD and when to use each.**

**A:**

**Queue Types:**
- **Main Queue**: UI updates only, serial
- **Global Queues**: System concurrent queues with QoS levels
- **Custom Serial**: Thread-safe operations, ordered execution
- **Custom Concurrent**: Parallel execution with barriers

**Quality of Service (QoS):**
- **User Interactive**: Immediate UI response
- **User Initiated**: User-requested tasks
- **Default**: General purpose
- **Utility**: Long-running, progress trackable
- **Background**: Not user-visible

**Synchronization**: Use barriers, semaphores, and serial queues for thread safety

**Cross-Q: What's the difference between sync and async dispatch?**
**A:** `sync` blocks current thread until task completes, `async` returns immediately and executes task on target queue. Never call `sync` on current queue (deadlock).

---

### Modern Swift Concurrency (async/await)

**Q: Explain Swift's new concurrency model with async/await and actors.**

**A:**

**Async/Await:**
- Structured concurrency with clear execution flow
- Automatic suspension and resumption
- Better error handling than callbacks
- Prevents callback hell

**Actors:**
- Thread-safe reference types
- Automatic synchronization of mutable state
- Actor isolation prevents data races
- `@MainActor` for UI updates

**Task Management:**
- Structured concurrency with parent-child relationships
- Automatic cancellation propagation
- Task groups for dynamic parallelism

**Cross-Q: When should you use actors vs regular classes with locks?**
**A:** Use actors for shared mutable state that needs thread safety. They're easier to use correctly than manual locking and integrate better with Swift concurrency.

---

## Memory Management

### ARC and Memory Leaks

**Q: Explain Automatic Reference Counting and how to prevent memory leaks.**

**A:**

**ARC Basics:**
- Automatic memory management based on reference counting
- Objects deallocated when reference count reaches zero
- Strong references increase count, weak/unowned don't

**Common Memory Leaks:**
- **Retain Cycles**: Objects holding strong references to each other
- **Closure Captures**: Closures capturing self strongly
- **Delegate Patterns**: Strong delegate references
- **Observer Patterns**: Not removing observers

**Prevention Strategies:**
- Use `weak` references for optional relationships
- Use `unowned` when certain object won't be deallocated first
- Capture lists in closures: `[weak self]`
- Remove observers in `deinit`

**Cross-Q: What's the difference between weak and unowned references?**
**A:** `weak` references become `nil` when referenced object is deallocated, `unowned` references don't become `nil` but crash if accessed after deallocation.

---

## Design Patterns & Architecture

### MVVM Architecture

**Q: Implement a complete MVVM architecture with data binding.**

**A:**

**Components:**
- **Model**: Data structures, business logic
- **View**: UI components, user interaction
- **ViewModel**: Presentation logic, data binding

**Benefits:**
- Separation of concerns
- Testable business logic
- Reactive data binding
- Reusable ViewModels

**Implementation Patterns:**
- Use protocols for dependency injection
- Combine for reactive binding
- Repository pattern for data access
- Command pattern for user actions

**Cross-Q: How do you test MVVM architecture effectively?**
**A:** Test ViewModels in isolation using mock services, test business logic separately from UI, use dependency injection for testability, and test data binding with expectations.

---

### Coordinator Pattern

**Q: Implement a Coordinator pattern for navigation management.**

**A:**

**Benefits:**
- Separates navigation logic from view controllers
- Makes navigation testable
- Enables deep linking
- Supports modular architecture
- Easier to change navigation flows

**Implementation:**
- Coordinator protocol with start() method
- Parent-child coordinator relationships
- Delegate pattern for communication
- Dependency injection for services

**Cross-Q: What are the benefits of using Coordinator pattern over traditional navigation?**
**A:** Coordinators separate navigation concerns, make flows testable, enable complex navigation patterns, support deep linking, and make view controllers more focused.

---

### Repository Pattern

**Q: How do you implement Repository pattern for data access?**

**A:**

**Purpose**: Abstract data access logic from business logic

**Benefits:**
- Single source of truth
- Centralized caching logic
- Easy to test with mocks
- Consistent data access interface
- Offline/online coordination

**Implementation:**
- Protocol-based repositories
- Combine multiple data sources
- Handle caching strategies
- Error handling and retry logic

---

## System Design

### Chat Application Architecture

**Q: Design a scalable chat application. Include real-time messaging, offline support, and push notifications.**

**A:**

**High-Level Components:**
- **Client Layer**: iOS app with local cache
- **API Gateway**: Authentication, rate limiting, routing
- **Microservices**: Chat, User, Auth, Media services
- **Real-time Layer**: WebSockets, message queues
- **Data Layer**: Database, cache, file storage
- **Push Notifications**: APNs, Firebase

**Key Considerations:**
- **Real-time Communication**: WebSockets with fallback
- **Offline Support**: Local SQLite cache, sync on reconnect
- **Message Ordering**: Server timestamps, sequence numbers
- **Scalability**: Horizontal scaling, load balancing
- **Security**: End-to-end encryption, authentication

**Trade-offs:**
- Battery vs real-time updates
- Storage vs performance
- Consistency vs availability

**Cross-Q: How would you handle message ordering and deduplication?**
**A:** Use server-generated sequence numbers, implement idempotency keys, handle out-of-order delivery with local sorting, and use message IDs for deduplication.

---

### Caching Strategy Design

**Q: Design a comprehensive caching system for an iOS app with multiple data sources.**

**A:**

**Multi-Level Architecture:**
- **L1 Memory Cache**: NSCache for hot data, automatic eviction
- **L2 Disk Cache**: SQLite/File system for persistence
- **L3 Network Cache**: URLCache for HTTP responses

**Cache Policies:**
- **TTL (Time To Live)**: Automatic expiration
- **LRU (Least Recently Used)**: Eviction strategy
- **Cache Invalidation**: Manual and automatic cleanup
- **Cache Warming**: Preload critical data

**Implementation Considerations:**
- Thread safety with concurrent queues
- Memory pressure handling
- Cache hit/miss metrics
- Consistency across cache levels

---

## Testing Strategies

### Unit Testing

**Q: How do you write effective unit tests for iOS applications?**

**A:**

**Testing Pyramid:**
- **Unit Tests**: Fast, isolated, business logic
- **Integration Tests**: Component interactions
- **UI Tests**: End-to-end user flows

**Best Practices:**
- **AAA Pattern**: Arrange, Act, Assert
- **Mock Dependencies**: Isolate units under test
- **Test Behavior**: Not implementation details
- **Fast Execution**: Avoid network, file system

**Testing Frameworks:**
- XCTest for standard testing
- Quick/Nimble for BDD-style tests
- OCMock/Mockingbird for mocking

**Cross-Q: How do you test asynchronous code?**
**A:** Use XCTestExpectation, async/await testing, test schedulers for Combine, and mock time-dependent operations.

---

### UI Testing

**Q: How do you implement effective UI testing strategies?**

**A:**

**UI Testing Approaches:**
- **XCUITest**: Apple's UI testing framework
- **Page Object Pattern**: Organize UI elements
- **Accessibility**: Use accessibility identifiers
- **Test Data**: Consistent test environments

**Best Practices:**
- Test critical user paths
- Use stable selectors
- Handle timing issues
- Parallel test execution
- Screenshot capture on failure

---

## Debugging & Performance

### Debugging Techniques

**Q: What are your go-to debugging techniques for iOS apps?**

**A:**

**Debugging Tools:**
- **Xcode Debugger**: Breakpoints, LLDB commands
- **Instruments**: Performance profiling
- **Console**: Logging and diagnostics
- **View Debugger**: UI hierarchy inspection

**Advanced Techniques:**
- **Symbolic Breakpoints**: Break on method calls
- **Conditional Breakpoints**: Break on specific conditions
- **Exception Breakpoints**: Catch all exceptions
- **Memory Graph**: Detect retain cycles

**Logging Strategies:**
- Structured logging with levels
- Remote logging for production
- Performance metrics collection

---

### Performance Optimization

**Q: How do you identify and fix performance issues in iOS apps?**

**A:**

**Performance Areas:**
- **Launch Time**: App startup optimization
- **Memory Usage**: Efficient memory management
- **CPU Usage**: Algorithm optimization
- **Network**: Efficient API usage
- **UI Responsiveness**: Smooth scrolling, animations

**Optimization Techniques:**
- **Lazy Loading**: Load content on demand
- **Image Optimization**: Proper sizing, caching
- **Background Processing**: Off-main-thread work
- **Batch Operations**: Reduce overhead
- **Caching**: Avoid redundant work

**Measurement Tools:**
- Instruments for profiling
- MetricKit for production metrics
- Custom performance logging

---

## CI/CD & DevOps

### Continuous Integration

**Q: How do you set up CI/CD for iOS projects?**

**A:**

**CI/CD Pipeline:**
- **Source Control**: Git with branching strategy
- **Build Automation**: Xcode Cloud, Jenkins, GitHub Actions
- **Testing**: Automated unit, integration, UI tests
- **Code Quality**: SwiftLint, SonarQube
- **Distribution**: TestFlight, App Store Connect

**Best Practices:**
- Automated testing on every PR
- Branch protection rules
- Semantic versioning
- Automated changelog generation
- Environment-specific configurations

---

### App Store Deployment

**Q: Describe the iOS app deployment process and best practices.**

**A:**

**Deployment Pipeline:**
- **Development**: Local testing, simulators
- **Internal Testing**: TestFlight internal groups
- **Beta Testing**: External TestFlight groups
- **App Review**: Apple's review process
- **Release**: Phased rollout, monitoring

**Best Practices:**
- Automated build numbering
- Release notes automation
- Crash monitoring setup
- Feature flags for gradual rollout
- Rollback strategies

---

## Behavioral Questions

### Technical Leadership

**Q: Describe a time when you had to make a difficult technical decision.**

**A:** Structure using STAR method:
- **Situation**: Context and constraints
- **Task**: What needed to be decided
- **Action**: Analysis process, stakeholder involvement
- **Result**: Outcome and lessons learned

**Key Points:**
- Consider trade-offs and alternatives
- Involve team in decision-making
- Document reasoning for future reference
- Monitor results and adjust if needed

---

**Q: How do you stay updated with iOS development trends?**

**A:**
- **Official Sources**: Apple documentation, WWDC videos
- **Community**: iOS dev community, conferences, meetups
- **Practice**: Side projects, experimentation
- **Continuous Learning**: Online courses, books, blogs
- **Knowledge Sharing**: Team presentations, documentation

---

**Q: Describe your approach to code reviews.**

**A:**
- **Focus Areas**: Logic, performance, security, maintainability
- **Constructive Feedback**: Specific, actionable suggestions
- **Knowledge Sharing**: Explain reasoning, share best practices
- **Consistency**: Follow team standards and conventions
- **Mentoring**: Help junior developers improve

---

### Problem Solving

**Q: How do you approach debugging a complex issue?**

**A:**
- **Reproduce**: Consistent reproduction steps
- **Isolate**: Narrow down to specific components
- **Hypothesize**: Form theories about root cause
- **Test**: Systematically test hypotheses
- **Document**: Record findings and solution

---

**Q: Describe a time when you optimized app performance.**

**A:**
- **Identify**: Use profiling tools to find bottlenecks
- **Measure**: Establish baseline metrics
- **Optimize**: Implement targeted improvements
- **Validate**: Measure impact of changes
- **Monitor**: Ongoing performance tracking

---

This guide covers the essential topics for senior iOS developer interviews. Focus on understanding concepts deeply rather than memorizing code examples. Practice explaining complex topics clearly and be prepared to dive deeper into any area based on the interviewer's follow-up questions.

