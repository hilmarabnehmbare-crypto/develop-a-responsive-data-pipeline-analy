// MARK: - DataPipelineAnalyzer

import Foundation

// MARK: - Data Pipeline Model

struct DataPipeline {
    let name: String
    let dataSources: [DataSource]
    let transformations: [Transformation]
    let sinks: [Sink]
}

struct DataSource {
    let name: String
    let dataFormat: DataFormat
}

struct Transformation {
    let name: String
    let transformationType: TransformationType
}

struct Sink {
    let name: String
    let sinkType: SinkType
}

enum DataFormat: String {
    case csv
    case json
    case avro
}

enum TransformationType: String {
    case filter
    case map
    case reduce
}

enum SinkType: String {
    case console
    case file
    case database
}

// MARK: - DataPipelineAnalyzer

class DataPipelineAnalyzer {
    let pipeline: DataPipeline
    
    init(pipeline: DataPipeline) {
        self.pipeline = pipeline
    }
    
    func analyze() -> AnalysisResult {
        var result = AnalysisResult()
        
        // Analyze data sources
        for dataSource in pipeline.dataSources {
            switch dataSource.dataFormat {
            case .csv:
                result.addWarning("CSV data source may require additional processing")
            case .json:
                result.addInfo("JSON data source is compatible with most transformations")
            case .avro:
                result.addError("Avro data source is not supported by this pipeline")
            }
        }
        
        // Analyze transformations
        for transformation in pipeline.transformations {
            switch transformation.transformationType {
            case .filter:
                result.addInfo("Filter transformation is efficient for large datasets")
            case .map:
                result.addWarning("Map transformation may cause performance issues with large datasets")
            case .reduce:
                result.addError("Reduce transformation is not supported by this pipeline")
            }
        }
        
        // Analyze sinks
        for sink in pipeline.sinks {
            switch sink.sinkType {
            case .console:
                result.addInfo("Console sink is suitable for debugging purposes")
            case .file:
                result.addWarning("File sink may cause storage issues with large datasets")
            case .database:
                result.addError("Database sink is not supported by this pipeline")
            }
        }
        
        return result
    }
}

// MARK: - AnalysisResult

struct AnalysisResult {
    var warnings: [String] = []
    var errors: [String] = []
    var infos: [String] = []
    
    mutating func addWarning(_ message: String) {
        warnings.append(message)
    }
    
    mutating func addError(_ message: String) {
        errors.append(message)
    }
    
    mutating func addInfo(_ message: String) {
        infos.append(message)
    }
}

// MARK: - Example Usage

let pipeline = DataPipeline(
    name: "Example Pipeline",
    dataSources: [
        DataSource(name: "Source 1", dataFormat: .json),
        DataSource(name: "Source 2", dataFormat: .csv)
    ],
    transformations: [
        Transformation(name: "Transform 1", transformationType: .filter),
        Transformation(name: "Transform 2", transformationType: .map)
    ],
    sinks: [
        Sink(name: "Sink 1", sinkType: .console),
        Sink(name: "Sink 2", sinkType: .file)
    ]
)

let analyzer = DataPipelineAnalyzer(pipeline: pipeline)
let result = analyzer.analyze()

print("Warnings:")
for warning in result.warnings {
    print(warning)
}

print("\nErrors:")
for error in result.errors {
    print(error)
}

print("\nInfos:")
for info in result.infos {
    print(info)
}