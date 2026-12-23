import PDFKit
let data = FileHandle.standardInput.readDataToEndOfFile()
guard let doc = PDFDocument(data:data), !doc.isLocked, doc.pageCount <= 80 else {exit(1)}
let pages = (0..<doc.pageCount).map { doc.page(at:$0)?.string ?? "" }
FileHandle.standardOutput.write(try JSONEncoder().encode(pages))
