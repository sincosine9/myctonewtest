#!/usr/bin/env python3
"""Simple test to verify QML files can be loaded without syntax errors."""
import sys
from pathlib import Path
from PySide6.QtCore import QUrl
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine


def test_qml_loading():
    """Test if QML files load without errors."""
    app = QGuiApplication(sys.argv)
    engine = QQmlApplicationEngine()
    
    # Add import paths
    qml_dir = Path(__file__).parent / "qml"
    engine.addImportPath(str(qml_dir))
    
    # Load the main QML file
    qml_file = qml_dir / "pages" / "ContractHistoryPage.qml"
    
    print(f"Loading QML file: {qml_file}")
    print(f"QML directory: {qml_dir}")
    print(f"File exists: {qml_file.exists()}")
    
    engine.load(QUrl.fromLocalFile(str(qml_file)))
    
    if not engine.rootObjects():
        print("❌ Error: Failed to load QML file")
        for error in engine.errors():
            print(f"  - {error.toString()}")
        return False
    
    print("✅ QML file loaded successfully")
    return True


if __name__ == "__main__":
    success = test_qml_loading()
    sys.exit(0 if success else 1)
